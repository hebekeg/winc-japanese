## Task names.

format-task-format = フォーマット
format-task-fix = 修正
format-cancelled = キャンセルされました。

## Formatter rows in Settings.

format-tool-custom = カスタム
format-tool-from-project = プロジェクト設定 (.winc/config.json) で指定
format-tool-auto = 自動
format-tool-auto-reason = 自動・{ $reason } に基づく
format-tool-auto-installed = 自動・インストール済み
format-tool-auto-with-reason = { $name } ({ $reason })
format-tool-unset = 未設定
format-tool-off = 無効
format-tool-off-project = プロジェクト設定で無効
format-tool-off-detail = { $task ->
        [fix] この言語モードで実行するフィクサーがありません。再度有効にするにはツールを選んでください。
       *[other] この言語モードで実行するフォーマッターがありません。再度有効にするにはツールを選んでください。
    }
format-tool-fix-unset = プロジェクトにフィクサーが設定されていません。使用するツールを選んでください。
format-tool-no-auto = 自動でツールが選ばれません。使用するツールを選んでください。
format-tool-no-preset = プリセットツールがありません。「カスタムコマンド…」を選んでください。
format-tool-searching = 使用可能なツールを検索中…
format-tool-status-unknown = インストールステータス不明
format-tool-not-installed = 未インストール
format-tool-not-installed-names = { $names } が未インストール
format-tool-list-comma = { "、" }
format-tool-list-separator = { " または " }
format-tool-reads-disk = このコマンドはディスク上のファイルを読み込みます。未保存の変更は反映されません。
format-tool-not-found = 「{ $tool }」が見つかりません。
format-install-link = インストール方法…
format-tool-custom-command = カスタムコマンド…
format-tool-remove = 削除
format-tool-disable = 無効にする

## Confirmation before running.

format-approval-on-save-what = プロジェクトの「保存時の{ $task ->
        [fix] 修正
       *[other] フォーマット
    }」設定
format-approval-on-save-detail = このプロジェクトの .winc/config.json は、毎回の保存前に{ $task ->
        [fix] 問題を修正
       *[other] ファイルをフォーマット
    }するよう要求しています。{ $task ->
        [fix] フィクサー
       *[other] フォーマッター
    }はプロジェクトの設定を読み取って実行するため、このプロジェクトを信頼できる場合にのみ許可してください。
format-approval-project-command = プロジェクト設定の{ $task ->
        [fix] 修正
       *[other] フォーマット
    }コマンド
format-approval-project-command-detail = .winc/config.json のコマンド: { $command }
format-approval-project-tool = プロジェクト内の「{ $tool }」
format-approval-project-tool-detail = { $path } はこのプロジェクトによって提供されています。このプロジェクトを信頼できる場合にのみ実行してください。
format-approval-allow-question = { $what } を許可しますか？
format-approval-run-question = { $what } の実行を許可しますか？
format-approval-allow = 許可
format-approval-run = 実行
format-approval-use-system = インストール済みバージョンを使用
format-approval-deny = 許可しない
format-approval-declined = { $what } を実行しないことを選択しました。
format-approval-needed = 先に { $what } を実行してよいか確認してください。

## Formatting results.

format-unsaved-no-language = ファイルが保存されていないため、言語モードが不明です。ステータスバーで言語モードを選んでください。
format-unsaved-reads-disk = ファイルが保存されていません。{ $language } の{ $task ->
        [fix] 修正
       *[other] フォーマット
    }コマンドは、ディスク上のファイルを読み込む必要があります。
format-save-note = { $tool } で { $count ->
        [one] { $count } 行
       *[other] { $count } 行
    }を{ $task ->
        [fix] 修正しました
       *[other] フォーマットしました
    }
format-save-step-failed = { $task ->
        [fix] 修正
       *[other] フォーマット
    }できませんでした: { $error }
format-organize-note = { $tool } でインポートを整理しました ({ $count ->
        [one] { $count } 行
       *[other] { $count } 行
    })
format-organize-failed = インポートを整理できませんでした: { $error }
format-saved-with-notes = { $name } を保存しました。{ $notes }。
format-note-separator = { "。" }
format-clean = すでにフォーマットされています。変更はありません。
format-clean-selection = 選択範囲はすでにフォーマットされています。変更はありません。
format-clean-named = 「{ $name }」はすでにフォーマットされています。変更はありません。
format-fix-clean = 修正する問題はありません。
format-fix-clean-named = 「{ $name }」に修正する問題はありません。
format-modified-during = { $task ->
        [fix] 修正中
       *[other] フォーマット中
    }にファイルが変更されたため、結果は適用されませんでした。
format-modified-during-named = { $task ->
        [fix] 修正中
       *[other] フォーマット中
    }に「{ $name }」が変更されたため、結果は適用されませんでした。
format-applied = { $tool } で{ $task ->
        [fix] 修正
       *[other] フォーマット
    }し、{ $count ->
        [one] { $count } 行
       *[other] { $count } 行
    }を変更しました。
format-applied-selection = { $tool } で選択範囲を{ $task ->
        [fix] 修正
       *[other] フォーマット
    }し、{ $count ->
        [one] { $count } 行
       *[other] { $count } 行
    }を変更しました。
format-applied-named = { $tool } で「{ $name }」を{ $task ->
        [fix] 修正
       *[other] フォーマット
    }し、{ $count ->
        [one] { $count } 行
       *[other] { $count } 行
    }を変更しました。
format-failed = { $task ->
        [fix] 修正
       *[other] フォーマット
    }できませんでした: { $error }
format-failed-named = 「{ $name }」を{ $task ->
        [fix] 修正
       *[other] フォーマット
    }できませんでした: { $error }

## Errors while running tools.

format-unknown-language = ファイルの言語モードを認識できませんでした。
format-no-fixer-configured = プロジェクトに { $language } のフィクサーが設定されていません ({ $names })。設定で指定できます。
format-no-auto-tool = { $language } には自動で使用できる{ $task ->
        [fix] フィクサー
       *[other] フォーマッター
    }がありません。設定でコマンドを指定してください。
format-tool-turned-off = { $language } の{ $task ->
        [fix] 修正
       *[other] フォーマット
    }は設定で無効になっています。
format-command-empty = コマンドが空です。
format-command-winc-dir-remote = { "{winc-dir}" } はこのコンピューター上で実行するツールでのみ使用できます。
format-command-winc-dir-failed = Winc を含むフォルダーが見つかりませんでした。
format-remote-cwd-unavailable = Couldn’t determine the remote working directory. The tool wasn’t run
format-command-unclosed-single-quote = コマンド内の単一引用符が閉じられていません。
format-command-unclosed-double-quote = コマンド内の二重引用符が閉じられていません。
format-no-formatter-installed = { $language } のフォーマッターがインストールされていません ({ $names })。
format-no-range = 「{ $tool }」は選択範囲をフォーマットできません。
format-range-reads-file = 「{ $tool }」はファイル全体に対して動作するため、選択範囲をフォーマットできません。
format-preset-tool-not-found = プロジェクトは { $preset } ({ $reason }) を使用していますが、「{ $tool }」が見つかりませんでした。
format-no-permission = 「{ $tool }」は実行できません。
format-spawn-failed = 「{ $tool }」を開始できませんでした ({ $error })。
format-input-failed = Couldn’t send all the input to “{ $tool }”. Its output was ignored ({ $error })
format-plugin-not-ready = 「{ $name }」はドキュメントをフォーマットする前に停止しました。
format-plugin-no-access = 「{ $name }」にはこのファイルを読み取る権限がないため、フォーマットできません。
format-timeout = 「{ $tool }」は { $count ->
        [one] { $count } 秒
       *[other] { $count } 秒
    }以内に完了しませんでした。新しくインストールしたツールは初回に時間がかかることがあります。もう一度試してください。
format-output-too-large = 「{ $tool }」の出力が { $size } MB を超えています。
format-exit-code = 終了コード { $code }
format-killed-by-signal = シグナルによって終了されました。
format-transcript-note = (作業ディレクトリー: ファイルのフォルダー。{ $status })
format-tool-error = 「{ $tool }」が失敗しました (終了コード: { $code })。
format-tool-exited = 「{ $tool }」が予期せず終了しました。
format-no-output = 「{ $tool }」は出力を返しませんでした。
format-output-unrelated = 「{ $tool }」がテキストと無関係な出力を返したため、何も適用されませんでした。
format-temp-file-local-only = 「{ $tool }」のコマンドは { "{temp-file}" } を使用しますが、ローカルファイルでのみ動作します。
format-temp-file-failed = 一時ファイルを使用できませんでした: { $error }
format-output-not-utf8 = 「{ $tool }」の出力は UTF-8 テキストではありません。
format-eslint-unreadable = 「{ $tool }」の結果を読み取れませんでした。
format-eslint-parse-error = 解析エラー
format-eslint-fatal = { $message } ({ $line }:{ $column })
format-error-position = { " " }({ $line }:{ $column })
format-file-too-large = ファイルが大きすぎます。
format-json-syntax-error = { $line } 行 { $column } 列に無効な JSON があります。
format-temp-space = Not enough free space on the volume for temporary formatting files. Free up some space and try again.
format-json-depth-limit = JSON の入れ子が深すぎます。
format-json-builtin = 組み込み JSON

## Installation guide.

format-install-title = フォーマッターをインストール
format-install-not-found-one = 「{ $tool }」が見つかりませんでした。
format-install-not-found-many = フォーマッターが見つかりませんでした。次のいずれかをインストールしてください。Winc は最初にインストールされたものを使用します: { $tools }
format-install-quoted = 「{ $name }」
format-install-list-separator = { "、" }
format-install-intro =
    Winc には組み込みのフォーマッターやフィクサーはありません。
    システムまたはプロジェクトにインストールされているツールを使用します。インストールしたら、もう一度試してください。
    Winc を再起動する必要はありません。
format-install-run-any = 次のいずれかのコマンドをターミナルで実行してください (先にパッケージマネージャーをインストールしてください):
format-install-run-here = ターミナルで実行 (このコンピューターで利用可能):
format-install-other = その他の方法:
format-install-docs = ドキュメント: { $url }
format-install-project-declared = プロジェクトの package.json にはすでにこの依存関係が宣言されています。プロジェクトの依存関係をインストールしてください:
format-install-add-to-project = プロジェクトの開発依存関係として追加してください (チームと同じバージョン):
format-install-note-rustfmt = rustfmt は Rust ツールチェーンに含まれています。見つからない場合は、rustup でインストールしてください。
format-install-note-gofmt = gofmt は Go に含まれています。
format-install-note-eslint = ESLint は通常プロジェクトにインストールされています。このコマンドは ESLint をインストールし、設定ファイルを作成します。
format-install-note-clang-format = macOS の Xcode と Command Line Developer Tools には clang-format が含まれています。
format-install-note-swift-format = Xcode 16 以降と Command Line Developer Tools には swift-format が含まれています。
format-install-note-xmllint = xmllint は macOS にプリインストールされています。
