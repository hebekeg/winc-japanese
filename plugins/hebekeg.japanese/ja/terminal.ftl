## Panel

terminal-dock-bottom = 下にドッキング
terminal-dock-right = 右にドッキング
terminal-tabs-top = タブを上部に表示
terminal-tabs-right = タブを右側に表示
terminal-maximize-panel = パネルを最大化
terminal-restore-panel = パネルを元に戻す
terminal-move-to-editor = ターミナルをエディター領域へ移動
terminal-move-to-panel = ターミナルをパネルへ移動
terminal-tab-default-name = ターミナル
terminal-tab-remote = { $name } ({ $host })
terminal-new = 新規ターミナル
terminal-more = その他の操作
terminal-switch = ターミナルを切り替え
terminal-keep-running = Keep Running After Window Closes
terminal-stop-keeping = Don’t Keep Running After Window Closes
terminal-keep-failed = This terminal can’t keep running after the window closes
terminal-module-disabled = ターミナルモジュールが有効になっていません。

## Terminal helper

terminal-helper-missing = ターミナルヘルパーが見つかりませんでした。Winc を再インストールしてください。
terminal-helper-start-failed = ターミナルヘルパーを起動できませんでした: { $error }
terminal-start-not-found = プログラム「{ $program }」が見つかりませんでした。
terminal-start-failed = 「{ $program }」を起動できませんでした: { $error }
terminal-needs-conpty = ターミナルには Windows 10 バージョン 1809 以降が必要です。
terminal-helper-exited = ターミナルヘルパーが終了しました。
terminal-helper-version-mismatch = ターミナルヘルパーのバージョンが Winc と一致しません。Winc を再インストールしてください。
terminal-process-exited = プロセスが終了しました (終了コード: { $code })。
terminal-disconnected = ターミナルの接続が切断されました。
terminal-preparing = { $host } でターミナルを準備中…
terminal-restart = 再起動
terminal-restart-confirm = このターミナルを再起動しますか？
terminal-restart-confirm-detail = このターミナルへの接続が切断されました。再起動すると、このターミナルで実行中のプログラムは終了します。
terminal-restart-confirm-action = 再起動

## Commands and output

terminal-command-fallback = コマンド
terminal-quoted-command = 「{ $command }」
terminal-command-failed = { $name } が終了コード { $code } で失敗しました ({ $duration })。
terminal-command-finished = { $name } が完了しました ({ $duration })。
terminal-command-copied = コマンドをコピーしました。
terminal-recent-dirs-placeholder = Filter recent directories…
terminal-recent-dirs-count = { $count ->
    [one] 1 directory
   *[other] { $count } directories
}
terminal-recent-dirs-empty = No other recent directories in this terminal
terminal-recent-dirs-busy = A program is running in the terminal
terminal-recent-dirs-unavailable = No active terminal session
terminal-output-restored = 前回のセッションの出力
terminal-no-failed-commands = 失敗したコマンドはありません。
terminal-run-failed-diagnostic = コマンドが失敗しました: { $command }
terminal-no-error-location = 最後に失敗したコマンドの出力にファイルの場所は見つかりませんでした。
terminal-error-position = エラー { $index }/{ $total }: { common-key-enter } 開く
terminal-folded-lines-unit = { $count ->
        [one] 行
       *[other] 行
    }
terminal-selection-copied = 選択範囲をコピーしました。
terminal-link-open-failed = リンクを開けませんでした: { $error }
terminal-port-forwarded = { $host } のポート { $remote } はローカルポート { $local } に転送されています。
terminal-port-forward-failed = { $host } のポート { $remote } を転送できませんでした: { $error }
terminal-port-not-listening = { $host } のポート { $remote } では何も待ち受けていません。
terminal-notification = { $title }: { $body }
terminal-status-permission = 承認が必要
terminal-status-question = 回答が必要
terminal-status-auth = サインインが必要
terminal-status-blocked = 確認が必要
terminal-status-error = 失敗

## Find

terminal-find-placeholder = ターミナル内を検索
terminal-find-searching = 検索中…
terminal-find-no-results = 結果なし

## Close confirmation

terminal-quit-confirm-one = Winc を終了して「{ $name }」を終了させますか？
terminal-quit-confirm-many = { $count ->
        [one] Winc を終了して、実行中の { $count }件のプログラムを終了させますか？
       *[other] Winc を終了して、実行中の { $count }件のプログラムを終了させますか？
    }
terminal-quit-confirm-detail = ターミナルでプログラムがまだ実行中です。Winc を終了すると、実行中のプログラムは終了します。
terminal-close-window-confirm-one = ウィンドウを閉じて「{ $name }」を終了させますか？
terminal-close-window-confirm-many = { $count ->
        [one] ウィンドウを閉じて、実行中の { $count }件のプログラムを終了させますか？
       *[other] ウィンドウを閉じて、実行中の { $count }件のプログラムを終了させますか？
    }
terminal-close-window-confirm-detail = このウィンドウのターミナルでプログラムがまだ実行中です。ウィンドウを閉じると、実行中のプログラムは終了します。
terminal-switch-folder-confirm-one = 別のフォルダーを開いて「{ $name }」を終了させますか？
terminal-switch-folder-confirm-many = { $count ->
        [one] 別のフォルダーを開いて、実行中の { $count }件のプログラムを終了させますか？
       *[other] 別のフォルダーを開いて、実行中の { $count }件のプログラムを終了させますか？
    }
terminal-switch-folder-confirm-detail = ターミナルでプログラムがまだ実行中です。このウィンドウで別のフォルダーを開くと、現在のフォルダーのターミナルが閉じられ、実行中のプログラムは終了します。
terminal-switch-folder-confirm-button = 開く
terminal-close-folder-confirm-one = フォルダーを閉じて「{ $name }」を終了させますか？
terminal-close-folder-confirm-many = { $count ->
        [one] フォルダーを閉じて、実行中の { $count }件のプログラムを終了させますか？
       *[other] フォルダーを閉じて、実行中の { $count }件のプログラムを終了させますか？
    }
terminal-close-folder-confirm-detail = ターミナルでプログラムがまだ実行中です。フォルダーを閉じると、実行中のプログラムは終了します。
terminal-close-confirm = 「{ $name }」を終了させますか？
terminal-close-confirm-detail = このターミナルタブを閉じると、このタブで実行中のプログラムは終了します。
terminal-paste-confirm = { $count ->
        [one] ターミナルに { $count } 行を貼り付けますか？
       *[other] ターミナルに { $count } 行を貼り付けますか？
    }
terminal-paste-confirm-detail = ターミナルで実行中のプログラムは括弧付き貼り付けを有効にしていないため、各行はすぐに個別のコマンドとして実行されます。
terminal-upload-started = クリップボードを { $host } に送信中…
terminal-upload-failed = クリップボードをリモートホストに送信できませんでした: { $error }
terminal-upload-other-host = Files on another host can’t be sent to this terminal
terminal-upload-folder = フォルダーはリモートターミナルに貼り付けできません: { $name }
terminal-upload-too-large = { $size } はリモートホストに送信するには大きすぎます (上限 { $limit })。
terminal-upload-no-image = クリップボードの画像を読み取れませんでした。
terminal-upload-no-folder = リモートホストに保存先のフォルダーを作成できませんでした。
terminal-upload-elsewhere = リモートホストに送信しました: { $path }
terminal-image-paste-failed = クリップボードの画像を貼り付けできませんでした: { $error }
terminal-image-saved-elsewhere = クリップボードの画像を { $path } に保存しました。

## 运行配置。

terminal-shell-select = シェルを選択
terminal-run-menu = Run
terminal-run-init = Initialize Run Configurations
terminal-run-select = 実行構成を選択
terminal-run-again = もう一度実行
terminal-run-confirm = 「{ $name }」を実行しますか？
terminal-run-confirm-detail = このコマンドはプロジェクトの .winc/run.json に定義されており、ユーザー権限で実行されます。このプロジェクトを信頼できる場合にのみ実行してください。
terminal-run-confirm-detected = Winc はプロジェクトのファイルからこのコマンドを生成しました。このコマンドはプロジェクトのコードを実行します。このプロジェクトを信頼できる場合にのみ実行してください。
terminal-run-confirm-command = コマンド: { $command }
terminal-run-confirm-cwd = 作業ディレクトリー: { $cwd }
terminal-run-confirm-env = 環境変数: { $variable }
terminal-run-confirm-env-file = Environment file: { $path }
terminal-run-env-file-remote = This remote connection cannot securely pass variables from “{ $path }”
terminal-run-env-file-outside = The environment file “{ $path }” must be inside the project folder
terminal-run-env-file-read = Cannot read environment file “{ $path }”: { $error }
terminal-run-env-file-encoding = Save the environment file “{ $path }” as UTF-8
terminal-run-env-file-invalid = Invalid line { $line } in “{ $path }”. Use KEY=VALUE
terminal-run-config-gone = Run configuration “{ $name }” was not found
terminal-run-confirm-action = 実行
terminal-python-confirm = このプロジェクトの Python 環境をターミナルで読み込みますか？
terminal-python-confirm-detail = 環境は { $path } にあります。読み込むと、その環境のプログラムは同じ名前のシステムコマンドより優先して実行されます。このプロジェクトを信頼できる場合にのみ読み込んでください。
terminal-python-confirm-action = 読み込む
terminal-python-confirm-decline = 読み込まない
terminal-python-placeholder = Python インタープリターを選択するか、パスを入力…
terminal-python-count = { $count ->
        [one] 1件のインタープリター
       *[other] { $count }件のインタープリター
    }
terminal-python-none = 一致するインタープリターがありません。
terminal-python-auto = 自動
terminal-python-auto-detail = プロジェクトの仮想環境、uv、Poetry。いずれもなければシステムのインタープリター
terminal-python-chosen = Python インタープリター: { $name }
terminal-run-plugin-dropped = プラグインが変更されたため、「{ $name }」は起動できませんでした。
terminal-run-create-failed = 実行構成を作成できませんでした: { $error }
terminal-run-add = 実行構成を追加
terminal-run-stopped = 停止
terminal-run-finished = 完了
terminal-run-failed = 「{ $name }」が失敗しました (終了コード: { $code })。
terminal-run-file-unsupported = この種類のファイルには対応していないため、「{ $name }」をターミナルで実行できませんでした。
terminal-run-menu-running = 実行中・{ $command }
terminal-split-group = { $count ->
        [one] { $count } 個のターミナル
       *[other] { $count } 個のターミナル
    }
terminal-git-editor-new-only = 開いているターミナルでは、以前の Git エディターが引き続き使用されます。
