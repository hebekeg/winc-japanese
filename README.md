# winc-japanese

Winc のインターフェースを日本語で表示するための言語パック（`plugins/hebekeg.japanese`、言語タグ `ja`）と、その翻訳を上流の en-US に追従させる同期ツールのリポジトリです。

## Winc での使い方

Winc にプラグインとして導入すると、インターフェースを日本語で表示できます。

- 対応 Winc: 0.4.0 以降
- 対応環境: macOS、Linux、Windows
- 追加で必要なプログラム・権限: なし（宣言型プラグインのみで、コマンドやプロセスを実行しません）

### インストール

1. Winc の「設定 → プラグイン」からこのプラグインをインストールして有効にします。
2. 設定の「Interface Language（インターフェース言語）」で「日本語」を選びます。

システムの表示言語が日本語の場合、「System Default」でも日本語が選ばれます。

プラグインの詳細は [plugins/hebekeg.japanese/README.md](plugins/hebekeg.japanese/README.md) を参照してください。

### 翻訳について

- 翻訳が済んでいないメッセージや、Winc の更新で新しく追加されたメッセージは英語で表示されます。
- 翻訳の誤りや改善案は、Issue または Pull Request でお知らせください。

## 開発者向け: 翻訳の同期と検証

このリポジトリでは、上流 Winc の en-US ロケールを取得し、日本語訳とその状態を管理します。

### リポジトリ構成

- `plugins/hebekeg.japanese/` — 配布する Winc プラグイン
  - `plugins/hebekeg.japanese/ja/*.ftl` — 配布する翻訳（常に最新の base en-US と同じID順・書式）
  - `plugins/hebekeg.japanese/plugin.json` — プラグインマニフェスト
  - `plugins/hebekeg.japanese/README.md` — プラグインの説明
  - `plugins/hebekeg.japanese/CHANGELOG.md` — 変更履歴
- `upstream/<channel>/en-US/*.ftl` — 現在の `ja` の元になっている en-US（base）
- `upstream/<channel>/manifest.json` — base のタグ・コミットSHA・取得日時・ファイルハッシュ
- `upstream/<channel>/state.json` — エントリごとの英文/訳文ハッシュと状態
- `glossary/ja-style.md` — 日本語翻訳の文体・表記ルール
- `glossary/ja-terms.json` — 推奨訳・禁止表記・表記ルールの定義（`check` が検査に使う）
- `scripts/main.py` — 取得・比較・同期・検証

### コマンド

```sh
# 最新の stable を取得して同期（ja / base / state を更新）
.venv/Scripts/python.exe scripts/main.py sync

# 書き込まずに差分だけ表示
.venv/Scripts/python.exe scripts/main.py status

# 特定のタグ・ブランチを対象にする
.venv/Scripts/python.exe scripts/main.py status --ref v0.4.1-nightly.4
.venv/Scripts/python.exe scripts/main.py sync --channel nightly

# 現在の ja と base / state の整合、用語・表記ルールを検証
.venv/Scripts/python.exe scripts/main.py check
```

`check` は翻訳済みのエントリだけを用語・表記ルールの対象にします。未翻訳の英語プレースホルダーは検査しません。違反は `ERROR`、推奨訳の不足は `WARN` として表示されます。

`status` は常に書き込みません。`sync` は `--dry-run` を付けると書き込みません。

### 状態（`state.json` の `status`）

| status | 意味 |
| --- | --- |
| `ok` | 翻訳済み |
| `outdated` | 英文が変わったが構造は同じ。既存訳を残してあり確認待ち |
| `needs-fix` | 英文の構造（変数・参照・select の枝・属性）が変わった。fetch の骨格で作り直し済み |
| `untranslated` | 英語のまま。翻訳対象 |

- 英文が変わったIDは、構造が同じなら既存訳を残して `outdated` になります。`ja` を直して再度 `sync` すると `ok` に戻ります
- `outdated` / `needs-fix` のまま `ja` を変えずにいると、次回以降も印が残ります
- 意図的に英語と同じ訳にする場合は、該当エントリに `"identical_ok": true` を手で付けます

### 翻訳ルール

- 表記と文体の方針は [glossary/ja-style.md](glossary/ja-style.md) を参照してください
- 単数・複数や月の表現など、日本語では分割が不要な `select` 分岐も、上流の構造を維持するために枝を残してすべて訳します
- 推奨訳と禁止表記は `glossary/ja-terms.json` に定義します。新しい用語を訳す前にここへ追加します
- 意図的に用語集と違う訳にする場合は、`glossary/ja-terms.json` の `exceptions` に `ファイル名:ID` と term / rule の ID を登録します

#### 翻訳の手順

1. `status` で未翻訳・確認待ち・上流の変更を確認する
2. 新しい用語は `glossary/ja-terms.json` に追加する
3. `plugins/hebekeg.japanese/ja/*.ftl` の訳文だけを編集する
4. `sync` で翻訳の更新を `state.json` に反映する（`outdated` の解除もここで行われる）
5. `check` で検証し、`ERROR` を修正して `WARN` を確認する

`ja` を編集しただけでは `state.json` のハッシュと一致しないため、`check` は先に `sync` を実行するよう案内します。プロジェクトの作業ルールは [AGENTS.md](AGENTS.md) を参照してください。

#### AI と人の役割

翻訳は AI と人が分担し、どちらの向きでも最終確認は必ず人が行います。

- **人が翻訳 → AI が確認**：人が書いた訳文を AI が読み、原文との意味のずれ、用語・表記ルール違反、不自然な日本語を指摘します。指摘を反映するかは人が判断します
- **AI が翻訳 → 人が確認**：AI が書いた訳文は下書きとして扱い、人が原文と照らして意味・用語・文体を確認してから採用します
- `check` は用語・表記ルールの機械検査であり、意味の正しさまでは保証しません。最終的な品質の責任はレビューする人にあります
- AI が生成した訳文を確認なしでそのまま取り込まないでください

### GitHub トークンと認証

- `status` / `sync` は上流のファイル一覧取得に GitHub API を使います。認証情報は `GITHUB_TOKEN` → `GH_TOKEN` の順で読みます（公開リポジトリ読み取り専用のトークンでかまいません）
- トークンが未設定でも動作します（未認証は1時間あたり60回程度のレート制限があります）。認証する場合は、コマンド実行時だけ環境変数を渡してください。`GH_TOKEN` は `gh` コマンドが優先してしまうため、通常のシェル環境に常設しないのがおすすめです
  ```sh
  GITHUB_TOKEN=... uv run python scripts/main.py status
  ```
- `.env` は自動では読み込みません。また、リポジトリ内にトークン入りのファイルを置かないでください（`.env` / `.env.*` は `.gitignore` 済みです）
- CI で認証が必要な場合は GitHub Actions の Secrets を使います（現在の CI は `check` のみでトークン不要です）
- プラグイン本体（`plugins/hebekeg.japanese`）は宣言型の言語パックであり、GitHub API やトークンを使いません。Winc 本体の設定にある「GitHub Token」も、この同期スクリプトのトークンとは別物です

## ライセンス

このリポジトリは GPL-3.0-or-later で配布されます。上流の Winc が GPL-3.0-or-later で配布されており、その en-US ロケールを基にした翻訳を含むためです。全文は [LICENSE](LICENSE) を参照してください。プラグインフォルダ内にも同じ内容の `plugins/hebekeg.japanese/LICENSE` を置いています。
