## Common

workspace-open-folder-first = 先にフォルダーを開いてください。
workspace-no-open-file = 開いているファイルがありません。
workspace-file-outside-folders = 現在のファイルは開いているフォルダー内にありません。
workspace-list-separator = { "、" }
workspace-quoted-name = 「{ $name }」

## File tree and sidebar

workspace-tree-expand-limit = Too many files or folders. Only some folders were expanded.
workspace-tree-folder-hidden = このフォルダーはファイルツリーに表示されていません。
workspace-tree-invalid-name = 無効な名前です。
workspace-tree-name-taken = この名前の項目は既に存在します。
workspace-tree-cannot-rename = この項目の名前は変更できません。
workspace-tree-cannot-move = この項目は移動できません。
workspace-tree-move-into-itself = 項目を自身の中へ移動できません。
workspace-tree-move-across-disks = 移動先は別のディスクまたはファイルシステムにあります。項目を移動先へコピーしてから、元の項目を削除してください。
workspace-tree-name-taken-in = 「{ $folder }」にはこの名前の項目が既にあります。
workspace-tree-target-outside = 移動先が現在のフォルダー内にありません。
workspace-tree-copy-into-itself = 項目を自身の中へコピーできません。
workspace-tree-cannot-copy = この項目はコピーできません。
workspace-tree-tool-new-file = 新規ファイル
workspace-tree-tool-new-folder = 新規フォルダー
workspace-tree-tool-refresh = 更新
workspace-reloaded-from-disk = ディスクから再読み込みしました。
workspace-tree-tool-collapse-all = すべてのフォルダーを折りたたむ
workspace-tree-tool-expand-all = Expand all folders
workspace-tree-tool-locate = 現在のファイルを表示
workspace-sidebar-files = ファイル
workspace-sidebar-search = 検索
workspace-outline-title = アウトライン
workspace-outline-show = アウトラインを表示
workspace-open-editors = 開いているエディター
workspace-show-hidden-files = Show Hidden Files
workspace-aux-move-bottom = ターミナルへ移動
workspace-aux-move-right = 右側のパネルへ移動
workspace-aux-show-bottom = ターミナルを表示
workspace-aux-hide-bottom = ターミナルを非表示
workspace-aux-show-right = 右側のパネルを表示
workspace-aux-hide-right = 右側のパネルを非表示
workspace-outline-move-sidebar = ファイルツリーの下へ戻す
workspace-outline-tool-expand-all = すべて展開
workspace-outline-tool-collapse-all = すべて折りたたむ
workspace-outline-off = アウトラインは設定で無効になっています。
workspace-outline-no-file = ファイルを開くとアウトラインが表示されます。
workspace-outline-unsupported = 現在のタブにはアウトラインがありません。
workspace-outline-too-large = ファイルが大きすぎるため、アウトラインを表示できません。
workspace-outline-reading = 目次を読み込み中…
workspace-outline-no-bookmarks = この PDF にはブックマークがありません。
workspace-outline-no-contents = このブックには目次がありません。
workspace-outline-no-symbols = このファイルにシンボルが見つかりませんでした。
workspace-sidebar-commit = コミット
workspace-sidebar-no-folder = フォルダーが開かれていません。
workspace-tree-open-hint-key = { $key } でファイルまたはフォルダーを開く
workspace-tree-open-hint = ファイルまたはフォルダーを開く
workspace-tree-open-folder-hint-key = { $key } でフォルダーを開く
workspace-tree-open-folder-hint = フォルダーを開く
workspace-tree-empty = このフォルダーは空です。
workspace-tree-empty-hint = ここをダブルクリックしてファイルを作成できます。
workspace-tree-filter-placeholder = 名前で絞り込む
workspace-tree-filter = ツリーを名前で絞り込む
workspace-tree-filter-capped = 一致が多すぎます。最初の { $count }件のフォルダーを展開しました。
workspace-tree-visual = ビジュアル選択
workspace-tree-no-match = 一致するファイルがありません。
workspace-tree-no-match-hint = 無視されたファイルは展開したフォルダー内のみ検索されます。
workspace-tree-rename-placeholder = 新しい名前
workspace-tree-create-placeholder = 名前 (「/」でサブフォルダーを作成)
workspace-tree-copy-failed = 「{ $name }」をコピーできませんでした: { $error }
workspace-tree-copying-file = 「{ $name }」をコピー中… { $done }/{ $total }
workspace-tree-copying-folder = 「{ $name }」をコピー中… { $done }件コピー済み
workspace-tree-copy-canceled = コピーをキャンセルしました。
workspace-download-done-one = 「{ $name }」をダウンロードしました。
workspace-download-done-many = { $count }件の項目をダウンロードしました。
workspace-download-failed = 「{ $name }」をダウンロードできませんでした: { $error }
workspace-download-skipped =
    { $downloaded }。ダウンロードできない{ $count ->
        [one] { $count }件の項目
       *[other] { $count }件の項目
    }をスキップしました: { $paths }
workspace-download-failed-skipped = { $failed }。エラーが発生する前にスキップした項目: { $paths }
workspace-download-skipped-item = { $name } ({ $reason })
workspace-download-skipped-more = { $paths } ほか { $rest }件
workspace-download-file = 「{ $name }」をダウンロード中… { $done }/{ $total }
workspace-download-folder = 「{ $name }」をダウンロード中… { $done }件ダウンロード済み
workspace-download-canceled = ダウンロードをキャンセルしました。
workspace-tree-move-confirm-one = 「{ $name }」を「{ $folder }」へ移動しますか？
workspace-tree-move-confirm-many =
    { $count ->
        [one] { $count }件の項目を「{ $folder }」へ移動しますか？
       *[other] { $count }件の項目を「{ $folder }」へ移動しますか？
    }
workspace-tree-move = 移動
workspace-tree-dont-ask = 今後確認しない
workspace-tree-move-failed = 「{ $name }」を移動できませんでした: { $error }
workspace-tree-drag-items =
    { $count ->
        [one] { $count }件の項目
       *[other] { $count }件の項目
    }
workspace-tree-drag-copy = { $name } をコピー

## Open folder

workspace-open-folder-where = 「{ $name }」をどこで開きますか？
workspace-open-folder-where-detail = このウィンドウで開くと、「{ $current }」とそのタブおよびターミナルが閉じられます。
workspace-open-folder-this-window = このウィンドウ
workspace-open-folder-new-window = 新しいウィンドウ
workspace-open-folder-attach = このプロジェクトに追加
workspace-move-untitled =
    { $count ->
        [one] 無題のドキュメントを「{ $name }」へ移動しますか？
       *[other] { $count }件の無題のドキュメントを「{ $name }」へ移動しますか？
    }
workspace-move-untitled-detail = 移動しない場合、「{ $name }」は新しいウィンドウで開き、無題のドキュメントはこのウィンドウに残ります。
workspace-move-untitled-move = 移動

## Start page

workspace-start-settings = 設定
workspace-start-new-file = 新規ファイル
workspace-start-open = ファイルまたはフォルダーを開く
workspace-start-open-file = ファイルを開く
workspace-start-open-folder = フォルダーを開く
workspace-start-clone = リポジトリをクローン
workspace-start-version = バージョン { $version }
workspace-start-module-remote = SSH リモート
workspace-start-theme = テーマ
workspace-start-setup-intro = ここから自分用のワークスペースを始めましょう。
workspace-start-setup-done = 完了
workspace-start-setup-next = 続行
workspace-start-setup-back = 戻る
workspace-start-keymap-title = ショートカット
workspace-start-keymap-intro = キーマップを選択するか、別のエディターからショートカットをインポートしてください。
workspace-start-keymap-import = このコンピューターのエディターからインポート
workspace-start-keymap-default = 既定
workspace-start-section-start = 開始
workspace-start-section-recent = 最近

## Global search

workspace-search-placeholder = 検索
workspace-search-replace-placeholder = 置換
workspace-search-include = 含める
workspace-search-include-example = 例: src、*.rs
workspace-search-exclude = 除外
workspace-search-include-ignored = 無視されたファイルを検索 (.gitignore などのルールで除外されたファイル)
workspace-search-open-only = 開いているファイルのみ検索
workspace-search-mask-apply = ファイルマスクを適用
workspace-search-mask-pause = ファイルマスクを一時停止
workspace-search-exclude-example = 例: *.min.js、docs
workspace-search-searching = 検索中…
workspace-search-searching-scanned =
    { $files ->
        [one] { $files }件のファイルを検索済み、検索中…
       *[other] { $files }件のファイルを検索済み、検索中…
    }
workspace-search-stopped = 一致が見つかる前に検索が停止しました。
workspace-search-scope-project = プロジェクト内
workspace-search-scope-directory = ディレクトリー
workspace-search-scope-file = 現在のファイル
workspace-search-scope-open = 開いているファイル
workspace-search-dock-bottom = ターミナルに表示
workspace-search-dock-right = 右側のパネルに表示
workspace-search-dock-tab = 検索
workspace-search-empty = 入力してファイル内を検索してください。
workspace-search-no-folder = フォルダーを開くと、その中のすべてのファイルを検索できます。
workspace-search-hint-select = 選択
workspace-search-hint-open = 開く
workspace-search-text-matches = Text search · { $summary }
workspace-search-summary =
    { $total ->
        [one] { $total }{ $more }件の結果
       *[other] { $total }{ $more }件の結果
    } ({ $files ->
        [one] { $files }件のファイル内
       *[other] { $files }件のファイル内
    })
workspace-search-summary-searching =
    { $total ->
        [one] { $total }{ $more }件の結果
       *[other] { $total }{ $more }件の結果
    } ({ $files ->
        [one] { $files }件のファイル内
       *[other] { $files }件のファイル内
    })、検索中…
workspace-search-no-results = 結果が見つかりませんでした。
workspace-search-no-results-hint = 別のキーワードを試すか、一致オプションやフィルターを調整してください。
workspace-search-no-results-hint-ignored = 別のキーワードまたは一致オプションを試してください。無視されたファイルは検索されません。「除外」の横にある設定をオンにしてください。
workspace-search-no-results-hint-open = 別のキーワードまたは一致オプションを試してください。開いているファイルのみが検索されています。「含める」の横にある設定をオフにしてください。
workspace-search-no-results-hint-no-folder = 別のキーワードまたは一致オプションを試してください。フォルダーを開いていない場合は、開いているファイルのみが検索されます。
workspace-search-remote-failed = リモートホストでの検索が完了しませんでした。
workspace-search-skipped-files = Some files were too large to search
workspace-search-remote-failed-hint = 結果が不完全です。もう一度検索してください。
workspace-search-not-utf8 = UTF-8 でエンコードされていないため、置換できません。
workspace-search-tool-refresh = もう一度検索
workspace-search-tool-stop = 検索を停止
workspace-search-tool-clear = 検索結果をクリア
workspace-search-tool-open-in-editor = 結果をエディターで開く
workspace-search-tool-copy-all = 一致する行をすべてコピー
workspace-search-editor-title = 検索: { $query }
workspace-search-tool-open-dialog = ダイアログで開く
workspace-search-tool-expand-all = すべて展開
workspace-search-tool-collapse-all = すべて折りたたむ
workspace-search-hide-filters = フィルターを非表示
workspace-search-filter-files = ファイルを絞り込む
workspace-search-row-replace-all = すべて置換
workspace-search-row-replace = 置換
workspace-search-row-dismiss = 結果から削除
workspace-search-regex-error = 正規表現が無効です: { $error }
workspace-search-include-error = 含めるパターンが無効です: { $error }
workspace-search-exclude-error = 除外パターンが無効です: { $error }
workspace-search-line-copied = 行をコピーしました。

## Global replace

workspace-replace-all-busy = 前回のすべて置換がまだ終わっていません。時間をおいて再試行してください。
workspace-replace-all-searching = 検索がまだ終わっていません。時間をおいてもう一度「すべて置換」を実行してください。
workspace-replace-all-too-many = 結果が { $max }件を超えています。検索条件を絞ってからすべて置換してください。
workspace-replace-all-remote-failed = リモートホストでの検索が完了せず、結果が不完全なため、すべて置換できません。
workspace-replace-all-skipped-files = Some files were too large to search. Narrow the search before replacing all
workspace-replace-all-nothing = 置換する結果がありません。
workspace-replace-all-confirm-delete =
    { $files ->
        [one] { $files }件のファイル
       *[other] { $files }件のファイル
    }内で { $total ->
        [one] { $total }件の一致
       *[other] { $total }件の一致
    }を削除しますか？
workspace-replace-all-confirm =
    { $files ->
        [one] { $files }件のファイル
       *[other] { $files }件のファイル
    }内で { $total ->
        [one] { $total }件の一致
       *[other] { $total }件の一致
    }を「{ $replacement }」に置換しますか？
workspace-replace-all-button = 置換
workspace-replace-all-warning = 開いていないファイルは直接変更されます。この操作は元に戻せません。
workspace-replace-all-changed = 検索結果が変更されました。もう一度すべて置換を実行してください。
workspace-replace-all-done =
    { $files ->
        [one] { $files }件のファイル
       *[other] { $files }件のファイル
    }内で { $count ->
        [one] { $count }件の一致
       *[other] { $count }件の一致
    }を置換しました。
workspace-replace-all-unsaved = うち { $opened }件は開いていてまだ保存されていません。
workspace-replace-all-stale =
    { $stale ->
        [one] { $stale }件は検索後に変更されたため置換されていません。
       *[other] { $stale }件は検索後に変更されたため置換されていません。
    }
workspace-replace-all-failed =
    { $count ->
        [one] { $count }件のファイルは置換されませんでした ({ $error })。
       *[other] { $count }件のファイルは置換されませんでした ({ $error })。
    }
workspace-replace-stale = 検索後にファイルが変更され、一致しなくなりました。もう一度検索してください。
workspace-replace-failed = 置換できませんでした: { $error }
workspace-replace-failed-file = { $name }: { $error }

## Find bar and prompt bar

workspace-find-regex-invalid = 正規表現が無効です。
workspace-find-searching = 検索中…
workspace-find-no-results = 結果なし
workspace-find-count =
    { $count ->
        [one] { $count }{ $more }件の一致
       *[other] { $count }{ $more }件の一致
    }
workspace-find-placeholder = 検索
workspace-find-replace-placeholder = 置換
workspace-find-toggle-replace = 置換を切り替え
workspace-find-history = 検索履歴 (↑↓)
workspace-find-history-empty = 検索履歴がありません。
workspace-find-history-clear = 検索履歴をクリア
workspace-find-match-case = 大文字と小文字を区別
workspace-find-whole-word = 単語単位で一致
workspace-find-use-regex = 正規表現を使用
workspace-find-previous = 前の一致
workspace-find-next = 次の一致
workspace-find-filter-lines = 一致する行のみ表示
workspace-find-close = 閉じる
workspace-find-replace = 置換
workspace-find-replace-all = すべて置換
workspace-goto-title = 行へ移動
workspace-goto-placeholder = 行:列
workspace-goto-total =
    { $count ->
        [one] { $count } 行
       *[other] { $count } 行
    }
workspace-stash-title = 変更をスタッシュ
workspace-stash-placeholder = メッセージ (任意)
workspace-stash-hint = 未追跡ファイルを含む・{ common-key-enter } スタッシュ
workspace-picker-remote-hosts-placeholder = ホストを選択するか、user@host または host:folder を入力
workspace-picker-remote-containers-placeholder = 名前またはイメージでコンテナーを絞り込む…
workspace-picker-remote-terminal-placeholder = ホストを選択するか、user@host を入力
workspace-picker-remote-folders-placeholder = フォルダーを絞り込む (「/」で移動、パス指定も可能)
workspace-picker-remote-connected = 接続済み
workspace-picker-remote-connect = { $host } に接続
workspace-picker-remote-open-here = このフォルダーを開く
workspace-picker-remote-hint-open = { common-key-enter } 開く
workspace-picker-remote-add-here = このフォルダーを追加
workspace-picker-remote-hint-add = { common-key-enter } 追加
workspace-picker-remote-hint-enter =
    { $platform ->
        [macos] ⇥ フォルダーへ移動・⌘↩ 開く
       *[other] Tab フォルダーへ移動・Ctrl+Enter 開く
    }
workspace-picker-remote-hint-enter-add =
    { $platform ->
        [macos] ⇥ フォルダーへ移動・⌘↩ 追加
       *[other] Tab フォルダーへ移動・Ctrl+Enter 追加
    }
workspace-picker-remote-select-here = このフォルダーを選択
workspace-picker-remote-hint-select = { common-key-enter } 選択
workspace-picker-remote-hint-enter-select =
    { $platform ->
        [macos] ⇥ フォルダーへ移動・⌘↩ 選択
       *[other] Tab フォルダーへ移動・Ctrl+Enter 選択
    }
workspace-picker-remote-hint-edit =
    { $platform ->
        [macos] ↩ 接続・⇥ 編集
       *[other] Enter 接続・Tab 編集
    }
workspace-picker-remote-config = SSH 設定ファイルを編集…
workspace-picker-remote-local = ローカルフォルダーを開く…
workspace-remote-config-failed = SSH 設定ファイルを作成できませんでした: { $error }
workspace-picker-remote-loading = 読み込み中…
workspace-picker-remote-failed = 読み込めませんでした: { $error }
workspace-picker-remote-no-folders = 一致するフォルダーがありません。
workspace-picker-remote-no-hosts = ホストがまだありません。接続するには user@host を入力するか、~/.ssh/config にホストを追加してください。
workspace-picker-remote-invalid-host = 一致するホストがなく、入力されたテキストも有効なホスト名ではありません。
workspace-remote-dialog-title = SSH ホストに接続
workspace-remote-dialog-hint = Format: user@host (defaults to your SSH config or local username)
workspace-remote-dialog-host = ホスト
workspace-remote-dialog-host-placeholder = user@host
workspace-remote-dialog-port = ポート
workspace-remote-dialog-key = キーファイル
workspace-remote-dialog-key-placeholder = 省略可能 (指定しない場合は SSH 設定ファイル、エージェント、またはパスワードを使用)
workspace-remote-dialog-key-choose = キーファイルを選択
workspace-remote-dialog-missing-key = キーファイルが見つかりません。
workspace-remote-dialog-connect = 接続
workspace-remote-dialog-connecting = 接続中…
workspace-remote-dialog-checking = Checking Server…
workspace-remote-dialog-preparing = サーバーを準備中…
workspace-remote-dialog-downloading = サーバーをダウンロード中 ({ $percent }%)…
workspace-remote-dialog-installing = サーバーをインストール中…
workspace-remote-dialog-starting = サーバーを起動中…
workspace-remote-dialog-invalid-host = 無効なホスト名です。
workspace-remote-dialog-invalid-port = 無効なポートです。
workspace-remote-connection-failed = SSH 接続に失敗しました。
workspace-remote-key-permissions = 権限が緩いため、SSH はこのキーを無視しました。
workspace-remote-publickey-failed = 公開鍵が拒否されました。ユーザー名とキーを確認してください。
workspace-remote-host-characters = The SSH client rejected this host name. Add an ASCII alias on the same Host line in your SSH config and connect using that alias.
workspace-remote-auth-failed = SSH 認証に失敗しました。
workspace-remote-host-key-changed = ホストキーが変更されました。先にホストを確認してください。
workspace-remote-host-key-failed = ホストキーの検証に失敗しました。
workspace-picker-remote-new = 新規ホスト…
workspace-picker-remote-containers = Docker コンテナー…
workspace-picker-remote-containers-on = { $host } のコンテナー…
workspace-picker-remote-no-docker = docker コマンドが見つかりませんでした。
workspace-picker-remote-no-containers = 実行中のコンテナーがありません。
workspace-picker-remote-no-matching-containers = 一致するコンテナーがありません。
workspace-remote-menu = SSH ホストに接続…
workspace-remote-submenu = SSH ホストに接続
workspace-remote-other = 別のホスト…
workspace-remote-disconnect = SSH ホストから切断
workspace-start-remote = SSH ホストに接続
workspace-remote-status-connected = SSH: { $host }
workspace-remote-status-lost = SSH: { $host } (切断)
workspace-remote-status-stalled = SSH: { $host } (応答なし)
workspace-remote-container-connected = Docker: { $host }
workspace-remote-container-lost = Docker: { $host } (切断)
workspace-remote-container-stalled = Docker: { $host } (応答なし)
workspace-remote-wsl-connected = WSL: { $distro }
workspace-remote-wsl-lost = WSL: { $distro } (切断)
workspace-remote-wsl-stalled = WSL: { $distro } (応答なし)
workspace-port-forward = ポートを転送…
workspace-port-open = ブラウザーで開く
workspace-port-copy = ローカルアドレスをコピー
workspace-port-stop = 転送を停止
workspace-port-retry = もう一度転送
workspace-port-forget = 記憶しない
workspace-port-entry-manual = { $remote } → { $local } (手動)
workspace-port-entry-link = { $remote } → { $local } (ターミナルリンク)
workspace-port-entry-failed = { $remote } (未転送)
workspace-port-dialog-title = ポートを転送
workspace-port-dialog-host = ホスト
workspace-port-dialog-remote = リモートポート
workspace-port-dialog-remote-placeholder = 5432 または db.internal:5432
workspace-port-dialog-local = ローカルポート
workspace-port-dialog-local-placeholder = 任意 (省略時は空いているリモートポートを使用)
workspace-port-dialog-forward = 転送
workspace-port-dialog-invalid-remote = 無効なポートまたはホストです。
workspace-port-dialog-invalid-local = 無効なポートです。
workspace-port-local-busy = ローカルポート { $local } は使用中です。
workspace-port-forwarded = { $host } のポート { $remote } をローカルポート { $local } に転送しました。
workspace-port-stopped = { $remote } の転送を停止しました。
workspace-port-forgotten = { $host } の { $remote } を記憶から削除しました。
workspace-remote-connecting = { $host } に接続中…
workspace-remote-checking = Checking the server on { $host }…
workspace-remote-preparing = { $host } のサーバーを準備中…
workspace-remote-downloading = { $host } のサーバーをダウンロード中 ({ $percent }%)…
workspace-remote-installing = { $host } にサーバープログラムをインストール中…
workspace-remote-starting = { $host } でサーバープログラムを起動中…
workspace-remote-canceled = 接続をキャンセルしました。
workspace-remote-failed = { $host } に接続できませんでした: { $error }
workspace-remote-not-project = 「{ $name }」はフォルダーまたはプロジェクトファイルではありません。
workspace-remote-no-server = インストールにリモートサーバープログラムが含まれていません。Winc を再インストールしてください。
workspace-remote-server-offline =
    リモートサーバーをダウンロードできませんでした: { $reason }
    URL: { $url }
    手動でインストール: 上のファイルをダウンロードして「インポート…」をクリックして選択するか、ファイル名を { $name } に変更して { $dir } に配置してください。
workspace-remote-download-notice = リモートサーバーをダウンロードできませんでした: { $reason }
workspace-remote-error-proxy = プロキシに接続できません。
workspace-remote-error-proxy-auth = プロキシの認証に失敗しました。
workspace-remote-error-timeout = ダウンロードがタイムアウトしました。
workspace-remote-error-network = ダウンロードサーバーに接続できません。
workspace-remote-error-certificate = TLS 証明書の検証に失敗しました。
workspace-remote-error-not-found = サーバーパッケージが見つかりません (HTTP 404)。
workspace-remote-error-rate-limited = ダウンロードのリクエストが多すぎます (HTTP 403/429)。
workspace-remote-error-checksum = SHA-256 の検証に失敗しました。
workspace-remote-import-action = インポート…
workspace-remote-import-choose = リモートサーバーのバイナリを選択
workspace-remote-import-ok = { $system } のリモートサーバーをインポートしました。再接続中…
workspace-remote-import-mismatch = ファイルが { $system } のリモートサーバーと一致しません (バージョンとアーキテクチャを確認してください)。
workspace-remote-import-read-failed = ファイルを読み込めませんでした: { $error }
workspace-remote-import-write-failed = キャッシュに保存できませんでした: { $error }
workspace-remote-unsupported-system = ホストのシステム ({ $system }) に対応していません。
workspace-remote-install-timed-out = サーバープログラムのインストールがタイムアウトしました。
workspace-remote-download-failed = サーバーをダウンロードできませんでした: { $error }
workspace-remote-disabled = SSH リモートモジュールが無効になっているため、開けませんでした。
workspace-remote-lost = { $host } との接続が切断されました。
workspace-remote-error-lost = リモートホストとの接続が切断されました。
workspace-remote-error-not-connected = リモートホストに接続されていません。
workspace-remote-reconnecting = { $host } との接続が切断されました。再接続中…
workspace-notice-reconnect = 再接続
workspace-notice-cancel = キャンセル
workspace-notice-release-notes = リリースノートを表示
workspace-release-notes-title = リリースノート
workspace-release-notes-missing = { $version } のリリースノートはまだありません。以前のリリースを以下に表示します。
workspace-release-notes-updated = Winc を { $version } に更新しました。
workspace-rename-branch-title = ブランチ名を変更
workspace-rename-branch-placeholder = ブランチ名
workspace-rename-branch-hint = { common-key-enter } 名前を変更

## Quick open

workspace-picker-languages =
    { $count ->
        [one] { $count }件の言語モード
       *[other] { $count }件の言語モード
    }
workspace-picker-wsl =
    { $count ->
        [one] { $count }件のディストリビューション
       *[other] { $count }件のディストリビューション
    }
workspace-picker-notices =
    { $count ->
        [one] { $count }件のお知らせ
       *[other] { $count }件のお知らせ
    }
workspace-picker-commands =
    { $count ->
        [one] { $count }件のコマンド
       *[other] { $count }件のコマンド
    }
workspace-picker-symbols =
    { $count ->
        [one] { $count }件のシンボル
       *[other] { $count }件のシンボル
    }
workspace-picker-files-matched =
    { $total ->
        [one] { $matched }/{ $total } ファイル
       *[other] { $matched }/{ $total } ファイル
    }
workspace-picker-files =
    { $count ->
        [one] { $count }件のファイル
       *[other] { $count }件のファイル
    }
workspace-picker-files-incomplete = { $files } (インデックスが不完全)
workspace-picker-placeholder = 名前でファイルを検索…
workspace-picker-recent-files =
    { $count ->
        [one] 最近のファイル { $count }件
       *[other] 最近のファイル { $count }件
    }
workspace-picker-recent-files-placeholder = 最近のファイルを絞り込む…
workspace-picker-no-folder = ファイルを開くにはフルパスを入力するか、コマンドを実行するには「>」を入力してください。
workspace-picker-watch-disabled = このホストではディレクトリーの監視が無効です。フルパスを入力するか、コマンドを実行するには「>」を入力してください。
workspace-picker-indexing = ファイルをインデックス中…
workspace-restoring-tabs = タブを復元中…
workspace-picker-goto-line-column = { $line } 行 { $column } 列へ移動
workspace-picker-goto-line = { $line } 行へ移動
workspace-picker-goto-last-line = 末尾から { $line } 行へ移動
workspace-picker-goto-range = { $start } から { $end } まで選択
workspace-picker-goto-hint = 行番号を入力してください。列や範囲も指定できます。
workspace-picker-place-line = { $line } 行
workspace-picker-place-line-column = { $line } 行 { $column } 列
workspace-picker-folder-empty = このフォルダーにはファイルがありません。
workspace-picker-unlisted = リモートホストでファイル一覧を取得できませんでした。再試行するにはこのパネルを開き直してください。
workspace-picker-no-matching-files = 一致するファイルがありません。無視されたファイルは、このウィンドウで開いた後にのみ一覧に表示されます。
workspace-picker-no-recent-files = 最近開いたファイルはありません。
workspace-picker-no-matching-recent-files = 最近開いたファイルに一致するものがありません。
workspace-picker-recently-opened = 最近開いたファイル
workspace-picker-no-matching-commands = 一致するコマンドがありません。
workspace-picker-no-matching-languages = 一致する言語モードがありません。
workspace-picker-no-matching-wsl = 一致する WSL ディストリビューションがありません。
workspace-picker-no-notices = お知らせはまだありません。
workspace-picker-no-matching-notices = 一致するお知らせがありません。
workspace-picker-recently-used = 最近使用した項目
workspace-picker-symbols-too-large = ファイルが大きすぎるため、シンボルを一覧表示できません。
workspace-picker-no-symbols = このファイルにシンボルが見つかりませんでした。
workspace-picker-no-matching-symbols = 一致するシンボルがありません。
workspace-picker-no-workspace-symbols = ワークスペースシンボルを提供する言語サーバーが実行されていません。
workspace-picker-folders-placeholder = 名前またはパスで検索…
workspace-picker-languages-placeholder = 言語モードを選択…
workspace-picker-format-languages-placeholder = Select a language to format selection…
workspace-project-icon-title = プロジェクトのアイコンを変更
workspace-project-icon-choose-file = 画像を選択…
workspace-picker-wsl-placeholder = WSL ディストリビューションを選択…
workspace-picker-notices-placeholder = お知らせを絞り込む…
workspace-picker-folders-new-window =
    { $platform ->
        [macos] ⌥↩
       *[other] Alt+Enter
    } 新しいウィンドウで開く
workspace-picker-no-recent-folders = 最近開いたフォルダーまたはファイルはありません。
workspace-picker-no-matching-folders = 一致するフォルダーまたはファイルがありません。
workspace-conflict-modified = 「{ $name }」は別のアプリによって変更されました。

## Tooltips

workspace-tip-continue-rebase = リベースを続行
workspace-tip-finish-operation = { $operation } を完了
workspace-tip-amend = 最後のコミットを修正
workspace-tip-commit-to = { $branch } にコミット
workspace-tip-commit-push-to = { $branch } にコミットしてプッシュ
workspace-tip-commit = コミット
workspace-tip-open-file = ファイルを開く
workspace-tip-revert-change = 変更をリバート
workspace-tip-commit-menu = その他のコミットオプション
workspace-tip-git-log = Git ログ
workspace-tip-git-refresh = 更新
workspace-tip-more-actions = その他の操作
workspace-tip-more-buttons = その他のボタン
workspace-tip-file-details = { $size }・更新日時 { $time }
workspace-tip-changed-files = { $count ->
    [one] One changed file
   *[other] { $count } changed files
}
workspace-tip-missed-notices = 見逃したお知らせ
workspace-tip-notices = 最近のお知らせ
workspace-tip-show-as-tree = ツリーとして表示
workspace-tip-show-as-list = リストとして表示
workspace-tip-previous-conflict = 前の競合
workspace-tip-next-conflict = 次の競合
workspace-tip-worktree-of = 「{ $name }」のワークツリー・{ $path }
workspace-tip-previous-change = 前の変更
workspace-tip-next-change = 次の変更
workspace-tip-previous-file = 前のファイル
workspace-tip-next-file = 次のファイル
workspace-tip-diff-inline = インライン表示に切り替え
workspace-tip-diff-side-by-side = 並べて表示に切り替え
workspace-tip-open-diff = 差分表示で開く
workspace-tip-close-esc = 閉じる (Esc)
workspace-tip-revert-to-left = 変更をリバート (左側を復元)
workspace-tip-include-change = この変更をコミットに含める
workspace-tip-include-line = この行をコミットに含める
workspace-tip-expand-unchanged = 変更のない領域をすべて展開
workspace-tip-collapse-unchanged = 変更のない領域を折りたたむ
workspace-tip-close-tab = 閉じる
workspace-tip-unpin-tab = 固定を解除
workspace-tip-all-tabs = すべてのタブを表示
workspace-tip-commit-changes =
    { $count ->
        [one] コミット・1件の変更
       *[other] コミット・{ $count }件の変更
    }
workspace-tip-log-go-to = { $commit } { $subject } へ移動
workspace-tip-log-target-not-loaded = 対象のコミットはまだ読み込まれていません。

## Status bar

workspace-status-spaces = スペース: { $size }
workspace-status-update = 更新
workspace-status-update-restart = 再起動
workspace-status-update-retry = 再試行
workspace-status-update-pacman = Winc を更新するには sudo pacman -Syu を実行してください。
workspace-status-update-scoop = Winc を更新するには scoop update winc を実行してください。
workspace-status-not-shown = 非表示: { $features }
workspace-status-position-selected = { $position } ({ $count } 文字を選択)
workspace-status-position-lines = { $position } ({ $lines } 行、{ $count } 文字を選択)
workspace-status-words =
    { $count ->
        [one] { $count }語
       *[other] { $count }語
    }
workspace-status-words-selected =
    { $selected }/{ $count ->
        [one] { $count }語
       *[other] { $count }語
    }
workspace-status-selections =
    { $count ->
        [one] { $count }件の選択
       *[other] { $count }件の選択
    }
workspace-status-selections-chars =
    { $count ->
        [one] { $count }件の選択 ({ $chars } 文字を選択)
       *[other] { $count }件の選択 ({ $chars } 文字を選択)
    }
workspace-status-readonly = 読み取り専用
workspace-status-large-file = 大きなファイル
workspace-status-branch-running = { $task }…
workspace-status-branch-operation = { $operation } を実行中
workspace-status-formatting = フォーマット中…
workspace-status-fixing = 修正中…
workspace-status-organizing-imports = インポートを整理中…
workspace-status-vim-insert = 挿入
workspace-status-vim-visual = ビジュアル
workspace-status-vim-visual-line = ビジュアル行
workspace-status-vim-visual-block = ビジュアルブロック
workspace-status-vim-select = SELECT
workspace-status-vim-filter-select = select:
workspace-status-vim-filter-split = split:
workspace-status-vim-filter-keep = keep:
workspace-status-vim-filter-remove = remove:
workspace-status-vim-replace = 置換
workspace-status-vim-recording = 記録中 @{ $name }
workspace-status-vim-confirm = { $text } に置換しますか？ (y/n/a/q/l)
workspace-picker-vim-registers = レジスター: { common-key-enter } で貼り付け
workspace-picker-vim-marks = マーク: { common-key-enter } で移動
workspace-picker-vim-buffers = ドキュメント: { common-key-enter } で切り替え
workspace-picker-vim-empty = 一致する項目がありません。
workspace-reopen-discard = 変更を破棄して開き直す
workspace-reopen-confirm = 変更を破棄して、別のエンコーディングで開き直しますか？
workspace-reopen-confirm-detail = 未保存の変更はすべて失われます。
workspace-reopen-dirty = 未保存の変更があります。開き直す前に保存するか、変更を元に戻す必要があります。
workspace-reopen-failed = 開き直せませんでした: { $error }
workspace-reopen-lossy = 一部の内容を { $encoding } としてデコードできませんでした。読み取り専用で開きました。
workspace-indent-detected = 内容からインデントを判別しました: { $indent }

## Breadcrumbs

workspace-breadcrumb-read-failed = 読み込めませんでした: { $error }
workspace-breadcrumb-empty = 空のフォルダー
workspace-breadcrumb-more =
    { $count ->
        [one] ほかに { $count }件の項目が非表示
       *[other] ほかに { $count }件の項目が非表示
    }
workspace-key-path-copied = { $path } をコピーしました。
workspace-key-path-none = カーソルが JSON、YAML、TOML のキー内にありません。

## Compare files

workspace-compare-read-failed = 「{ $name }」を読み込めませんでした: { $error }
workspace-compare-too-large = 「{ $name }」は大きすぎるため比較できません。
workspace-compare-binary = 「{ $name }」はバイナリファイルのため比較できません。
workspace-compare-identical = 「{ $left }」と「{ $right }」は一致します。

## Opening and saving files

workspace-open-default-app-failed = 既定のアプリで開けませんでした: { $error }
workspace-reveal-failed = { $action } に失敗しました: { $error }
workspace-add-folder-none = 先にフォルダーを開いてください。
workspace-add-folder-overlaps = そのフォルダーは既にプロジェクトに含まれているか、プロジェクト内のフォルダーを含んでいます。
workspace-folder-open-elsewhere = 「{ $name }」は別のウィンドウで既に開かれています。
workspace-exclude-invalid = 一部の除外ファイルパターンが無効です: { $patterns }
workspace-add-folder-failed = 「{ $name }」を追加できませんでした: { $error }
workspace-add-folder-skipped = 次のフォルダーは利用できなくなったため、復元されませんでした: { $names }
workspace-project-saved = プロジェクト「{ $name }」を保存しました。
workspace-project-files = プロジェクトファイル
workspace-project-icon-images = 画像ファイル
workspace-project-icon-change-failed = プロジェクトのアイコンを変更できませんでした: { $error }
workspace-project-unsaved = 未保存
workspace-recent-project-tag = プロジェクト
workspace-recent-project = { $name } (プロジェクト)
workspace-project-file-opened = 「{ $name }」はプロジェクトファイルです。
workspace-notice-open-project = プロジェクトを開く
workspace-notice-trust-repository = リポジトリを信頼…
workspace-title-unsaved = { $name } (未保存)
workspace-project-read-failed = プロジェクト「{ $name }」を開けませんでした: { $error }
workspace-project-invalid = 「{ $name }」は有効なプロジェクトファイルではありません。
workspace-project-write-failed = プロジェクトファイル「{ $name }」を更新できませんでした: { $error }
workspace-group-rename-title = プロジェクトの名前を変更
workspace-group-rename-label = 名前
workspace-group-rename-placeholder = 空欄の場合は元の名前を使用
workspace-group-rename-button = 名前を変更
workspace-group-count = { $name } +{ $count }
workspace-drop-folder-ask = 「{ $name }」をフォルダーとして追加しますか、それとも開きますか？
workspace-drop-folder-ask-copy = 「{ $name }」をフォルダーとして追加しますか、それとも「{ $folder }」にコピーしますか？
workspace-drop-folder-ask-detail = 追加したフォルダーは現在のフォルダーと並んでプロジェクトに加わります。開くと現在のプロジェクトが置き換えられます。
workspace-drop-folder-add = 追加
workspace-drop-folder-open = 開く
workspace-drop-folder-copy = コピー
workspace-drop-folder-copy-detail = 追加したフォルダーは現在のフォルダーと並んでプロジェクトに加わります。ディスク上の内容は変更されません。
workspace-remote-local-only = リモートホストのファイルはこのコンピューターのプログラムでは開けません。
workspace-remote-reveal-unmapped = ここでリモートファイルを表示するには、マウント先のローカルフォルダーを設定ファイルの remote.localFolders に追加してください。
workspace-remote-terminal = リモートホストのフォルダーは組み込みターミナルでのみ開けます。先に設定で「ターミナル」を有効にしてください。
workspace-terminal-app-fallback = ターミナル
workspace-open-app-failed = 「{ $app }」を開けませんでした: { $error }
workspace-deleted-on-disk-key = 「{ $name }」はディスクから削除され、自動保存されませんでした。再作成するには { $key } を押してください。
workspace-watch-limit = 「{ $name }」は監視対象のフォルダーが多すぎるためリアルタイムで更新されません。ウィンドウに戻ると更新されます。fs.inotify.max_user_watches を増やしてください。
workspace-deleted-on-disk = 「{ $name }」はディスクから削除され、自動保存されませんでした。保存すると再作成されます。
workspace-save-as-dirty-elsewhere = 「{ $name }」として保存できませんでした: そのファイルには別のタブで未保存の変更があります。
workspace-save-conflict = 「{ $name }」を保存できませんでした: ファイルは別のアプリによって変更されました。先に残すバージョンを選択してください。
workspace-save-failed = 「{ $name }」を保存できませんでした: { $error }
workspace-save-config-utf8 = ユーザー設定は UTF-8 である必要があります。「エンコーディングを指定して保存」で UTF-8 を選択してください。
workspace-save-config-private = ユーザー設定はユーザーのみアクセスできる形で保存する必要があります。保存先ディレクトリーの書き込み権限を確認してください。
workspace-save-admin = 管理者として再試行…
workspace-save-admin-cancelled = 管理者としての保存はキャンセルされました。
workspace-save-admin-failed = 管理者としての書き込みに失敗しました。
workspace-save-admin-unavailable = 管理者権限を要求できません: 認証エージェント (pkexec) が利用できません。
workspace-save-admin-prompt = Winc は「{ $name }」を管理者として保存しようとしています。
workspace-saved = { $name } を保存しました。
workspace-move-already-open = ほかのウィンドウで { $names } が既に開かれています。これらのタブはこのウィンドウに残りました。
workspace-move-save-large-first = Recovery backups cannot move with tabs. Save { $names } before moving or copy to a new window.
workspace-move-saving-one = 「{ $name }」はまだ保存中のため、移動されませんでした。
workspace-move-saving-many =
    { $count ->
        [one] { $count }件のファイルはまだ保存中のため移動されませんでした。
       *[other] { $count }件のファイルはまだ保存中のため移動されませんでした。
    }
workspace-drop-to-open = ファイルまたはフォルダーをウィンドウにドラッグして開いてください。
workspace-picker-unavailable = 利用できるファイル選択ダイアログがありません。xdg-desktop-portal-gtk など、お使いのデスクトップ環境向けのバックエンドを含む xdg-desktop-portal をインストールするか、ファイルをウィンドウにドラッグして開いてください。
workspace-picker-failed = ファイル選択ダイアログを開けませんでした: { $error }
workspace-open-folder-failed = フォルダー「{ $name }」を開けませんでした: { $error }
workspace-open-folder-unreadable = 「{ $name }」の内容を読み込めませんでした。
workspace-recent-missing = 「{ $path }」が見つからなかったため、最近の項目から削除しました。
workspace-folder-missing = 「{ $path }」が見つかりませんでした。
workspace-jump-list-recent = 最近のフォルダー
workspace-jump-list-recent-files = 最近のファイル
workspace-reloaded = { $names } を再読み込みしました。
workspace-disk-conflicts = { $names } はディスク上で変更され、未保存の変更と競合しています。各タブに切り替えて、残すバージョンを選択してください。

## Closing

workspace-close-save-one = 「{ $name }」に対する変更を保存しますか？
workspace-close-save-detail = 保存しないと変更は失われます。
workspace-close-save = 保存
workspace-close-more-files =
    { $count ->
        [one] …ほか { $count }件のファイル
       *[other] …ほか { $count }件のファイル
    }
workspace-close-save-many =
    { $count ->
        [one] 次の { $count }件のファイルへの変更を保存しますか？
       *[other] 次の { $count }件のファイルへの変更を保存しますか？
    }
workspace-close-save-all = すべて保存
workspace-close-dont-save = 保存しない
workspace-close-keep-untitled = 無題のドキュメントを保持
workspace-close-keep-detail = 「無題のドキュメントを保持」を選ぶと、無題のドキュメントはフォルダーの外で開かれたままになります。
workspace-reopen-tab-none = 開き直せる閉じたタブがありません。

## Notices and window

workspace-notice-show-output = 出力を表示
workspace-notice-install = インストール方法
workspace-notice-open-settings = 設定を開く
workspace-notices-copied = お知らせのテキストをコピーしました。
workspace-notices-just-now = たった今
workspace-notices-minutes-ago =
    { $count ->
        [one] { $count } 分前
       *[other] { $count } 分前
    }
workspace-notices-hours-ago =
    { $count ->
        [one] { $count }時間前
       *[other] { $count }時間前
    }
workspace-format-output-title = フォーマッターの出力
workspace-font-missing-key = 設定されたフォント { $fonts } を使用できませんでした。代わりに既定のフォントを使用します (設定を開くには { $key } を押してください)。
workspace-font-missing = 設定されたフォント { $fonts } を使用できませんでした。代わりに既定のフォントを使用します。
workspace-font-missing-item = { $key }「{ $name }」
workspace-font-unusable = このフォントは使用できません。別のフォントを選択してください。
workspace-stdin-title = 標準入力
workspace-stdin-read-failed = 標準入力を読み込めませんでした: { $error }
workspace-stdin-truncated = 標準入力の最初の { $size } MB のみ読み込みました。
workspace-backup-locked = このフォルダーは別の Winc ウィンドウで開かれています。このウィンドウの未保存の変更は自動的にバックアップされません。
workspace-backup-failed = 未保存の変更をバックアップできませんでした: { $error }
workspace-backup-recovery-failed = Winc couldn’t safely restore the edits. The backup was kept at { $path }
workspace-backup-incremental-unavailable = Winc can’t back up the latest edits to “{ $name }”. Save the file to protect your changes.

workspace-recent-clear = クリア
workspace-recent-clear-title = 最近の項目をクリアしますか？
workspace-recent-clear-detail = 削除されるのは、最近使用したコマンドを含む最近の項目のみです。ディスク上のファイルとフォルダーはそのまま残ります。
workspace-recent-more = さらに表示…
workspace-recent-remote = { $name } ({ $host })

workspace-picker-snippets =
    { $count ->
        [one] { $count }件のスニペット
       *[other] { $count }件のスニペット
    }
workspace-picker-snippets-placeholder = スニペットを検索
workspace-picker-no-matching-snippets = 一致するスニペットがありません。
