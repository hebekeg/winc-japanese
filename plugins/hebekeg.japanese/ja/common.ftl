## Text shared across areas: common buttons and options.

common-button-mnemonic = { $title } ({ $key })
common-cancel = キャンセル
common-dont-ask = 今後確認しない
common-open = 開く
common-save = 保存
common-save-as-label = 名前をつけて保存:
common-list-separator = { "、" }
common-open-with-default-app = 既定のアプリで開く
common-reveal-in-finder = Finder で表示
common-reveal-in-folder = { $platform ->
    [windows] エクスプローラーで表示
   *[other] フォルダーで表示
}
common-key-enter = { $platform ->
    [macos] ↩
   *[other] Enter
}
common-close = 閉じる
common-close-dialog-first = 開いているダイアログを先に閉じてください。

## Move to Trash

common-trash = { $platform ->
    [windows] ごみ箱
   *[other] ゴミ箱
}
common-trash-confirm-folder = フォルダー「{ $name }」とそのコンテンツを{ common-trash }へ移動しますか？
common-trash-confirm-item = 「{ $name }」を{ common-trash }へ移動しますか？
common-trash-confirm-items = { $count ->
        [one] このアイテムを{ common-trash }へ移動しますか？
       *[other] { $count }件のアイテムを{ common-trash }へ移動しますか？
    }
common-trash-confirm-detail = { common-trash }からアイテムを復元できます。
common-trash-move = { common-trash }へ移動
common-trash-moved-item = { common-trash }へ移動: { $name }
common-trash-moved-items = { $count ->
        [one] { $count }件のアイテムを{ common-trash }へ移動しました。
       *[other] { $count }件のアイテムを{ common-trash }へ移動しました。
    }
common-delete-confirm-folder = フォルダー「{ $name }」とそのコンテンツを完全に削除しますか？
common-delete-confirm-item = 「{ $name }」を完全に削除しますか？
common-delete-confirm-items = { $count }件のアイテムを完全に削除しますか？
common-delete-confirm-detail = この操作は{ common-trash }を経由せずに完全に削除します。元に戻すことはできません。
common-delete-button = 完全に削除
common-deleted-item = 削除しました: { $name }
common-deleted-items = { $count }件のアイテムを削除しました。
common-trash-delete-failed = 「{ $name }」を削除できませんでした: { $error }
common-trash-delete-failed-many = { $name } を含む{ $count }件のアイテムを削除できませんでした: { $error }
common-trash-invalid-path = 無効なパス
common-trash-no-file-manager = システムのファイルサービスが利用できません。
common-trash-failed = { common-trash }へ移動できませんでした。
common-trash-failed-code = { common-trash }へ移動できませんでした (エラー: { $code })。
common-trash-cancelled = キャンセルされました。何も{ common-trash }へ移動されていません。
common-trash-unsupported = このプラットフォームではゴミ箱への移動は対応していません。

## Opening links (terminal, Markdown preview)
common-link-scheme-not-allowed = http、https、mailto のリンクのみ対応しています。
common-link-invalid = アドレスが無効なため、このリンクは開けませんでした。

## New Worktree and New Branch dialogs

common-dialog-new-worktree = 新規ワークツリー
common-dialog-new-branch = 新規ブランチ
common-dialog-branch = ブランチ
common-dialog-name = 名前
common-dialog-base = 作成元
common-dialog-location = 場所
common-dialog-worktree-placeholder = 新規または既存のブランチ名
common-dialog-branch-placeholder = 新規ブランチ名
common-dialog-branch-name = branch-name
common-dialog-copy-ignored = 無視されたファイルをコピー
common-dialog-open-in-new-window = 新しいウィンドウで開く
common-dialog-checkout-after-create = 作成後にチェックアウト
common-dialog-track-remote = 選択したリモートブランチを追跡
common-dialog-upstream-hint = アップストリーム: {$upstream}
common-dialog-no-upstream-hint = アップストリームなし
common-dialog-creating = 作成中…
common-dialog-error-title = エラーの詳細
common-dialog-error-details = 詳細
common-dialog-copy-error = エラーをコピー

## Move to the Applications folder

app-move-title = Winc をアプリケーションフォルダーへ移動しますか？
app-move-detail = Winc は「{ $folder }」から直接起動されているため、自身を更新できません。アプリケーションフォルダーへ移動した後、元の Winc はゴミ箱へ移動され、Mac にはこのコピーのみが残ります。
app-move-detail-image = Winc はディスクイメージから起動されているため、自身を更新できません。アプリケーションフォルダーへ移動した後、ディスクイメージは取り出され、Mac にはこのコピーのみが残ります。
app-move-button = アプリケーションフォルダーへ移動
app-move-stay = 移動しない
app-move-failed = アプリケーションフォルダーへ移動できませんでした: { $error }
app-move-target-running = アプリケーションフォルダーにある Winc のコピーが起動中です。先に終了してください。
app-move-trash-failed = 「{ $path }」をゴミ箱へ移動できませんでした。
app-move-copy-failed = コピーに失敗しました ({ $status })。
app-move-relaunch-failed = Winc を再起動できませんでした: { $error }
app-move-unknown-location = Winc の場所を特定できませんでした。
close-confirm-quit = 終了？
close-confirm-window = このウィンドウを閉じますか？
net-proxy = プロキシサーバーに接続できません。
net-proxy-auth = このプロキシサーバーは認証が必要です。
net-certificate = サーバーの証明書を検証できませんでした。
net-tls = Couldn’t establish a secure connection to the server
net-timeout = 接続がタイムアウトしました。
net-network = サーバーに到達できませんでした。
net-server = サーバーがエラーを返しました。
net-rate-limited = リクエストが多すぎます。時間をおいて再試行してください。
net-invalid = レスポンスが無効です。
