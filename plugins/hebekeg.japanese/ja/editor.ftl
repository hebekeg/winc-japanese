## Editor placeholders and welcome page.

editor-preview-failed = プレビューを表示できませんでした: { $reason }
editor-show-source = ソースを表示
editor-no-comment = { $language } にはコメント構文がありません。
editor-reading = 「{ $name }」を読み込み中…
editor-reading-progress = 「{ $name }」を読み込み中… { $percent }%
editor-reading-prefix = Start of file · Read-only preview · Loading { $percent }%
editor-reading-prefix-editable = Edit the start of the file now · Save after loading · { $percent }%
editor-reading-draft-recovered = Couldn’t apply your edits to the full file. Your draft is in an untitled tab.
editor-reading-draft-limit = Wait for indexing to finish before using this action.
editor-reading-failed = 「{ $name }」を読み込めませんでした。
editor-open-in-browser = ブラウザーで表示
editor-open-anyway = テキストとして開く
editor-retry = 再試行
editor-page-starting = { $name } を開始中…
editor-page-control-play = 再生
editor-page-control-pause = 一時停止
editor-page-control-repeat = 繰り返し
editor-page-play = アニメーションを再生
editor-page-pause = アニメーションを一時停止
editor-page-previous-frame = 前のフレーム
editor-page-next-frame = 次のフレーム
editor-page-restart = 再起動
editor-page-show-log = 出力を表示
editor-page-gone = このページのプラグインは利用できなくなりました。
editor-welcome-open = ファイルまたはフォルダーを開く
editor-welcome-open-file = ファイルを開く
editor-welcome-open-folder = フォルダーを開く
editor-welcome-new-file = 新規ファイル
editor-welcome-go-to-file = ファイルへ移動
editor-welcome-find-in-files = ファイル内を検索
editor-welcome-toggle-sidebar = サイドバーを表示または非表示
editor-welcome-settings = 設定
editor-line-truncated = … 行が長すぎます。最初の { $count } 文字を表示しています。
editor-line-show-whole = 行全体を表示
editor-blame-uncommitted = 未コミット

## Find, replace, and multiple cursors.

editor-no-other-match = ほかの一致なし
editor-no-match = 一致なし
editor-too-many-matches = 一致が多すぎます。最初の { $count }件だけを選択しました。
editor-too-many-cursors = カーソルが多すぎます。{ $count } 個だけを残しました。
editor-replace-none = 置換対象なし
editor-replaced = { $count ->
        [one] { $count }件を置換しました。
       *[other] { $count }件を置換しました。
    }
editor-find-large-multiline = 大きなファイルでは複数行の正規表現検索には対応していません。
editor-replace-all-pending = 検索がまだ終わっていません。少し待ってから、もう一度すべて置換してください。
editor-replace-all-too-many = 一致が 1,000,000件を超えています。すべて置換できません。
editor-replace-all-gave-up = 正規表現が一部の行でバックトラックしすぎたため、結果が不完全です。すべて置換できません。
editor-replace-all-incomplete = Couldn’t verify all matches. Search again before replacing.
editor-replace-all-changed = The document or search settings changed. Nothing was replaced.
editor-replace-all-running = Preparing replacements. Close the Find bar to cancel.
editor-replace-all-cancelled = Replace All cancelled
editor-replace-all-confirm-size = This replacement will insert about { $size } of text in total. Continue?
editor-replace-all-confirm-required = Large replacements require confirmation. The original text and undo history use additional memory. If memory is limited, cancel and narrow the search.
editor-replace-too-long = 一致したテキストが長すぎるため置換できません。
editor-large-no-multi-cursor = ファイルが大きすぎるため、マルチカーソル検索は使用できません。

## Word wrap and folding.

editor-word-wrap-on-large = ファイルが大きすぎるため折り返しできません。
editor-word-wrap-on-pending = 折り返し: オン (大きなファイルモード)
editor-word-wrap-on-table = 列をそろえた表は折り返しできません。「CSV と TSV の列をそろえる」をオフにしてから折り返してください。
editor-word-wrap-on = 折り返し: オン
editor-word-wrap-off = 折り返し: オフ
editor-fold-large = ファイルが大きすぎるため折りたためません。
editor-bracket-guides-large = ファイルが大きすぎるため、括弧のペアガイドを表示できません。
editor-large-whole-file = ファイルが大きすぎるため、ファイル全体に対するこの操作は実行できません。

## Bookmarks, symbols, definitions, and usages.

editor-bookmark-added = ブックマークを追加しました。
editor-bookmark-removed = ブックマークを削除しました。
editor-bookmark-none = このファイルにブックマークはありません。
editor-bookmark-none-workspace = このワークスペースにブックマークはありません。
editor-bookmark-filter = Filter bookmarks by path or text
editor-bookmark-no-match = No matching bookmarks
editor-bookmark-clear-all = Clear All
editor-bookmark-clear-confirm = Clear all bookmarks?
editor-bookmark-clear-detail = { $count ->
        [one] This removes the only bookmark in the list, even if hidden by the filter.
       *[other] This removes all { $count } bookmarks in the list, including those hidden by the filter.
    }
editor-bookmark-cleared = { $count ->
        [one] { $count }件のブックマークをクリアしました。
       *[other] { $count }件のブックマークをクリアしました。
    }
editor-no-open-file = 開いているファイルがありません。
editor-symbol-function = 関数
editor-symbol-method = メソッド
editor-symbol-type = 型
editor-symbol-module = モジュール
editor-symbol-variable = 変数
editor-symbol-heading = 見出し
editor-symbol-section = セクション
editor-definition-no-name = カーソル位置に参照できる名前がありません。
editor-no-link = カーソル位置にリンクがありません。
editor-call-hierarchy = Call Hierarchy
editor-call-incoming = Callers
editor-call-outgoing = Callees
editor-call-loading = Loading…
editor-call-none = No callable symbol at the cursor
editor-call-failed = Could not load the call hierarchy
editor-call-expired = Out of date, run again
editor-call-retry = Expand to retry
editor-call-recursive = Recursive
editor-call-no-callers = No callers
editor-call-no-callees = No callees
editor-references-waiting = Finding references… · Esc Cancel
editor-references-timeout = Finding references timed out
editor-references-disconnected = Language server disconnected
editor-references-failed = Could not find references
editor-usages-not-found = 「{ $name }」のほかの使用箇所は見つかりませんでした。
editor-header-source-not-found = 一致するヘッダーまたはソースファイルが見つかりませんでした。
editor-related-file-not-found = このフォルダーに関連ファイルがありません。
editor-definition-at-caret = カーソルはすでに「{ $name }」の定義位置にあります。
editor-definition-not-found = 「{ $name }」の定義が見つかりませんでした。
editor-implementation-not-found = 「{ $name }」の実装が見つかりませんでした。
editor-supertypes-not-found = 「{ $name }」のスーパータイプが見つかりませんでした。
editor-declaration-not-found = 「{ $name }」の宣言が見つかりませんでした。
editor-type-definition-not-found = 「{ $name }」の型定義が見つかりませんでした。
editor-implementation-unavailable = 言語サーバーは実装を見つけられません。
editor-supertypes-unavailable = 言語サーバーはスーパータイプを見つけられません。
editor-declaration-unavailable = 言語サーバーは宣言を見つけられません。
editor-type-definition-unavailable = 言語サーバーは型定義を見つけられません。
editor-open-folder-first = 先にフォルダーを開いてください。
editor-places-definitions-count = { $count ->
        [one] { $count }件の定義
       *[other] { $count }件の定義
    }
editor-places-usages-count = { $count ->
        [one] { $count }件の使用箇所
       *[other] { $count }件の使用箇所
    }
editor-places-implementations-count = { $count ->
        [one] { $count }件の実装
       *[other] { $count }件の実装
    }
editor-places-supertypes-count = { $count ->
        [one] { $count }件のスーパータイプ
       *[other] { $count }件のスーパータイプ
    }
editor-places-declarations-count = { $count ->
        [one] { $count }件の宣言
       *[other] { $count }件の宣言
    }
editor-places-type-definitions-count = { $count ->
        [one] { $count }件の型定義
       *[other] { $count }件の型定義
    }
editor-places-bookmarks-count = { $count ->
        [one] { $count }件のブックマーク
       *[other] { $count }件のブックマーク
    }
editor-places-location-count = { $count ->
        [one] { $count } location
       *[other] { $count } locations
    }
editor-places-search-count = { $count ->
        [one] { $count }件の結果
       *[other] { $count }件の結果
    }
editor-places-no-match = 一致する場所がありません。
editor-places-usages-suffix = { " " }件の使用箇所
editor-places-definitions-suffix = { " " }件の定義
editor-places-implementations-suffix = { " " }件の実装
editor-places-supertypes-suffix = { " " }件のスーパータイプ
editor-places-declarations-suffix = { " " }件の宣言
editor-places-type-definitions-suffix = { " " }件の型定義
editor-places-definitions = 定義
editor-places-implementations = 実装
editor-places-supertypes = スーパータイプ
editor-places-declarations = 宣言
editor-places-type-definitions = 型定義
editor-places-usages = 使用箇所
editor-places-bookmarks = ブックマーク
editor-places-jump-history = 移動履歴
editor-jump-history-none = 移動履歴はありません。

## Diff view.

editor-diff-identical = 差分なし
editor-diff-unchanged-lines = { $count ->
        [one] { $count } 行は変更なし
       *[other] { $count } 行は変更なし
    }
editor-diff-empty-file = 空のファイル

## Encodings.

editor-encoding-gb18030 = 簡体字中国語 (GB18030)
editor-encoding-gbk = 簡体字中国語 (GBK)
editor-encoding-big5 = 繁体字中国語 (Big5)
editor-encoding-shift-jis = 日本語 (Shift JIS)
editor-encoding-euc-jp = 日本語 (EUC-JP)
editor-encoding-euc-kr = 韓国語 (EUC-KR)
editor-encoding-windows-1252 = 西欧 (Windows 1252)
editor-encoding-mac-roman = 西欧 (Mac Roman)
editor-encoding-windows-1250 = 中央ヨーロッパ (Windows 1250)
editor-encoding-windows-1251 = キリル文字 (Windows 1251)
editor-encoding-koi8-r = キリル文字 (KOI8-R)
editor-encoding-windows-1253 = ギリシャ語 (Windows 1253)
editor-encoding-windows-1254 = トルコ語 (Windows 1254)
editor-encoding-windows-1255 = ヘブライ語 (Windows 1255)
editor-encoding-windows-1256 = アラビア語 (Windows 1256)
editor-encoding-windows-1257 = バルト諸語 (Windows 1257)
editor-encoding-windows-1258 = ベトナム語 (Windows 1258)
editor-encoding-windows-874 = タイ語 (Windows 874)
editor-encoding-lossy = 非 UTF-8
editor-encoding-binary = バイナリ
editor-encoding-unicode-escapes = Unicode エスケープ (\uXXXX)
editor-encoding-unicode-escapes-short = Unicode エスケープ
editor-encoding-unencodable = 「{ $char }」は { $encoding } で保存できません。「エンコーディングを指定して保存」から UTF-8 として保存してください。

## Reading and writing files.

editor-file-no-path = ファイルにはまだパスがありません。
editor-original-changed = 開いた後に、ディスク上のファイルが別のプログラムによって変更されました。
editor-remote-save-unconfirmed = Couldn’t confirm whether “{ $name }” was saved remotely. Your local edits are intact. Auto save is paused until you check the remote file. { $error }
editor-remote-save-mirror = “{ $name }” was saved remotely, but the local copy couldn’t be refreshed. Your local edits are intact. Auto save is paused until you check the remote file. { $error }
editor-large-identity = ファイルに複数のハードリンクがあるか別のユーザーに属している場合、大きなファイルを保存するとファイルが置き換えられ、リンクが壊れたり所有者が変わったりします。
editor-large-handed-save = 大きなファイルは管理者として保存できません。
editor-remote-path-unavailable = リモートホストで $PATH を展開できませんでした。
editor-moved-while-saving = 保存中にファイルが移動されました。
editor-large-cannot-compare = ファイルが大きすぎるため比較できません。
editor-compare-no-text = このタブには比較できるテキストがありません。
editor-compare-no-other-tab = No other text tab is available to compare
editor-compare-invalid-tabs = Select two text tabs to compare
editor-compare-clipboard-empty = クリップボードにテキストがありません。
editor-compare-changed = 比較後にファイルが変更されました。比較を更新しました。
editor-compare-copy-edited = コピー後にファイルが編集されました。ファイルのタブで変更を元に戻す必要があります。
editor-compare-clipboard-too-large = クリップボードのテキストが大きすぎるため比較できません。
editor-compare-clipboard-identical = 「{ $name }」はクリップボードの内容と一致します。
editor-compare-clipboard-identical-selection = 選択範囲はクリップボードの内容と一致します。
editor-compare-clipboard-title = クリップボード ↔ { $name }
editor-compare-saved-untitled = 「{ $name }」はまだ保存されていません。
editor-compare-saved-failed = 「{ $name }」を読み込めませんでした: { $error }
editor-compare-saved-identical = 「{ $name }」は保存済みバージョンと一致します。
editor-compare-saved-title = 保存済みバージョン ↔ { $name }
editor-compare-side-clipboard = クリップボード
editor-compare-side-saved = 保存済みバージョン
editor-compare-side-line = { $name }、{ $line } 行目
editor-compare-side-lines = { $name }、{ $first }–{ $last } 行
editor-large-no-unicode-escapes = ファイルが大きすぎるため、Unicode エスケープを使用できません。
editor-remote-copy-no-cache = ローカルのキャッシュフォルダーが見つかりません。大きなリモートファイルは、開く前にそのフォルダーへコピーされます。
editor-file-read-only = ファイルは読み取り専用です。
editor-temp-file-failed = 一時ファイルを作成できませんでした。
editor-large-original-truncated = 元のファイルの読み込みに失敗したか、ファイルが切り詰められたため、内容が不完全です。
editor-paste-cannot-copy = この項目はコピーできません。
editor-paste-into-itself = 項目を自身の中へコピーできません。
editor-download-skipped-special = 通常のファイルではありません。
editor-download-skipped-link-missing = シンボリックリンクのターゲットが見つかりません。
editor-download-skipped-link-folder = フォルダーへのシンボリックリンクです。
editor-download-skipped-link-loop = シンボリックリンクが循環しています。
editor-open-binary = このファイルはバイナリのため開けません。
editor-open-too-large = ファイルが大きすぎます ({ $size } MB)。上限は { $limit } GB です。
editor-unreadable-not-found = ファイルが存在しません。
editor-new-file = 新しいファイル。保存するとディスクに書き込まれます。
editor-unreadable-permission = ファイルを読み取る権限がありません。
editor-unreadable-failed = 読み込みに失敗しました ({ $error })。
editor-unsupported-image = 画像
editor-unsupported-workbook = ワークブック
editor-unsupported-sqlite = SQLite データベース
editor-unsupported-docx = Word 文書
editor-unsupported-pptx = PowerPoint プレゼンテーション
editor-unsupported-epub = EPUB ブック
editor-unsupported-pdf = PDF ドキュメント
editor-unsupported-binary = バイナリファイルまたは未対応のテキストエンコーディング ({ $size })。プレビューを表示できません。
editor-unsupported-too-large = ファイルが大きすぎるため ({ $size } GB、上限 { $limit } GB)、プレビューを表示できません。
editor-unsupported-unreadable = { $reason }。プレビューを表示できません。
editor-size-bytes = { $count ->
        [one] { $count } バイト
       *[other] { $count } バイト
    }

## External programs.

editor-process-timeout = タイムアウトしました。
editor-latex-stalled = コンパイルは { $minutes } 分間何も出力しなかったため、停止されました。
editor-process-too-large = 出力が多すぎます。
editor-process-cancelled = キャンセルされました。
editor-process-no-stdout = 標準出力を取得できませんでした。

## Why a document is read-only or can’t be edited.

editor-readonly-pending = ファイルはまだ読み込まれていません。
editor-readonly-unsupported = このファイルはプレビューも編集もできません。
editor-readonly-previewing = プレビュー中です。編集するにはソースに切り替えてください。
editor-readonly-tab = このタブは読み取り専用です。
editor-readonly-all = すべてのファイルが読み取り専用に設定されています。
editor-readonly-locked = ファイルは読み取り専用に設定されています。
editor-readonly-binary = バイナリファイルです。読み取り専用で開きました。
editor-readonly-long-lines = ファイルに 16 MB を超える行があるため、読み取り専用で開きました。
editor-readonly-not-utf8 = ファイルは UTF-8 でエンコードされていません。読み取り専用で開きました。
editor-selection-too-large-to-edit = 選択範囲が 16 MB を超えているため編集できません。
editor-vim-unsupported = このコマンドは Vim モードではまだ対応していません。
editor-vim-too-large = 対象のテキストが多すぎるため、何も実行されませんでした。
editor-vim-register-empty = レジスター { $name } は空です。
editor-vim-register-read-only = レジスター { $name } には書き込めません。
editor-vim-not-found = パターンが見つかりません。
editor-vim-bad-pattern = パターンの { $column } 文字目に未対応の項目があります。
editor-vim-no-symbols = The language server hasn’t provided functions or types for this file yet
editor-vim-no-search = 前回の検索はありません。
editor-vim-no-mark = マーク { $name } は設定されていません。
editor-vim-bad-command = エディターのコマンドではありません。
editor-vim-bad-argument = 引数が無効です。
editor-vim-bad-range = 範囲が無効です。
editor-vim-no-substitute = 前回の置換はありません。
editor-vim-no-command = 前回のコマンドラインはありません。
editor-vim-interrupted = 停止しました: ステップ数または時間が上限を超えました。
editor-vim-unknown-option = オプション { $name } は不明です。
editor-vim-substituted = { $count ->
        [one] { $count }件を置換しました。
       *[other] { $count }件を置換しました。
    }
editor-vim-substituted-lines =
    { $count ->
        [one] { $count }件を置換しました
       *[other] { $count }件を置換しました
    } ({ $lines ->
        [one] { $lines } 行
       *[other] { $lines } 行
    })。
editor-vim-matched =
    { $count ->
        [one] { $count }件が一致
       *[other] { $count }件が一致
    } ({ $lines ->
        [one] { $lines } 行
       *[other] { $lines } 行
    })
editor-vim-more-lines = 残り { $count } 行
editor-vim-fewer-lines = { $count } 行少ない
editor-vim-no-buffer = そのようなドキュメントはありません。
editor-vim-no-file = カーソル位置のパスにファイルがありません。
editor-vim-file-exists = ファイルが存在します。上書きするには ! を追加してください。
editor-vim-file-unknown = リモートファイルが存在するか確認できません。書き込むには ! を追加してください。
editor-vim-written = { $name } に書き込みました。
editor-vim-diff-read-only = この差分のこちら側は読み取り専用です。
editor-vim-help-title = Vim モード: コマンド
editor-vim-help-modes = モード: N ノーマル、V ビジュアル、O オペレーターペンディング、I 挿入
editor-vim-help-keys = キー
editor-vim-help-mode = モード
editor-vim-help-kind = 種類
editor-vim-help-status = ステータス
editor-vim-help-motion = モーション
editor-vim-help-operator = オペレーター
editor-vim-help-object = テキストオブジェクト
editor-vim-help-command = コマンド
editor-vim-help-prefix = プレフィックス
editor-vim-help-supported = 対応
editor-vim-help-unsupported = 未対応
editor-vim-help-ex = コマンドラインコマンド (角括弧内は省略可能)
editor-vim-help-options = :set のオプション (括弧内は省略形)
editor-vim-help-lists = リストと読み取り専用ビュー (ファイルツリー、検索結果、アウトライン、コミット一覧、Git ログ、読み取り専用プレビュー)
editor-vim-help-list-move = 上下に移動
editor-vim-help-list-ends = 最初または最後の行に移動
editor-vim-help-list-page = ページを下または上に移動
editor-vim-help-list-fold = 折りたたむまたは展開 (リストのみ)
editor-vim-help-list-open = 開く (リストのみ)
editor-vim-help-list-focus = サイドバー、エディター、ターミナル間でフォーカスを移動
editor-vim-help-tree = ファイルツリー
editor-vim-key-notice = { $key } は Vim で処理されたため、{ $action } は実行されませんでした。

## Copy and paste.

editor-selection-copied = 選択範囲をコピーしました。
editor-selection-too-large-to-copy = 選択範囲が { $size } MB を超えているためコピーできません。
editor-paste-copied-item = 「{ $name }」をコピーしました。
editor-paste-copied-items = { $count ->
        [one] { $count }件のアイテムをコピーしました。
       *[other] { $count }件のアイテムをコピーしました。
    }
editor-paste-cut-copied-across-hosts = ホスト間ではアイテムを移動できないため、コピーしました。
editor-paste-cut-item = 「{ $name }」を切り取りました。
editor-paste-cut-items = { $count ->
        [one] { $count }件のアイテムを切り取りました。
       *[other] { $count }件のアイテムを切り取りました。
    }
editor-paste-copy-failed = 「{ $name }」をコピーできませんでした: { $error }
editor-paste-failed = 「{ $name }」を貼り付けできませんでした: { $error }
editor-paste-image-save-first = 先にこのファイルを保存してください。画像はそのフォルダーに保存されます。
editor-paste-image-markdown-only = 画像は Markdown ファイルまたはファイルツリーにのみ貼り付けられます。
editor-paste-image-save-failed = 画像を「{ $folder }」に保存できませんでした: { $error }
editor-paste-image-no-project-root = { "${ProjectRoot}" } を解決できませんでした。現在のファイルは開いているプロジェクトフォルダー内にありません。
editor-paste-link-skipped = 貼り付けが完了する前にドキュメントが変更されました。ファイルは保存されましたが、リンクは挿入されていません。
editor-paste-clipboard-empty = クリップボードは空です。
editor-paste-clipboard-unavailable = システムのクリップボードに書き込めませんでした。
editor-copied-image = 画像をコピーしました。
editor-copy-image-failed = 画像をコピーできませんでした: { $error }
editor-paste-copy-name = { $stem } のコピー{ $ext }
editor-paste-copy-name-numbered = { $stem } のコピー { $number }{ $ext }

editor-show-hex = 16 進数で開く
editor-browse-hex = Browse Hex (Read-Only)
hex-session-changed = The remote connection was lost or replaced. Reopen the file to continue.
hex-version-unknown = Reading paused because the remote file’s modification time is unavailable
editor-search-marketplace = プラグインを検索
editor-encoding-hex = 16 進数
hex-offset = オフセット
hex-page-open = Browse UTF-8 Pages
hex-page-label = Paged UTF-8
hex-page-previous = Previous
hex-page-next = Next
hex-page-range = Read-only UTF-8 · Bytes { $start }–{ $end } / { $size }
hex-page-loading = Loading page…
hex-page-selected = Current page selected. Copy includes only this page.
hex-page-invalid = This page contains invalid UTF-8 or null bytes. Switch to hex to view it.
hex-status-offset = オフセット { $offset }
hex-status-selected = オフセット { $offset }・{ $count } バイトを選択中
hex-copy-too-large = 選択範囲が { $limit } を超えているため、コピーされませんでした。
hex-copy-failed = 選択したバイトを読み込めませんでした: { $error }
hex-goto-title = オフセットへ移動
hex-goto-placeholder = 0x4E、78、または 0x10+8
hex-goto-total = 合計 { $size }
editor-readonly-hex = 16 進表示は読み取り専用です。
editor-definition-in-dependencies = 「{ $name }」はプロジェクトで定義されていません。依存関係を検索中…

## HTTP request files.

editor-http-sending = リクエストを送信中…
editor-http-cancel = リクエストをキャンセル
editor-http-cancelled = リクエストをキャンセルしました。
editor-http-received = { $status } を { $millis } ms で受信しました。
editor-http-failed = リクエストを送信できませんでした: { $error }
editor-http-no-request = カーソル位置にリクエストがありません。
editor-http-undefined-variable = リクエストを送信できませんでした。変数「{ $name }」が定義されていません。
editor-http-response-title = レスポンス: { $request }
editor-http-binary-body = { $size ->
        [one] (バイナリコンテンツ、{ $size } バイト)
       *[other] (バイナリコンテンツ、{ $size } バイト)
    }
editor-http-body-truncated = { $size ->
        [one] (全 { $size } バイトのうち最初の { $shown } バイトを表示)
       *[other] (全 { $size } バイトのうち最初の { $shown } バイトを表示)
    }
editor-http-curl-missing = curl が見つかりませんでした。
editor-http-too-large = レスポンスが大きすぎます。

## Pretty-printing and minifying JSON.

editor-json-not-found = JSON が見つかりません。
editor-json-confirm-size = This will produce about { $size } of JSON text. Continue?
editor-json-output-too-large = The formatted JSON exceeds the maximum text length on this platform. Select a smaller range and try again.
editor-json-confirm-detail = The formatted text and undo history may use substantial memory. If memory is limited, cancel and select a smaller range.
editor-json-confirm-changed = The document, selection, or formatting settings changed. JSON formatting was cancelled.
editor-json-invalid = JSON を{ $action ->
        [compact] 圧縮
       *[pretty] 整形
    }できませんでした。{ $line } 行 { $column } 列に構文エラーがあります。
editor-json-incomplete = JSON を{ $action ->
        [compact] 圧縮
       *[pretty] 整形
    }できませんでした。JSON が完結する前に内容が終了しています。
editor-json-too-deep = JSON を{ $action ->
        [compact] 圧縮
       *[pretty] 整形
    }できませんでした。入れ子が { $depth } 階層を超えています。
editor-readonly-preview-locked = プレビューでの編集はロックされています。
editor-lock-preview = 編集をロック
editor-unlock-preview = 編集を有効化
edit-suggestion-away = Press Tab to go to the suggested edit on line { $line }
