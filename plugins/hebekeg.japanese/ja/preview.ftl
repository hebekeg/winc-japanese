## Previews: image, SVG and Markdown previews.

## Preview mode

preview-mode-unsupported = SVG、Markdown、LaTeX、Mermaid、CSV、TSV ファイルのみプレビューできます。
preview-mode-source = ソース
preview-mode-split = 分割
preview-mode-preview = プレビュー

## Reasons an image can’t be opened or decoded

preview-image-format-unsupported = 未対応の画像形式です。
preview-image-not-regular-file = 通常のファイルではありません。
preview-image-too-large = 画像が大きすぎます。
preview-image-decode-failed = 画像をデコードできません ({ $error })。
preview-image-format-unknown = 認識できない画像形式です。
preview-image-empty = 画像が空です。
preview-image-dimensions-too-large = { $width } × { $height } のサイズは大きすぎます。
preview-image-size-mismatch = デコード後のサイズが宣言されたサイズと一致しません。
preview-image-palette-unexpanded = パレットが展開されていません。
preview-image-truncated = ファイルが不完全です。
preview-image-size-unreadable = 画像のサイズを読み取れません。
preview-image-no-frames = 画像にフレームがありません。
preview-image-bitmap-header-unknown = 認識できないビットマップヘッダーです。
preview-image-width-invalid = 幅が無効です。
preview-image-bmp-compressed = 圧縮された BMP には対応していません。
preview-image-palette-incomplete = パレットが不完全です。
preview-image-bmp-depth-unsupported = { $bits } ビットの BMP には対応していません。
preview-image-icon-empty = アイコンに画像が含まれていません。

## Reasons an SVG can’t be opened

preview-svg-nesting-too-deep = 要素の入れ子が { $max } 階層を超えています。
preview-svg-entities-too-large = エンティティの展開結果が大きすぎます。
preview-svg-xml-error = XML の形式が正しくありません ({ $error })。
preview-svg-not-svg = SVG ファイルではありません。

## SVG content that couldn’t be drawn (listed in the status bar)

preview-svg-missing-selectors = 一部の CSS セレクター
preview-svg-missing-too-many-effects = クリップ、マスク、パターン、フィルターが多すぎる
preview-svg-missing-animation = アニメーション
preview-svg-missing-foreign-object = 埋め込み Web コンテンツ
preview-svg-missing-markers = マーカー
preview-svg-missing-remote-images = リモート画像
preview-svg-missing-image-not-found = 見つからない画像
preview-svg-missing-nested-svg = 埋め込み SVG 画像
preview-svg-missing-image-undecodable = デコードできない画像
preview-svg-missing-images-too-large = 埋め込み画像が多すぎる
preview-svg-missing-filter-effects = 一部のフィルターエフェクト
preview-svg-missing-clip-text = クリップパス内のテキスト
preview-svg-missing-text = テキスト
preview-svg-missing-text-path = パス上のテキスト

## Markdown preview

preview-markdown-image-alt = 画像
preview-markdown-diagram-expand = すべて表示
preview-markdown-diagram-collapse = 表示を減らす
preview-markdown-copied = コピーしました。
preview-markdown-code-wrap-on = 折り返しを有効にする
preview-markdown-code-wrap-off = 折り返しを無効にする
preview-markdown-link-hint = { $key } を押しながらクリックして開く
preview-markdown-heading-not-found = この見出しはドキュメントにありません。
preview-markdown-toc-pin = 見出し一覧を固定
preview-markdown-toc-unpin = 見出し一覧の固定を解除
preview-markdown-link-file-not-found = リンク先のファイルが見つかりませんでした。
preview-markdown-link-open-failed = リンクを開けませんでした: { $error }
preview-markdown-cache-folder-invalid = キャッシュフォルダーが無効です。
preview-markdown-download-failed = ダウンロードに失敗しました。
preview-markdown-drop-restructures = ドキュメントの構造が変わるため、ここには移動できません。
preview-markdown-insert-above = 上にブロックを挿入
preview-markdown-insert-below = 下にブロックを挿入

## Markdown table toolbar

preview-table-insert-row = 行を挿入
preview-table-insert-column = 列を挿入
preview-table-delete-row = 行を削除
preview-table-delete-column = 列を削除
preview-table-delete = 表を削除

## Table preview
preview-table-invalid = 有効な xlsx ファイルではありません。
preview-sqlite-invalid = 有効な SQLite 3 データベースではありません。
preview-sqlite-no-tables = データベースに表示できるテーブルがありません。
preview-sqlite-wal-too-large = The WAL exceeds { $limit } MiB, so the latest committed data can’t be verified
preview-sqlite-wal-unreadable = Couldn’t read the WAL ({ $error })
preview-sqlite-wal-invalid = The WAL header is invalid or incomplete. The latest committed data can’t be verified
preview-sqlite-changed = The database or WAL changed during the read. Try again
preview-table-unsupported = 暗号化された xlsx ファイルと zip64 形式の xlsx ファイルには対応していません。
preview-office-damaged = ファイルが破損しています ({ $part })。
preview-table-too-large = ファイルが大きすぎます。
preview-table-no-sheets = ワークブックに表示できるシートがありません。
preview-table-empty = このシートは空です。
preview-table-truncated = 表が大きすぎるため、最初の部分のみ表示しています。
preview-table-sheet = シート { $number }
preview-table-sort-asc = A → Z で並べ替え
preview-table-sort-desc = Z → A で並べ替え
preview-table-filter-placeholder = 値を絞り込む…
preview-table-filter-select-all = すべて選択
preview-table-filter-reset = リセット
preview-table-filter-blanks = (空白)
preview-table-filter-empty = 一致する値がありません。
preview-table-filter-truncated = 一意の値のうち最初の { $limit }件を表示しています。
preview-table-filter-summary = { $total ->
        [one] { $shown }/{ $total } 行
       *[other] { $shown }/{ $total } 行
    }
preview-table-filter-clear-all = 絞り込みをクリア

## Open in browser
preview-browser-unsaved = ブラウザーで開きました。最後に保存したバージョンが表示されています。未保存の変更があります。
preview-browser-failed = ブラウザーを開けませんでした: { $error }
preview-browser-none = 既定のブラウザーが設定されていません。

## Word document preview

preview-docx-invalid = 有効な docx ファイルではありません。
preview-docx-unsupported = 暗号化された docx ファイルと zip64 形式の docx ファイルには対応していません。
preview-docx-too-large = ファイルが大きすぎます。
preview-docx-comment = コメント ({ $author }):
preview-docx-chart = グラフ
preview-docx-chart-titled = グラフ: { $title }
preview-docx-chart-series = { $count } 個の系列: { $names }
preview-docx-chart-category = カテゴリ
preview-docx-image-unsupported = 画像「{ $name }」は { $format } 形式のため、プレビューできません。

## PowerPoint presentation preview

preview-pptx-invalid = 有効な pptx ファイルではありません。
preview-pptx-unsupported = 暗号化された pptx ファイルと zip64 形式の pptx ファイルには対応していません。
preview-pptx-too-large = ファイルが大きすぎます。
preview-pptx-no-slides = プレゼンテーションに表示できるスライドがありません。
preview-pptx-slide = スライド { $number }
preview-pptx-slide-titled = スライド { $number }: { $title }

## EPUB book preview

preview-epub-invalid = 有効な EPUB ファイルではありません。
preview-epub-unsupported = 暗号化された EPUB ファイルと zip64 形式の EPUB ファイルには対応していません。
preview-epub-drm = DRM で保護されたブックはプレビューできません。
preview-epub-too-large = ファイルが大きすぎます。
preview-epub-chapter-damaged = ファイルが破損しているため、「{ $name }」を読み込めません。

## PDF preview

preview-pdf-needs-poppler = PDF ファイルをプレビューするには poppler-utils をインストールしてください。
preview-pdf-invalid = 有効な PDF ファイルではありません。
preview-pdf-zoom = PDF のズーム { $zoom }%
preview-pdf-page = { $page }/{ $total } ページ
preview-picture-zoom = 画像のズーム { $zoom }%
preview-gif-play = GIF を再生
preview-gif-pause = GIF を一時停止
preview-pdf-encrypted = 暗号化された PDF はプレビューできません。
preview-pdf-empty = PDF にはページがありません。
preview-pdf-too-large = ファイルが大きすぎます。
preview-pdf-not-regular-file = 通常のファイルではありません。
preview-pdf-render-failed = ページを描画できませんでした。
preview-pdf-render-failed-code = ページを描画できませんでした (エラー: { $code })。
latex-compiling = コンパイル中…
latex-progress-download = コンパイル中・{ $name } をダウンロード中
latex-progress-pass = コンパイル中・{ $pass } 回目のパス
latex-progress-page = コンパイル中・{ $page } ページ
latex-failed = コンパイルに失敗しました。
latex-problems = { $count ->
        [one] 1件のエラー
       *[other] { $count }件のエラー
    }
latex-problems-tip = クリックしてエラー一覧を表示
latex-rc-confirm = プロジェクトの latexmkrc を実行しますか？
latex-rc-confirm-detail = 「{ $path }」にある latexmkrc は、latexmk がコンパイル時に実行するプログラムです。これがなくてもドキュメントはコンパイルできますが、その設定は適用されません。
latex-rc-confirm-button = 実行
latex-rc-skipped = latexmkrc 未実行
latex-rc-skipped-tip = プロジェクトの latexmkrc は実行されていないため、その設定は適用されていません。クリックして実行するかどうか選択してください。
latex-rc-run = プロジェクトの latexmkrc を実行…

## Writing commands opened with /

preview-slash-heading-1 = 見出し 1
preview-slash-heading-2 = 見出し 2
preview-slash-heading-3 = 見出し 3
preview-slash-heading-4 = 見出し 4
preview-slash-heading-5 = 見出し 5
preview-slash-heading-6 = 見出し 6
preview-slash-bullet = 箇条書き
preview-slash-ordered = 番号付きリスト
preview-slash-task = タスクリスト
preview-slash-quote = 引用
preview-slash-details = 折りたたみブロック
preview-slash-code = コードブロック
preview-slash-math = 数式ブロック
preview-slash-table = 表
preview-slash-divider = 区切り線
preview-slash-image = 画像
preview-slash-link = リンク
preview-slash-callout-note = コールアウト: メモ
preview-slash-callout-tip = コールアウト: ヒント
preview-slash-callout-important = コールアウト: 重要
preview-slash-callout-warning = コールアウト: 警告
preview-slash-callout-caution = コールアウト: 注意
preview-slash-inline-math = インライン数式
preview-slash-flowchart = フローチャート
preview-slash-sequence = シーケンス図
preview-slash-gantt = ガントチャート
preview-slash-contents = 目次
preview-slash-date = 今日の日付

## Selection toolbar

preview-tool-bold = 太字
preview-tool-italic = 斜体
preview-tool-strike = 取り消し線
preview-tool-code = インラインコード
preview-tool-highlight = ハイライト
preview-tool-link = リンク
