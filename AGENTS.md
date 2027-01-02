# winc-japanese プロジェクトルール

グローバル共通ルール（`~/.config/opencode/AGENTS.md`）に加えて、このリポジトリで作業するときはこの内容に従う。

## このリポジトリは何か

- Winc（`DEEIX-AI/Winc`）の日本語言語パック `plugins/hebekeg.japanese`（言語タグ `ja`）と、その翻訳を上流 en-US に追従させる同期ツールのリポジトリ
- ライセンスは GPL-3.0-or-later（ルートと `plugins/hebekeg.japanese/` の両方に `LICENSE` がある）
- 現在の基準 en-US は `upstream/stable/manifest.json` の `ref` と `commit` を参照する

## 作業前に読むもの

1. `README.md` — 構成、コマンド、状態（`status`）の意味
2. `glossary/ja-style.md` — 日本語翻訳の文体・表記ルール
3. `glossary/ja-terms.json` — 推奨訳と禁止表記、表記ルール

## コマンド

Python は `.venv`（Python 3.15）と `uv` を使う。

```sh
uv sync --frozen
uv run python scripts/main.py status                 # 最新 stable を取得し、書き込みなしで差分表示
uv run python scripts/main.py sync                   # 最新 stable を取得して ja / base / state を更新
uv run python scripts/main.py check --channel stable # オフラインで整合・用語・表記を検証
uv run python scripts/main.py status --channel stable --ref v0.4.1-nightly.4  # nightly のプレビュー
```

- `scripts/main.py` は Windows では `.venv/Scripts/python.exe scripts/main.py ...` でも実行できる
- `sync` / `status` はネットワークを使う。`check` は使わない
- `--channel nightly` は nightly 用の base / state を別に持つ。stable の base を nightly で進めない
- スクリプトを変更したら、少なくとも `check` と合成データでの確認を行う

## 翻訳ファイルの扱い

- `plugins/hebekeg.japanese/ja/*.ftl` の構造（ID、並び順、変数、`select` の枝、属性、コメント、インデント）はスクリプトが管理する。**人間やエージェントは訳文（TextElement）だけを編集する**
- 未翻訳のIDは英語のプレースホルダーが入っている。`state.json` の `status` が `untranslated` / `outdated` / `needs-fix` のものを直す
- 英文が変わっても構造が同じIDは、既存訳を残したまま `outdated` になる。訳文を確認・修正して `sync` を回すと `ok` になる
- 構造が変わったIDは fetch の骨格（英語）で作り直され `needs-fix` になる。構造を手で書き換えず、本文を訳す
- 単数・複数や月の分岐など、日本語では分割が不要な `select` の枝も構造維持のために残し、すべての枝を訳す
- 意図的に英語と同じ訳にする場合だけ、`state.json` の該当エントリに `"identical_ok": true` を付ける
- エントリを手で追加・削除・改名しない。上流の追加・削除は `sync` に任せる
- 改行は LF、文字コードは UTF-8（BOM なし）

### 翻訳の手順

1. `status` で未翻訳・確認待ち・上流の変更を確認する
2. 新しい用語は先に `glossary/ja-terms.json` へ追加する
3. `ja/*.ftl` の訳文だけを編集する
4. `sync` で翻訳の更新を `state.json` に反映する（`outdated` の解除もここで行われる）
5. `check` で構文・構造・用語・表記ルールを検証する。`ERROR` は必ず直し、`WARN` は内容を確認する

`sync` の前に `sync --dry-run` を使うと、上流の変更があるときに何が追加・変更・削除されるかを先に確認できる。

## 用語集

- 用語を追加・変更するときは `glossary/ja-terms.json` と `glossary/ja-style.md` を更新する
- 禁止表記は部分一致に注意する（例: `フォルダ(?!ー)`。`カット` は `ショートカット` に一致する）
- 文脈で訳語が変わる語は自動禁止にせず、`checkEn` の警告だけにするか `exceptions` に `ファイル名:ID` と term / rule ID を登録する
- 用語検査は翻訳済み（英文と異なる）エントリだけが対象。未翻訳の英語プレースホルダーは検査しない

## 状態ファイルと上流スナップショット

- `upstream/<channel>/en-US/*.ftl`、`manifest.json`、`state.json` はスクリプトが管理する。手で編集しない
- `state.json` のハッシュは `span` を除いた正規化 JSON から作る。比較方式を変えない
- `ja` と base は同じファイル名・ID順・書式に保つ。`serialize()` は使わず、原文を骨格にして生ブロックを差し替える方式を維持する
- `offline` で状態だけ更新する機能は現状ない。翻訳後の `sync` はネットワークを使う

## バージョンとレジストリ

- プラグインの `version` と Winc のバージョンは連動させない。`plugin.json` の `winc` は動作確認した最も古い stable の下限だけを書き、上限は付けない
- 現在の下限は `"winc": ">=0.4.0"`。絶対的な下限は `0.3.978`
- stable の Winc に追従したらプラグイン版を MINOR、誤訳修正は PATCH、プラグインの契約を壊す変更だけ MAJOR にする
- Winc が 1.0.0 になっても、それを理由にプラグインを 1.0.0 にしない
- `plugins/hebekeg.japanese/CHANGELOG.md` には基準にした Winc のタグとコミットを残す
- レジストリ登録・更新は公開リポジトリが前提。登録ファイルはコミットSHAを固定する

## GitHub 操作と公開

- commit はローカルで行ってよいが、**push・PR 作成・リポジトリの公開設定変更・Winc Registry への登録や更新は、実行前に差分と内容をユーザーに示して確認を取る**
- `scripts/main.py` は標準の `GITHUB_TOKEN` → `GH_TOKEN` の順で読み取り専用トークンを読む。ローカルで専用の環境変数に保管している場合は、コマンド実行時だけ `GITHUB_TOKEN` として渡す。`GH_TOKEN` は `gh` コマンドと競合するので通常環境に置かない
- 読み取り専用トークンを push や PR 作成に使わない。トークンの値をファイル・ログ・チャットに出さない
- ローカル専用のラッパーやトークン入りのファイルは `scripts/local/` に置く（`.gitignore` 済みでコミットされない）
- private の間は公開リポジトリを前提とする操作（Registry 登録・更新）は行わない
- `plugins/hebekeg.japanese/` は単体でレジストリ登録できる形（`plugin.json`、`README.md`、`CHANGELOG.md`、`LICENSE`、`ja/`）を保つ。Git URL インストールはリポジトリ直下か1階層下の `plugin.json` しか見ないため、必要なら ZIP 配布か別リポジトリを使う
- GitHub Actions は `sync-upstream.yml`（毎日自動で上流 stable を同期・push、更新時は GitHub Issue で通知）、`release.yml`（手動で `wp release` と GitHub Release）、`publish-registry.yml`（手動で `wp publish`、Secrets の `WINC_REGISTRY_TOKEN` が必要）の3本と、Release 作成を共有する再利用ワークフロー `create-release.yml`。自動同期以外のリリース・Registry 操作は手動実行のみにする。`publish-registry.yml` も `dry_run` 無効時は現在の版の Release を無ければ作成する

## 開発ルール

- Python の依存は `pyproject.toml` と `uv.lock` で管理する。新しい依存を追加する前に標準ライブラリで済まないか確認する
- `scripts/main.py` の公開コマンドは `sync` / `status` / `check`、オプションは `--channel` / `--ref` / `--repo` / `--dry-run`
- スクリプトの出力とコマンド結果は日本語で利用者に見せる。エラーは `SyncError` にまとめる
- CI（`.github/workflows/ci.yml`）は `ubuntu-slim` で `astral-sh/setup-uv` と `uv sync --frozen`、`scripts/main.py check --channel stable` を実行し、別ジョブで `wp check plugins/hebekeg.japanese --ci` を実行する。Action は commit SHA で固定し、ランナーの15分制限を超える処理を足さない
- ワークフローで使う `winc-wp` は `0.1.5` に固定し、Node.js は `actions/setup-node` で指定する。更新するときは README の記載も合わせる
