# Japanese Language Pack

[Winc](https://winc.si/)（[GitHub](https://github.com/DEEIX-AI/Winc)）のインターフェースを日本語で表示するための言語パックです。

## 内容

- 言語タグ: `ja`
- 言語名: 日本語
- 翻訳ファイル: `ja/*.ftl`（Fluent 形式）
- 基準にしている原文: Winc v0.4.0（コミット `4b1a55ec1aafa154ffecc3122385d368af5623c8`）の `crates/winc-i18n/locales/en-US`

## 対応環境

- Winc 0.4.0 以降
- macOS、Linux、Windows
- 追加で必要なプログラム: なし
- 追加の権限: なし（宣言型プラグインのみで、コマンドやプロセスを実行しません）

## 使い方

1. Winc の「設定 → プラグイン」からこのプラグインをインストールして有効にします。
2. 設定の「Interface Language（インターフェース言語）」で「日本語」を選びます。

システムの表示言語が日本語の場合、「System Default」でも日本語が選ばれます。

## 翻訳について

- 翻訳が済んでいないメッセージや、Winc の更新で新しく追加されたメッセージは英語で表示されます。
- Winc の更新に合わせて翻訳を同期していますが、すべての文言が翻訳済みとは限りません。未翻訳・確認待ちの文言は順次更新します。
- 翻訳の誤りや改善案は、配布元リポジトリの Issue または Pull Request でお知らせください。

## 変更履歴

変更内容は [CHANGELOG.md](CHANGELOG.md) を参照してください。

## ライセンス

このプラグインは [GPL-3.0-or-later](LICENSE) の下で配布されます。上流の Winc が GPL-3.0-or-later で配布されており、その en-US ロケールを基にした翻訳を含むためです。
