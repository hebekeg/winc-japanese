"""Winc の en-US ロケールを取得し、ja 翻訳を同期するスクリプト。"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import time
from collections import Counter
from dataclasses import dataclass, field
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

import requests
from fluent.syntax import ast, parse

REPO_ROOT = Path(__file__).resolve().parents[1]
PLUGIN_DIR = REPO_ROOT / "plugins" / "hebekeg.japanese"
JA_DIR = PLUGIN_DIR / "ja"
UPSTREAM_DIR = REPO_ROOT / "upstream"
GLOSSARY_PATH = REPO_ROOT / "glossary" / "ja-terms.json"

DEFAULT_REPO = "DEEIX-AI/Winc"
I18N_PATH = "crates/winc-i18n/locales/en-US"
STATE_SCHEMA = 1
HTTP_TIMEOUT = 20
HTTP_RETRIES = 3

STATUS_OK = "ok"
STATUS_OUTDATED = "outdated"
STATUS_NEEDS_FIX = "needs-fix"
STATUS_UNTRANSLATED = "untranslated"
REVIEWED_STATUSES = (STATUS_OUTDATED, STATUS_NEEDS_FIX)

TAG_RE = re.compile(r"^v?(\d+)\.(\d+)\.(\d+)(?:-(.+))?$")


class SyncError(Exception):
    """利用者にそのまま見せるエラー。"""


# ---------------------------------------------------------------------------
# テキストと FTL の解析
# ---------------------------------------------------------------------------


def normalize_newlines(text: str) -> str:
    return text.replace("\r\n", "\n").replace("\r", "\n")


def read_text_file(path: Path) -> str:
    return normalize_newlines(path.read_bytes().decode("utf-8-sig"))


def sha256_text(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def strip_spans(value: Any) -> Any:
    """to_json() の結果から位置情報（span）を取り除く。"""
    if isinstance(value, dict):
        return {key: strip_spans(child) for key, child in value.items() if key != "span"}
    if isinstance(value, list):
        return [strip_spans(child) for child in value]
    return value


def canonical_json(entry_json: dict[str, Any]) -> str:
    clean = strip_spans(entry_json)
    return json.dumps(clean, sort_keys=True, ensure_ascii=False, separators=(",", ":"))


def _attribute_suffix(node: dict[str, Any]) -> str:
    attribute = node.get("attribute")
    if isinstance(attribute, dict) and attribute.get("name"):
        return "." + attribute["name"]
    return ""


def _expression_key(node: Any) -> str:
    if not isinstance(node, dict):
        return ""
    kind = node.get("type")
    if kind == "VariableReference":
        return "$" + node["id"]["name"]
    if kind == "MessageReference":
        return node["id"]["name"] + _attribute_suffix(node)
    if kind == "TermReference":
        return "-" + node["id"]["name"] + _attribute_suffix(node)
    if kind == "FunctionReference":
        return node["id"]["name"] + "()"
    if kind == "SelectExpression":
        return "select(" + _expression_key(node.get("selector")) + ")"
    return str(kind)


def _variant_key(variant: dict[str, Any]) -> str:
    key = variant.get("key")
    if not isinstance(key, dict):
        return ""
    if "name" in key:
        return str(key["name"])
    if "value" in key:
        return str(key["value"])
    return ""


def _collect_structure(node: Any, sig: dict[str, Any]) -> None:
    if isinstance(node, dict):
        kind = node.get("type")
        if kind == "VariableReference":
            sig["vars"].add(node["id"]["name"])
        elif kind == "MessageReference":
            sig["refs"].add(node["id"]["name"] + _attribute_suffix(node))
        elif kind == "TermReference":
            sig["refs"].add("-" + node["id"]["name"] + _attribute_suffix(node))
        elif kind == "FunctionReference":
            sig["funcs"].add(node["id"]["name"])
        elif kind == "SelectExpression":
            variants = node.get("variants", [])
            keys = sorted(_variant_key(variant) for variant in variants)
            default = next(
                (
                    _variant_key(variant)
                    for variant in variants
                    if variant.get("default")
                ),
                None,
            )
            sig["selects"].append(
                [_expression_key(node.get("selector")), keys, default]
            )
        for child in node.values():
            _collect_structure(child, sig)
    elif isinstance(node, list):
        for child in node:
            _collect_structure(child, sig)


def structure_signature(entry_json: dict[str, Any]) -> str:
    """翻訳を流用できる構造かを比べるためのシグネチャ。"""
    clean = strip_spans(entry_json)
    sig: dict[str, Any] = {
        "vars": set(),
        "refs": set(),
        "funcs": set(),
        "attrs": set(),
        "selects": [],
    }
    _collect_structure(clean, sig)
    for attribute in clean.get("attributes", []):
        sig["attrs"].add(attribute["id"]["name"])
    selects = sorted(sig["selects"], key=lambda item: json.dumps(item, ensure_ascii=False))
    result = {
        "type": clean.get("type"),
        "attrs": sorted(sig["attrs"]),
        "vars": sorted(sig["vars"]),
        "refs": sorted(sig["refs"]),
        "funcs": sorted(sig["funcs"]),
        "selects": selects,
    }
    return json.dumps(result, sort_keys=True, ensure_ascii=False, separators=(",", ":"))


def collect_text_elements(node: Any, out: list[str]) -> None:
    """to_json() の結果から TextElement（訳文の本文）だけを集める。"""
    if isinstance(node, dict):
        if node.get("type") == "TextElement":
            value = node.get("value")
            if isinstance(value, str):
                out.append(value)
            return
        for child in node.values():
            collect_text_elements(child, out)
    elif isinstance(node, list):
        for child in node:
            collect_text_elements(child, out)


@dataclass
class Entry:
    key: str
    entry_id: str
    raw: str
    start: int
    end: int
    canonical: str
    canonical_hash: str
    signature: str
    texts: tuple[str, ...]


@dataclass
class ParsedFile:
    name: str
    text: str
    entries: dict[str, Entry] = field(default_factory=dict)
    order: list[str] = field(default_factory=list)


def parse_ftl(text: str, label: str) -> ParsedFile:
    resource = parse(text, with_spans=True)
    parsed = ParsedFile(name=label, text=text)
    errors: list[str] = []
    for node in resource.body:
        if isinstance(node, ast.Junk):
            line = "?"
            if node.span is not None:
                line = str(text[: node.span.start].count("\n") + 1)
            messages = [
                annotation.message
                for annotation in getattr(node, "annotations", [])
                if getattr(annotation, "message", None)
            ]
            detail = "; ".join(messages) if messages else "構文を解析できません"
            errors.append(f"{label}:{line}: Fluent 構文エラー: {detail}")
            continue
        if not isinstance(node, (ast.Message, ast.Term)):
            continue
        prefix = "-" if isinstance(node, ast.Term) else ""
        key = prefix + node.id.name
        if key in parsed.entries:
            errors.append(f"{label}: エントリIDが重複しています: {key}")
            continue
        if node.span is None:
            errors.append(f"{label}: 位置情報を取得できません: {key}")
            continue
        entry_json = node.to_json()
        canonical = canonical_json(entry_json)
        text_elements: list[str] = []
        collect_text_elements(entry_json, text_elements)
        parsed.entries[key] = Entry(
            key=key,
            entry_id=node.id.name,
            raw=text[node.span.start : node.span.end],
            start=node.span.start,
            end=node.span.end,
            canonical=canonical,
            canonical_hash=sha256_text(canonical),
            signature=structure_signature(entry_json),
            texts=tuple(text_elements),
        )
        parsed.order.append(key)
    if errors:
        raise SyncError("\n".join(errors))
    return parsed


def render_file(fetch_file: ParsedFile, replacements: dict[str, str]) -> str:
    """fetch の原文を骨格にし、エントリの範囲だけを置き換える。"""
    text = fetch_file.text
    ordered = sorted(fetch_file.order, key=lambda key: fetch_file.entries[key].start)
    chunks: list[str] = []
    position = 0
    for key in ordered:
        entry = fetch_file.entries[key]
        if entry.start < position:
            raise SyncError(f"{fetch_file.name}: エントリの範囲が重なっています: {key}")
        chunks.append(text[position : entry.start])
        chunks.append(replacements[key])
        position = entry.end
    chunks.append(text[position:])
    return "".join(chunks)


def load_ftl_dir(directory: Path) -> dict[str, ParsedFile]:
    if not directory.is_dir():
        return {}
    paths = sorted(
        (
            path
            for path in directory.iterdir()
            if path.is_file() and path.suffix.lower() == ".ftl"
        ),
        key=lambda path: path.name,
    )
    return {path.name: parse_ftl(read_text_file(path), str(path)) for path in paths}


# ---------------------------------------------------------------------------
# 状態ファイルと書き込み
# ---------------------------------------------------------------------------


def write_json_atomic(path: Path, data: Any) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    text = json.dumps(data, ensure_ascii=False, indent=2, sort_keys=True) + "\n"
    temp = path.with_name(f".{path.name}.tmp-{os.getpid()}")
    temp.write_bytes(text.encode("utf-8"))
    os.replace(temp, path)


def load_json(path: Path) -> Any:
    if not path.is_file():
        return None
    return json.loads(path.read_bytes().decode("utf-8-sig"))


def load_state(path: Path) -> dict[str, dict[str, dict[str, Any]]]:
    data = load_json(path)
    if data is None:
        return {}
    if not isinstance(data, dict):
        raise SyncError(f"{path}: state.json の形式が不正です")
    if data.get("schemaVersion") != STATE_SCHEMA:
        raise SyncError(
            f"{path}: 未対応の state schemaVersion です: {data.get('schemaVersion')!r}"
        )
    entries = data.get("entries")
    if not isinstance(entries, dict):
        raise SyncError(f"{path}: entries がありません")
    return entries


def _swap_dir(staging: Path, target: Path) -> None:
    backup = target.with_name(f".{target.name}.old-{os.getpid()}")
    if backup.exists():
        if backup.is_dir():
            shutil.rmtree(backup)
        else:
            backup.unlink()
    moved_target = False
    if target.exists():
        os.replace(target, backup)
        moved_target = True
    try:
        os.replace(staging, target)
    except Exception:
        if moved_target and not target.exists():
            os.replace(backup, target)
        raise
    if backup.exists():
        if backup.is_dir():
            shutil.rmtree(backup)
        else:
            backup.unlink()


def replace_dir_atomic(target: Path, files: dict[str, str]) -> None:
    target.parent.mkdir(parents=True, exist_ok=True)
    staging = target.parent / f".{target.name}.stage-{os.getpid()}"
    if staging.exists():
        shutil.rmtree(staging)
    staging.mkdir()
    try:
        for name, text in sorted(files.items()):
            (staging / name).write_bytes(text.encode("utf-8"))
        _swap_dir(staging, target)
    finally:
        if staging.exists():
            shutil.rmtree(staging)


# ---------------------------------------------------------------------------
# 上流の解決と取得
# ---------------------------------------------------------------------------


def parse_semver_tag(
    tag: str,
) -> tuple[tuple[int, int, int], bool, tuple[tuple[int, Any], ...]] | None:
    match = TAG_RE.match(tag)
    if not match:
        return None
    core = (int(match.group(1)), int(match.group(2)), int(match.group(3)))
    prerelease = match.group(4)
    if prerelease is None:
        return (core, True, ())
    parts: list[tuple[int, Any]] = []
    for part in prerelease.split("."):
        parts.append((0, int(part)) if part.isdigit() else (1, part))
    return (core, False, tuple(parts))


def list_remote_refs(repo: str) -> tuple[dict[str, str], dict[str, str]]:
    url = f"https://github.com/{repo}.git"
    try:
        completed = subprocess.run(
            ["git", "ls-remote", "--tags", "--heads", url],
            capture_output=True,
            text=True,
            encoding="utf-8",
            timeout=60,
            check=False,
        )
    except (OSError, subprocess.SubprocessError) as exc:
        raise SyncError(f"git ls-remote を実行できません: {exc}") from exc
    if completed.returncode != 0:
        detail = completed.stderr.strip()
        raise SyncError(f"git ls-remote に失敗しました: {detail or completed.returncode}")

    tags: dict[str, str] = {}
    peeled: dict[str, str] = {}
    heads: dict[str, str] = {}
    for line in completed.stdout.splitlines():
        sha, _, ref = line.partition("\t")
        if not ref:
            continue
        if ref.startswith("refs/tags/"):
            name = ref[len("refs/tags/") :]
            if name.endswith("^{}"):
                peeled[name[:-3]] = sha
            else:
                tags[name] = sha
        elif ref.startswith("refs/heads/"):
            heads[ref[len("refs/heads/") :]] = sha
    # 注釈付きタグはタグオブジェクトではなくコミットSHAを指す行で上書きする
    tags.update(peeled)
    return tags, heads


def resolve_ref(repo: str, requested: str | None, channel: str) -> tuple[str, str]:
    tags, heads = list_remote_refs(repo)
    if requested:
        if requested in tags:
            return requested, tags[requested]
        if requested in heads:
            return requested, heads[requested]
        raise SyncError(f"ref が見つかりません: {requested}")

    candidates: list[tuple[Any, str, str]] = []
    for name, sha in tags.items():
        parsed = parse_semver_tag(name)
        if parsed is None:
            continue
        _, stable, _ = parsed
        if channel == "nightly":
            if not stable:
                candidates.append((parsed, name, sha))
        elif stable:
            candidates.append((parsed, name, sha))
    if not candidates:
        raise SyncError(f"{channel} チャネルに該当するタグがありません")
    _, name, sha = max(candidates, key=lambda item: item[0])
    return name, sha


def make_session() -> requests.Session:
    session = requests.Session()
    session.headers.update({"User-Agent": "winc-japanese-sync"})
    return session


def api_headers() -> dict[str, str]:
    headers = {
        "Accept": "application/vnd.github+json",
        "X-GitHub-Api-Version": "2022-11-28",
    }
    token = os.environ.get("GITHUB_TOKEN") or os.environ.get("GH_TOKEN")
    if token:
        headers["Authorization"] = f"Bearer {token}"
    return headers


def http_get(
    session: requests.Session,
    url: str,
    *,
    headers: dict[str, str] | None = None,
    params: dict[str, str] | None = None,
) -> requests.Response:
    last_error: Exception | None = None
    for attempt in range(HTTP_RETRIES):
        try:
            response = session.get(
                url, headers=headers, params=params, timeout=HTTP_TIMEOUT
            )
            if response.status_code == 403 and "rate limit" in response.text.lower():
                raise SyncError(
                    "GitHub API のレート制限に達しました。GITHUB_TOKEN（または GH_TOKEN）を設定してください"
                )
            if response.status_code in (401, 403, 404):
                body = response.text[:300]
                raise SyncError(f"取得に失敗しました（HTTP {response.status_code}）: {url}: {body}")
            if response.status_code in (429, 500, 502, 503, 504):
                raise requests.HTTPError(
                    f"HTTP {response.status_code}", response=response
                )
            response.raise_for_status()
            return response
        except SyncError:
            raise
        except requests.RequestException as exc:
            last_error = exc
            if attempt + 1 < HTTP_RETRIES:
                time.sleep(1.5 * (attempt + 1))
    raise SyncError(f"取得に失敗しました: {url}: {last_error}")


def fetch_snapshot(
    repo: str, ref: str | None, channel: str
) -> tuple[str, str, dict[str, str], dict[str, Any]]:
    ref_name, commit = resolve_ref(repo, ref, channel)
    session = make_session()
    contents_url = f"https://api.github.com/repos/{repo}/contents/{I18N_PATH}"
    response = http_get(
        session, contents_url, headers=api_headers(), params={"ref": commit}
    )
    items = response.json()
    if not isinstance(items, list):
        raise SyncError(f"上流のフォルダ一覧を取得できません: {contents_url}")
    names = sorted(
        str(item["name"])
        for item in items
        if item.get("type") == "file"
        and str(item.get("name", "")).lower().endswith(".ftl")
    )
    if not names:
        raise SyncError(f"上流に .ftl ファイルがありません: {I18N_PATH}")

    files: dict[str, str] = {}
    for name in names:
        raw_url = f"https://raw.githubusercontent.com/{repo}/{commit}/{I18N_PATH}/{name}"
        raw_response = http_get(session, raw_url)
        files[name] = normalize_newlines(raw_response.content.decode("utf-8-sig"))

    manifest: dict[str, Any] = {
        "channel": channel,
        "repository": repo,
        "ref": ref_name,
        "commit": commit,
        "sourcePath": I18N_PATH,
        "fetchedAt": datetime.now(timezone.utc)
        .isoformat(timespec="seconds")
        .replace("+00:00", "Z"),
        "files": {name: sha256_text(text) for name, text in sorted(files.items())},
    }
    return ref_name, commit, files, manifest


# ---------------------------------------------------------------------------
# 同期本体
# ---------------------------------------------------------------------------


@dataclass
class SyncReport:
    added_files: list[str] = field(default_factory=list)
    removed_files: list[str] = field(default_factory=list)
    added_ids: list[str] = field(default_factory=list)
    removed_ids: list[str] = field(default_factory=list)
    untranslated: list[str] = field(default_factory=list)
    outdated: list[str] = field(default_factory=list)
    needs_fix: list[str] = field(default_factory=list)
    reviewed: list[str] = field(default_factory=list)
    structure_mismatch: list[str] = field(default_factory=list)


@dataclass
class SyncResult:
    ja_files: dict[str, str]
    state: dict[str, Any]
    manifest: dict[str, Any]
    report: SyncReport
    status_counts: Counter[str]
    bootstrap: bool


def build_sync(
    fetch_files: dict[str, ParsedFile],
    base_files: dict[str, ParsedFile],
    ja_files: dict[str, ParsedFile],
    old_state_entries: dict[str, dict[str, dict[str, Any]]],
    manifest: dict[str, Any],
) -> SyncResult:
    report = SyncReport()
    bootstrap = not base_files

    fetch_names = set(fetch_files)
    base_names = set(base_files)
    if not bootstrap:
        report.added_files.extend(sorted(fetch_names - base_names))
        report.removed_files.extend(sorted(base_names - fetch_names))

    new_ja_files: dict[str, str] = {}
    new_state_entries: dict[str, dict[str, dict[str, Any]]] = {}

    for file_name in sorted(fetch_files):
        fetch_file = fetch_files[file_name]
        base_file = base_files.get(file_name)
        ja_file = ja_files.get(file_name)
        old_entries = old_state_entries.get(file_name, {})
        replacements: dict[str, str] = {}
        output_hashes: dict[str, str] = {}
        file_state: dict[str, dict[str, Any]] = {}

        for key in fetch_file.order:
            fetch_entry = fetch_file.entries[key]
            ja_entry = ja_file.entries.get(key) if ja_file else None
            base_entry = base_file.entries.get(key) if base_file else None
            old = old_entries.get(key)
            if not isinstance(old, dict):
                old = None
            identical_ok = bool(old.get("identical_ok")) if old else False
            label = f"{file_name}:{key}"
            en_hash = fetch_entry.canonical_hash

            replacement: str
            out_hash: str
            status: str = STATUS_UNTRANSLATED

            if base_entry is None:
                # 初回同期、または上流に追加されたファイル・ID
                if not bootstrap:
                    report.added_ids.append(label)
                if ja_entry is None:
                    replacement, out_hash, status = fetch_entry.raw, en_hash, STATUS_UNTRANSLATED
                elif ja_entry.canonical_hash == en_hash:
                    if identical_ok:
                        replacement, out_hash, status = ja_entry.raw, ja_entry.canonical_hash, STATUS_OK
                    else:
                        replacement, out_hash, status = fetch_entry.raw, en_hash, STATUS_UNTRANSLATED
                elif ja_entry.signature == fetch_entry.signature:
                    replacement, out_hash, status = ja_entry.raw, ja_entry.canonical_hash, STATUS_OK
                else:
                    replacement, out_hash, status = fetch_entry.raw, en_hash, STATUS_NEEDS_FIX
                    report.needs_fix.append(label)

            else:
                changed = base_entry.canonical_hash != en_hash
                if not changed:
                    if ja_entry is None:
                        replacement, out_hash, status = fetch_entry.raw, en_hash, STATUS_UNTRANSLATED
                        report.untranslated.append(label)
                    elif ja_entry.canonical_hash == en_hash:
                        if identical_ok:
                            replacement, out_hash, status = ja_entry.raw, ja_entry.canonical_hash, STATUS_OK
                        else:
                            replacement, out_hash, status = fetch_entry.raw, en_hash, STATUS_UNTRANSLATED
                            if not old or old.get("status") != STATUS_UNTRANSLATED:
                                report.untranslated.append(label)
                    elif ja_entry.signature != fetch_entry.signature:
                        replacement, out_hash, status = fetch_entry.raw, en_hash, STATUS_NEEDS_FIX
                        report.structure_mismatch.append(label)
                    else:
                        replacement, out_hash, status = ja_entry.raw, ja_entry.canonical_hash, STATUS_OK
                        if old and old.get("en") == en_hash:
                            if old.get("ja") != ja_entry.canonical_hash:
                                # 翻訳者が ja を修正した
                                status = STATUS_OK
                                if old.get("status") in REVIEWED_STATUSES:
                                    report.reviewed.append(label)
                            else:
                                old_status = str(old.get("status", STATUS_OK))
                                status = STATUS_OK if old_status == STATUS_UNTRANSLATED else old_status
                                if status not in (
                                    STATUS_OK,
                                    STATUS_OUTDATED,
                                    STATUS_NEEDS_FIX,
                                ):
                                    status = STATUS_OK
                else:
                    # 英文が変化した
                    if ja_entry is None:
                        replacement, out_hash, status = fetch_entry.raw, en_hash, STATUS_UNTRANSLATED
                        report.untranslated.append(label)
                    elif ja_entry.canonical_hash == en_hash:
                        if identical_ok:
                            replacement, out_hash, status = ja_entry.raw, ja_entry.canonical_hash, STATUS_OK
                        else:
                            replacement, out_hash, status = fetch_entry.raw, en_hash, STATUS_UNTRANSLATED
                            report.untranslated.append(label)
                    elif ja_entry.canonical_hash == base_entry.canonical_hash:
                        # 旧英文のまま残っている（未翻訳のプレースホルダー）
                        if identical_ok:
                            replacement, out_hash, status = fetch_entry.raw, en_hash, STATUS_OK
                        else:
                            replacement, out_hash, status = fetch_entry.raw, en_hash, STATUS_UNTRANSLATED
                            report.untranslated.append(label)
                    elif ja_entry.signature == fetch_entry.signature:
                        # ja が新しい英文の構造に合っている
                        if old and old.get("en") == base_entry.canonical_hash and old.get("ja") != ja_entry.canonical_hash:
                            replacement, out_hash, status = ja_entry.raw, ja_entry.canonical_hash, STATUS_OK
                            report.reviewed.append(label)
                        else:
                            replacement, out_hash, status = ja_entry.raw, ja_entry.canonical_hash, STATUS_OUTDATED
                            report.outdated.append(label)
                    else:
                        # 構造が変わったので fetch の骨格で作り直す
                        replacement, out_hash, status = fetch_entry.raw, en_hash, STATUS_NEEDS_FIX
                        report.needs_fix.append(label)

            replacements[key] = replacement
            output_hashes[key] = out_hash
            state_entry: dict[str, Any] = {
                "en": en_hash,
                "ja": out_hash,
                "status": status,
            }
            if identical_ok:
                state_entry["identical_ok"] = True
            file_state[key] = state_entry

        # 上流で削除されたID
        if base_file is not None:
            for key in base_file.order:
                if key not in fetch_file.entries:
                    report.removed_ids.append(f"{file_name}:{key}")

        new_ja_files[file_name] = render_file(fetch_file, replacements)
        new_state_entries[file_name] = file_state

    state: dict[str, Any] = {
        "schemaVersion": STATE_SCHEMA,
        "entries": new_state_entries,
    }
    counts: Counter[str] = Counter()
    for entries in new_state_entries.values():
        for entry_state in entries.values():
            counts[str(entry_state.get("status"))] += 1

    return SyncResult(
        ja_files=new_ja_files,
        state=state,
        manifest=dict(manifest),
        report=report,
        status_counts=counts,
        bootstrap=bootstrap,
    )


def validate_result(result: SyncResult, fetch_files: dict[str, ParsedFile]) -> None:
    """書き込み前に生成結果を再解析して整合を確かめる。"""
    state_entries = result.state["entries"]
    if set(result.ja_files) != set(fetch_files):
        raise SyncError("生成したファイル一覧が fetch と一致しません")
    for file_name, text in result.ja_files.items():
        if "\r" in text:
            raise SyncError(f"{file_name}: 生成結果に CR が含まれています")
        generated = parse_ftl(text, f"generated:{file_name}")
        fetch_file = fetch_files[file_name]
        if generated.order != fetch_file.order:
            raise SyncError(f"{file_name}: 生成結果のID順が fetch と一致しません")
        file_state = state_entries.get(file_name, {})
        for key in generated.order:
            entry = generated.entries[key]
            fetch_entry = fetch_file.entries[key]
            state_entry = file_state.get(key)
            if state_entry is None:
                raise SyncError(f"{file_name}:{key}: 状態がありません")
            if state_entry.get("en") != fetch_entry.canonical_hash:
                raise SyncError(f"{file_name}:{key}: 英文ハッシュが一致しません")
            if state_entry.get("ja") != entry.canonical_hash:
                raise SyncError(f"{file_name}:{key}: 訳文ハッシュが一致しません")
            status = state_entry.get("status")
            if status == STATUS_UNTRANSLATED:
                if entry.canonical_hash != fetch_entry.canonical_hash:
                    raise SyncError(f"{file_name}:{key}: 未翻訳なのに英文と一致しません")
            elif status in (STATUS_OK, STATUS_OUTDATED, STATUS_NEEDS_FIX):
                if entry.signature != fetch_entry.signature:
                    raise SyncError(f"{file_name}:{key}: 訳文の構造が英文と一致しません")
            else:
                raise SyncError(f"{file_name}:{key}: 不明な status です: {status!r}")


# ---------------------------------------------------------------------------
# 用語集の検査
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class GlossaryTerm:
    id: str
    ja: str
    en_source: str | None
    en_regex: re.Pattern[str] | None
    forbid: tuple[tuple[str, re.Pattern[str]], ...]
    check_en: bool
    note: str


@dataclass(frozen=True)
class GlossaryRule:
    id: str
    regex: re.Pattern[str]
    message: str
    severity: str


@dataclass(frozen=True)
class Glossary:
    terms: tuple[GlossaryTerm, ...]
    rules: tuple[GlossaryRule, ...]
    exceptions: dict[str, frozenset[str]]


def load_glossary(path: Path) -> Glossary:
    data = load_json(path)
    if not isinstance(data, dict):
        raise SyncError(f"用語集がありません: {path}")
    if data.get("schemaVersion") != 1:
        raise SyncError(f"{path}: 未対応の schemaVersion です: {data.get('schemaVersion')!r}")

    terms: list[GlossaryTerm] = []
    seen_ids: set[str] = set()
    raw_terms = data.get("terms", [])
    if not isinstance(raw_terms, list):
        raise SyncError(f"{path}: terms は配列です")
    for raw in raw_terms:
        if not isinstance(raw, dict):
            raise SyncError(f"{path}: terms の要素がオブジェクトではありません")
        term_id = raw.get("id")
        ja = raw.get("ja")
        if not isinstance(term_id, str) or not term_id or not isinstance(ja, str) or not ja:
            raise SyncError(f"{path}: term には id と ja が必要です: {raw!r}")
        if term_id in seen_ids:
            raise SyncError(f"{path}: term id が重複しています: {term_id}")
        seen_ids.add(term_id)
        if ja in ("", " "):
            raise SyncError(f"{path}: term {term_id} の ja が空です")

        en_source = raw.get("en")
        if en_source is not None and not isinstance(en_source, str):
            raise SyncError(f"{path}: term {term_id} の en は文字列です")
        check_en = bool(raw.get("checkEn", en_source is not None))
        en_regex: re.Pattern[str] | None = None
        if check_en:
            if not en_source:
                raise SyncError(f"{path}: term {term_id} は checkEn ですが en がありません")
            try:
                en_regex = re.compile(rf"\b(?:{en_source})\b", re.IGNORECASE)
            except re.error as exc:
                raise SyncError(f"{path}: term {term_id} の en が不正です: {exc}") from exc

        forbid_items: list[tuple[str, re.Pattern[str]]] = []
        raw_forbid = raw.get("forbid", [])
        if not isinstance(raw_forbid, list) or not all(isinstance(x, str) for x in raw_forbid):
            raise SyncError(f"{path}: term {term_id} の forbid は文字列の配列です")
        for source in raw_forbid:
            try:
                forbid_items.append((source, re.compile(source)))
            except re.error as exc:
                raise SyncError(f"{path}: term {term_id} の forbid が不正です: {exc}") from exc

        terms.append(
            GlossaryTerm(
                id=term_id,
                ja=ja,
                en_source=en_source,
                en_regex=en_regex,
                forbid=tuple(forbid_items),
                check_en=check_en,
                note=str(raw.get("note", "")),
            )
        )

    rules: list[GlossaryRule] = []
    raw_rules = data.get("rules", [])
    if not isinstance(raw_rules, list):
        raise SyncError(f"{path}: rules は配列です")
    for raw in raw_rules:
        if not isinstance(raw, dict):
            raise SyncError(f"{path}: rules の要素がオブジェクトではありません")
        rule_id = raw.get("id")
        pattern = raw.get("pattern")
        message = raw.get("message")
        severity = raw.get("severity", "error")
        if not all(isinstance(x, str) and x for x in (rule_id, pattern, message)):
            raise SyncError(f"{path}: rule には id・pattern・message が必要です")
        if severity not in ("error", "warning"):
            raise SyncError(f"{path}: rule {rule_id} の severity は error か warning です")
        try:
            compiled = re.compile(pattern, re.MULTILINE)
        except re.error as exc:
            raise SyncError(f"{path}: rule {rule_id} の pattern が不正です: {exc}") from exc
        rules.append(
            GlossaryRule(id=rule_id, regex=compiled, message=message, severity=severity)
        )

    exceptions_raw = data.get("exceptions", {})
    if not isinstance(exceptions_raw, dict):
        raise SyncError(f"{path}: exceptions はオブジェクトです")
    exceptions: dict[str, frozenset[str]] = {}
    for label, ids in exceptions_raw.items():
        if not isinstance(label, str) or not isinstance(ids, list) or not all(
            isinstance(item, str) for item in ids
        ):
            raise SyncError(f"{path}: exceptions の形式が不正です: {label!r}")
        exceptions[label] = frozenset(ids)

    return Glossary(terms=tuple(terms), rules=tuple(rules), exceptions=exceptions)


def check_glossary(
    ja_files: dict[str, ParsedFile],
    base_files: dict[str, ParsedFile],
    glossary: Glossary,
) -> tuple[list[str], list[str]]:
    """避けたい表記と表記ルールを検査する。error と warning を分けて返す。"""
    errors: list[str] = []
    warnings: list[str] = []
    for file_name, base_file in sorted(base_files.items()):
        ja_file = ja_files.get(file_name)
        if ja_file is None:
            continue
        for key, base_entry in base_file.entries.items():
            ja_entry = ja_file.entries.get(key)
            if ja_entry is None:
                continue
            label = f"{file_name}:{key}"
            ja_text = "\n".join(ja_entry.texts)
            en_text = "\n".join(base_entry.texts)
            translated = ja_entry.canonical_hash != base_entry.canonical_hash
            if not translated:
                # 未翻訳の英語プレースホルダーには用語・表記ルールを適用しない
                continue
            ignored = glossary.exceptions.get(label, frozenset())

            for term in glossary.terms:
                if term.id in ignored:
                    continue
                for source, pattern in term.forbid:
                    match = pattern.search(ja_text)
                    if match is not None:
                        errors.append(
                            f"{label}: 禁止表記「{match.group(0)}」→ 「{term.ja}」に統一してください "
                            f"(term: {term.id}, pattern: {source})"
                        )
                if term.check_en and term.en_regex is not None:
                    if term.en_regex.search(en_text) and term.ja not in ja_text:
                        warnings.append(
                            f"{label}: 英文に「{term.en_source}」がありますが推奨訳「{term.ja}」が含まれていません "
                            f"(term: {term.id})"
                        )

            for rule in glossary.rules:
                if rule.id in ignored:
                    continue
                match = rule.regex.search(ja_text)
                if match is not None:
                    message = (
                        f"{label}: {rule.message}（一致: {match.group(0)!r}） "
                        f"(rule: {rule.id})"
                    )
                    if rule.severity == "error":
                        errors.append(message)
                    else:
                        warnings.append(message)
    return errors, warnings


# ---------------------------------------------------------------------------
# レポートとコマンド
# ---------------------------------------------------------------------------


def print_list(title: str, items: list[str], limit: int = 40) -> None:
    if not items:
        return
    print(f"  {title}: {len(items)}件")
    for item in items[:limit]:
        print(f"    - {item}")
    if len(items) > limit:
        print(f"    … 他 {len(items) - limit} 件")


def print_report(result: SyncResult, ref_name: str, commit: str, dry_run: bool) -> None:
    report = result.report
    print(f"上流: {ref_name} ({commit[:12]})")
    if result.bootstrap:
        print("base が無いため初回同期として処理しました")
    counts = result.status_counts
    print(
        "状態: "
        f"ok={counts.get(STATUS_OK, 0)} "
        f"outdated={counts.get(STATUS_OUTDATED, 0)} "
        f"needs-fix={counts.get(STATUS_NEEDS_FIX, 0)} "
        f"untranslated={counts.get(STATUS_UNTRANSLATED, 0)}"
    )
    print_list("追加ファイル", report.added_files)
    print_list("削除ファイル", report.removed_files)
    print_list("追加ID", report.added_ids)
    print_list("削除ID", report.removed_ids)
    print_list("英文変更（訳を維持・確認待ち）", report.outdated)
    print_list("英文変更（構造変更・要修正）", report.needs_fix)
    print_list("英文変更（翻訳者が対応済み）", report.reviewed)
    print_list("構造不一致（要修正）", report.structure_mismatch)
    print_list("未翻訳", report.untranslated)
    if dry_run:
        print("dry-run のためファイルは書き換えていません")


def command_sync(args: argparse.Namespace, *, dry_run: bool) -> int:
    channel_dir = UPSTREAM_DIR / args.channel
    base_dir = channel_dir / "en-US"
    manifest_path = channel_dir / "manifest.json"
    state_path = channel_dir / "state.json"

    ref_name, commit, fetched_texts, manifest = fetch_snapshot(
        args.repo, args.ref, args.channel
    )
    fetch_files = {
        name: parse_ftl(text, f"fetch:{name}") for name, text in fetched_texts.items()
    }
    base_files = load_ftl_dir(base_dir)
    ja_files = load_ftl_dir(JA_DIR)
    old_state = load_state(state_path)

    result = build_sync(fetch_files, base_files, ja_files, old_state, manifest)
    validate_result(result, fetch_files)
    print_report(result, ref_name, commit, dry_run or args.command == "status")
    if dry_run or args.command == "status":
        return 0

    # ja → base → manifest → state の順に置き換える
    replace_dir_atomic(JA_DIR, result.ja_files)
    replace_dir_atomic(base_dir, fetched_texts)
    write_json_atomic(manifest_path, result.manifest)
    write_json_atomic(state_path, result.state)
    print("同期が完了しました")
    return 0


def command_check(args: argparse.Namespace) -> int:
    channel_dir = UPSTREAM_DIR / args.channel
    base_dir = channel_dir / "en-US"
    state_path = channel_dir / "state.json"
    manifest_path = channel_dir / "manifest.json"

    problems: list[str] = []
    base_files = load_ftl_dir(base_dir)
    ja_files = load_ftl_dir(JA_DIR)
    if not base_files:
        problems.append(f"base がありません: {base_dir}")
    manifest = load_json(manifest_path)
    if not isinstance(manifest, dict):
        problems.append(f"manifest.json がありません: {manifest_path}")
    state_file = load_json(state_path)
    if not isinstance(state_file, dict):
        problems.append(f"state.json がありません: {state_path}")
        state_entries: dict[str, Any] = {}
    else:
        state_entries = state_file.get("entries", {})
        if state_file.get("schemaVersion") != STATE_SCHEMA:
            problems.append(f"state schemaVersion が不一致です: {state_file.get('schemaVersion')!r}")

    if set(base_files) != set(ja_files):
        missing = sorted(set(base_files) - set(ja_files))
        extra = sorted(set(ja_files) - set(base_files))
        if missing:
            problems.append(f"ja に無いファイル: {', '.join(missing)}")
        if extra:
            problems.append(f"ja にある余分なファイル: {', '.join(extra)}")

    if JA_DIR.is_dir():
        for path in sorted(JA_DIR.iterdir()):
            if path.is_file() and path.suffix.lower() == ".ftl":
                raw = path.read_bytes()
                if b"\r" in raw:
                    problems.append(f"{path.name}: CRLF が含まれています")
                if raw.startswith(b"\xef\xbb\xbf"):
                    problems.append(f"{path.name}: BOM が含まれています")

    counts: Counter[str] = Counter()
    for file_name, base_file in sorted(base_files.items()):
        ja_file = ja_files.get(file_name)
        if ja_file is None:
            continue
        if ja_file.order != base_file.order:
            problems.append(f"{file_name}: IDの並びが base と一致しません")
        file_state = state_entries.get(file_name, {})
        for key, base_entry in base_file.entries.items():
            ja_entry = ja_file.entries.get(key)
            if ja_entry is None:
                problems.append(f"{file_name}:{key}: ja にありません")
                continue
            state_entry = file_state.get(key)
            if not isinstance(state_entry, dict):
                problems.append(f"{file_name}:{key}: state.json にありません（sync を実行してください）")
                continue
            status = str(state_entry.get("status"))
            counts[status] += 1
            if state_entry.get("en") != base_entry.canonical_hash:
                problems.append(f"{file_name}:{key}: state の英文ハッシュが base と一致しません")
            if state_entry.get("ja") != ja_entry.canonical_hash:
                problems.append(f"{file_name}:{key}: state の訳文ハッシュが ja と一致しません（sync を実行してください）")
            if status == STATUS_UNTRANSLATED:
                if ja_entry.canonical_hash != base_entry.canonical_hash:
                    problems.append(f"{file_name}:{key}: 未翻訳なのに英文と一致しません")
            elif status in (STATUS_OK, STATUS_OUTDATED):
                if ja_entry.signature != base_entry.signature:
                    problems.append(f"{file_name}:{key}: 訳文の構造が英文と一致しません")
                if ja_entry.canonical_hash == base_entry.canonical_hash and not state_entry.get("identical_ok"):
                    problems.append(f"{file_name}:{key}: 英文のままなのに翻訳済みになっています")
            elif status == STATUS_NEEDS_FIX:
                pass
            else:
                problems.append(f"{file_name}:{key}: 不明な status です: {status!r}")
        for key in ja_file.entries:
            if key not in base_file.entries:
                problems.append(f"{file_name}:{key}: base に無いIDです（sync を実行してください）")

    glossary_errors: list[str] = []
    glossary_warnings: list[str] = []
    try:
        glossary = load_glossary(GLOSSARY_PATH)
        glossary_errors, glossary_warnings = check_glossary(ja_files, base_files, glossary)
    except SyncError as exc:
        problems.append(f"用語集を検査できません: {exc}")

    for warning in glossary_warnings:
        print(f"WARN: {warning}")
    problems.extend(glossary_errors)

    if problems:
        for problem in problems:
            print(f"ERROR: {problem}")
        print(
            f"check: {len(problems)} 件の問題"
            f"（用語エラー {len(glossary_errors)} 件、用語警告 {len(glossary_warnings)} 件）"
        )
        return 1
    print(
        "check: OK "
        f"ok={counts.get(STATUS_OK, 0)} "
        f"outdated={counts.get(STATUS_OUTDATED, 0)} "
        f"needs-fix={counts.get(STATUS_NEEDS_FIX, 0)} "
        f"untranslated={counts.get(STATUS_UNTRANSLATED, 0)} "
        f"glossary_errors=0 glossary_warnings={len(glossary_warnings)}"
    )
    return 0


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description="Winc en-US ロケールの同期")
    parser.add_argument(
        "command",
        nargs="?",
        choices=("sync", "status", "check"),
        default="sync",
        help="sync=取得して反映, status=取得して差分表示のみ, check=現状の検証",
    )
    parser.add_argument(
        "--channel",
        choices=("stable", "nightly"),
        default="stable",
        help="stable=最新の正式版, nightly=最新のプレリリース",
    )
    parser.add_argument("--ref", default=None, help="タグまたはブランチを明示指定")
    parser.add_argument(
        "--repo",
        default=os.environ.get("WINC_REPO") or DEFAULT_REPO,
        help="上流リポジトリ（owner/name）",
    )
    parser.add_argument("--dry-run", action="store_true", help="書き込みを行わない")
    return parser


def main(argv: list[str] | None = None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)
    try:
        if args.command == "check":
            return command_check(args)
        return command_sync(args, dry_run=args.dry_run)
    except SyncError as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
