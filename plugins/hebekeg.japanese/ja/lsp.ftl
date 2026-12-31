## Status bar. Items read “name · state”; the name is “Language server” until a server is found.

lsp-idle = 言語サーバー・未起動
lsp-idle-name = { $server }・未起動
lsp-status-searching = 言語サーバー・検索中…
lsp-status-missing = 言語サーバー・見つかりません
lsp-status-not-installed = 言語サーバー・未インストール
lsp-unavailable-short = 言語サーバー・利用不可
lsp-ready-more = { $server } ほか { $count }件
lsp-starting = { $server }・起動中…
lsp-stopping = { $server }・停止中…
lsp-progress = { $server }・処理中…
lsp-progress-percent = { $server }・{ $percent }%
lsp-failed = { $server }・起動できませんでした
lsp-elsewhere-short = { $server }・別のウィンドウ

## Status item tooltips and search results.

lsp-searching = 言語サーバーを検索中…
lsp-missing = 言語サーバーが見つかりません
lsp-project-selection-unknown = プロジェクトは lsp.select で「{ $server }」を選択しましたが、{ $language } で利用できるサーバーではありません。代わりに既定のサーバーを使用します。
lsp-large-file = 言語サーバーは大きなファイルに対応していません。
lsp-unavailable = このドキュメントでは言語サーバーを使用できません。
lsp-ready = { $server }・{ $errors ->
        [one] { $errors }件のエラー
       *[other] { $errors }件のエラー
    }、{ $warnings ->
        [one] { $warnings }件の警告
       *[other] { $warnings }件の警告
    }
lsp-progress-title = { $server }・{ $title }
lsp-progress-title-percent = { $server }・{ $title }・{ $percent }%
lsp-elsewhere = このファイルの言語サーバー機能は別のウィンドウで提供されています。
lsp-origin-project = { $project } の言語サーバーを使用しています。

## Status bar menu and problem list.

lsp-menu = 言語サーバー
lsp-log = サーバーログを表示
lsp-log-name = 「{ $server }」のログ
lsp-problems = 問題を表示
lsp-problems-title = 問題
lsp-no-problems = 言語サーバーによって報告された問題はありません。
lsp-problem-line = { $line } 行
lsp-problems-hidden = { $count ->
        [one] 表示されていない問題が他に { $count }件あります。
       *[other] 表示されていない問題が他に { $count }件あります。
    }
lsp-revoke = このプロジェクトで言語サーバーを無効にする
lsp-silence = このプロジェクトでは今後確認しない

## Enable prompt.

lsp-offer = 「{ $project }」で「{ $server }」を有効にしますか？
lsp-offer-project-options = このプロジェクトではサーバーのオプションが設定されています。言語サーバーはこのプロジェクトのコードを実行する可能性があります。
lsp-offer-trust = 言語サーバーはこのプロジェクトのコードを実行する可能性があります。
lsp-enable = 有効にする

## Server start failures and exits.

lsp-exited = 言語サーバーが終了しました。
lsp-command-empty = 言語サーバーのコマンドが空です。
lsp-command-relative = 言語サーバーのコマンドは、絶対パスまたはプログラム名である必要があります。
lsp-command-invalid = 言語サーバーのコマンドが無効です: { $error }
lsp-command-not-found = このコンピューターには「{ $command }」の実行可能ファイルがありません。
lsp-host-unavailable = 言語サーバーのホストに問い合わせできません。
lsp-install-window-unavailable = 選択したホストでエディターウィンドウを開いてから、もう一度インストールしてください。
lsp-start-failed = 「{ $server }」を起動できませんでした。
lsp-fell-back = 「{ $from }」を起動できませんでした: { $reason }。代わりに「{ $to }」が利用できます。

## Command status on the settings page.

lsp-cannot-run = 実行できません
lsp-command-missing = コマンドが見つかりません
lsp-server-detail = { $path }・{ $detail }

## Formatting, code actions, and renaming.

lsp-format-failed = 言語サーバーはこのテキストをフォーマットできませんでした。
lsp-no-actions = この位置で利用できるコードアクションはありません。
lsp-quick-fix = クイックフィックス
lsp-diagnostic-copied = 診断情報をコピーしました。
lsp-actions-refactor = リファクタリング
lsp-actions-other = その他
lsp-rename-hint = { common-key-enter } 名前を変更・Esc キャンセル
lsp-renaming = 名前を変更中…
lsp-rename-unavailable = 言語サーバーはこの位置のシンボルの名前を変更できません。
lsp-edit-failed = 言語サーバーからの編集を適用できませんでした。

lsp-missing-local = このコンピューターのログイン PATH では見つかりません・{ $servers }
lsp-missing-wsl = WSL ディストリビューション「{ $distro }」では見つかりません・{ $servers }
lsp-missing-ssh = SSH ホスト「{ $host }」では見つかりません・{ $servers }
lsp-status-crashed = { $server }・停止
lsp-crashed = 「{ $server }」が予期せず停止しました。
lsp-launch-error = 実行可能ファイルのパスと実行権限を確認してください。
lsp-timeout-command = サーバーがタイムアウトしました。「{ $command }」をターミナルで実行して、ツールチェーンの不足やバージョンの不一致がないか確認してください。
lsp-timeout = サーバーがタイムアウトしました。サーバーのバージョンを確認するコマンドをターミナルで実行して、ツールチェーンの不足やバージョンの不一致がないか確認してください。
lsp-invalid-capabilities = サーバーの機能情報が無効です。サーバーを更新してください。
lsp-protocol-error = 言語サーバーの応答が無効です。サーバーを更新してください。
lsp-rejected = サーバーがリクエストを拒否しました。設定とログを確認してください。
lsp-transport-error = サーバーとの通信が切断されました。ログを確認してください。
lsp-exited-early = サーバーは準備が整う前に停止しました。
lsp-exit-code = 終了コード { $code }
lsp-show-log = ログを表示
lsp-retry = 再起動

## Language server installation.

lsp-install = インストール
lsp-install-plugin = 公式プラグインをインストール
lsp-install-server = { $server } をインストール
lsp-install-enable-terminal = ターミナルを有効にして { $server } をインストール
lsp-install-requires = 「{ $command }」を実行するには { $tool } が必要です。
lsp-install-path = インストーラーは完了しましたが、Winc は「{ $server }」を見つけられませんでした。そのディレクトリーが PATH に含まれているか確認してください。
lsp-install-with-terminal = ターミナルを有効にしてインストール
