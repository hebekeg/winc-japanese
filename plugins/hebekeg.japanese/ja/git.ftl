## Git command line: locating, running and reading output

git-unavailable-not-installed = Git が見つかりません。Git をインストールするか、設定で Git プログラムを指定してください。
git-unavailable-not-found = 設定された Git プログラム「{ $program }」が見つかりませんでした。設定で Git プログラムを確認してください。
git-unavailable-no-developer-tools = コマンドラインデベロッパーツールがインストールされていません。
git-version-too-old = Git { $version } は古すぎます。一部の操作には { $minimum } 以降が必要です。
git-status-unreadable = git status の出力を読み込めませんでした。
git-remote-head-missing = リポジトリから既定のブランチが報告されませんでした。
git-status-truncated = リポジトリの変更ファイルが多すぎます。最初の { $count }件のみ表示しています。
git-push-no-remote = このリポジトリにはリモートが設定されていません。
git-branch-no-upstream = 「{ $name }」にはアップストリームブランチがありません。
git-file-outside-repository = ファイルが Git リポジトリ内にありません。
git-run-failed = Git が失敗しました。
git-run-spawn-failed = Git を実行できませんでした ({ $error })。
git-trust-config-unreadable = リポジトリの設定を読み込めませんでした。
git-trust-required = このリポジトリは Git 操作中にプログラムを自動的に実行します ({ $commands })。先にリポジトリを信頼してください。
git-list-separator = { "、" }
git-worktree-copy-invalid-glob = git.worktreeCopy のパターン「{ $glob }」が無効です: { $error }
git-worktree-copy-failed = 「{ $path }」をコピーできませんでした: { $error }

## Operations in progress

git-operation-merge = マージ
git-operation-rebase = リベース
git-operation-cherry-pick = チェリーピック
git-operation-revert = リバート

## Resolving merge conflicts

git-conflict-accept-current = 現在の変更を採用
git-conflict-accept-incoming = 受信した変更を採用
git-conflict-accept-both = 両方の変更を採用

## Branch menu

git-branch-checkout = チェックアウト
git-branch-checkout-new-worktree = 新しいワークツリーでチェックアウト
git-branch-new-from = このブランチから新しいブランチを作成…
git-branch-merge-into-current = 現在のブランチにマージ
git-branch-rebase-current-onto = 現在のブランチをこのブランチにリベース
git-branch-delete = ブランチを削除
git-branch-delete-confirm = ブランチ「{ $name }」を削除しますか？
git-branch-delete-confirm-detail = 削除されるのはローカルブランチのみです。リモートブランチには影響しません。
git-branch-delete-confirm-button = 削除
git-branch-delete-also-remote = リモートブランチ「{ $upstream }」も削除
git-branch-delete-remote-confirm = リモートブランチ「{ $name }」を削除しますか？
git-branch-delete-remote-confirm-detail = このリモートを使用しているほかのユーザーは、このブランチをフェッチできなくなります。
git-branch-delete-also-local = ローカルブランチ「{ $name }」も削除
git-branch-force-delete-confirm = ブランチ「{ $name }」はまだ完全にマージされていません。それでも削除しますか？
git-branch-force-delete-confirm-detail = このブランチにのみ存在するコミットは失われる可能性があります。
git-branch-force-delete-confirm-button = それでも削除
git-branch-delete-remote-failed-after-local = ローカルブランチ「{ $name }」を削除しましたが、リモート「{ $upstream }」を削除できませんでした: { $error }
git-branch-delete-local-failed-after-remote = リモートブランチ「{ $remote }」を削除しましたが、ローカル「{ $name }」を削除できませんでした: { $error }
git-branch-delete-local-unmerged-after-remote = リモートブランチ「{ $remote }」を削除しましたが、ローカルブランチ「{ $name }」はまだ完全にマージされていません。それでも削除したい場合は、ローカルブランチのメニューから削除してください。
git-branch-compare-with-current = 現在のブランチと比較
git-open-in-browser = ブラウザーで開く
git-copy-web-link = Web リンクをコピー
git-web-link-copied = Web リンクをコピーしました。
git-web-link-copied-modified = Copied web link (file has local changes; line numbers may differ)
git-web-link-no-remote = This repository has no remote web URL
git-web-link-untracked = File is not in the current commit
git-web-link-failed = ブラウザーを開けませんでした ({ $error })。
git-history-group = コミット履歴
git-history-more = ログで以前のコミットを表示
git-history-card-time = { $relative } ({ $absolute })
git-history-card-byline = { "、" }{ $time }
git-history-card-files =
    { $count ->
        [one] { $count }件のファイル
       *[other] { $count }件のファイル
    }
git-history-card-added = +{ $count }
git-history-card-removed = −{ $count }
git-history-card-failed = 変更されたファイルを読み込めませんでした。
git-stash-group = スタッシュ
git-peek-more-files =
    { $count ->
        [one] ほか { $count }件のファイル
       *[other] ほか { $count }件のファイル
    }
git-stash-more =
    { $count ->
        [one] ほか1件のスタッシュ…
       *[other] ほか { $count }件のスタッシュ…
    }
git-stash-too-many = 選択したファイルが多すぎるため、Windows では一度にスタッシュできません。フォルダー全体を選択するか、複数回に分けてスタッシュしてください。
git-peek-no-files = 表示する変更がありません。
git-stash-apply = 適用
git-stash-pop = ポップ
git-stash-drop = 破棄
git-stash-drop-all = すべてのスタッシュを破棄
git-stash-drop-all-confirm =
    { $count ->
        [one] 1件のスタッシュを破棄しますか？
       *[other] { $count }件のスタッシュを破棄しますか？
    }
git-stash-drop-all-confirm-detail = これらのスタッシュの変更は、破棄すると復元できません。
git-stash-drop-confirm = スタッシュ「{ $name }」を破棄しますか？
git-stash-gone = このスタッシュはもう存在しません。
git-stash-drop-confirm-detail = このスタッシュの変更は、破棄すると復元できません。
git-stash-drop-confirm-button = 破棄

## Background Git operations: what is running, and messages when it finishes

git-op-fetch = フェッチ
git-op-pull = プル
git-op-push = プッシュ
git-op-pull-branch = 「{ $name }」のプル
git-op-push-branch = 「{ $name }」のプッシュ
git-op-sync = 同期
git-op-stash = 変更のスタッシュ
git-op-ignore = 「{ $pattern }」の .gitignore への追加
git-op-exclude = 「{ $pattern }」の .git/info/exclude への追加
git-ignore-tracked-folder = このフォルダーには追跡されているファイルが含まれているため、フォルダーごと無視できません。
git-op-stash-apply = スタッシュ「{ $name }」の適用
git-op-stash-pop = スタッシュ「{ $name }」のポップ
git-op-continue-merge = マージの続行
git-op-continue-rebase = リベースの続行
git-op-continue-cherry-pick = チェリーピックの続行
git-op-continue-revert = リバートの続行
git-op-abort-merge = マージの中止
git-op-abort-rebase = リベースの中止
git-op-abort-cherry-pick = チェリーピックの中止
git-op-abort-revert = リバートの中止
git-op-skip = コミットのスキップ
git-op-checkout = 「{ $name }」のチェックアウト
git-op-merge = 「{ $name }」のマージ
git-op-rebase-onto = 「{ $name }」へのリベース
git-op-delete-branch = ブランチ「{ $name }」の削除
git-op-delete-remote-branch = リモートブランチ「{ $name }」の削除
git-op-new-branch = ブランチ「{ $name }」の作成
git-op-new-tag = タグ「{ $name }」の作成
git-op-pull-rebase = リベースでのプル
git-op-pull-merge = マージでのプル
git-op-rename-branch = ブランチ「{ $name }」の名前変更
git-op-init = リポジトリの初期化
git-op-clone = 「{ $name }」のクローン
git-op-remote-add = リモート「{ $name }」の追加
git-op-remote-edit = リモート「{ $name }」の更新
git-op-remote-remove = リモート「{ $name }」の削除
git-op-tag-push = タグ「{ $name }」のプッシュ
git-op-tag-delete = タグ「{ $name }」の削除
git-op-tag-delete-remote = リモートのタグ「{ $name }」の削除
git-no-remote = リモートが設定されていません。
git-branch-favorite = お気に入りに追加
git-branch-unfavorite = お気に入りから削除
git-branch-pin-trunk = Pin to Left in Graph
git-branch-unpin-trunk = Unpin from Left in Graph
git-branch-rename = ブランチ名を変更…
git-branch-copy-name = ブランチ名をコピー
git-branch-copied = ブランチ名「{ $name }」をコピーしました。
git-tag-new-title = 新規タグ
git-tag-new-message = メッセージ
git-tag-new-message-placeholder = 任意 (軽量タグにする場合は空欄)
git-tag-new-invalid = タグ名には空白を含められず、「-」で始めることもできません。
git-tag-new-exists = この名前のタグは既に存在します。
git-tag-new-branch = このタグから新しいブランチを作成…
git-tag-push = リモートにプッシュ
git-tag-copy-name = タグ名をコピー
git-tag-copied = タグ名「{ $name }」をコピーしました。
git-tag-delete = タグを削除
git-tag-delete-remote = リモートから削除
git-tag-delete-confirm = タグ「{ $name }」を削除しますか？
git-tag-delete-confirm-detail = 削除されるのはローカルタグのみです。リモートのタグには影響しません。
git-tag-delete-remote-confirm = リモートからタグ「{ $name }」を削除しますか？
git-tag-delete-remote-confirm-detail = 共同作業者はこのタグをリモートからフェッチできなくなります。ローカルのタグには影響しません。
git-tag-delete-confirm-button = 削除
git-remotes-menu = リモート
git-remote-add = リモートを追加…
git-remote-edit = URL を変更…
git-remote-remove = 削除
git-remote-add-title = リモートを追加
git-remote-edit-title = リモートを編集
git-remote-name = 名前
git-remote-url = URL
git-remote-url-placeholder = https://example.com/repo.git
git-remote-add-button = 追加
git-remote-save-button = 保存
git-remote-name-exists = この名前のリモートは既に存在します。
git-remote-url-invalid = 無効な URL です。
git-remote-remove-confirm = リモート「{ $name }」を削除しますか？
git-remote-remove-confirm-detail = このリモートの設定とリモート追跡ブランチは削除されます。サーバー上のコンテンツには影響しません。
git-remote-remove-confirm-button = 削除
git-clone-title = リポジトリをクローン
git-clone-url = URL
git-clone-url-placeholder = https://example.com/repo.git または git@example.com:repo.git
git-clone-name-placeholder = URL から自動生成
git-clone-button = クローン
git-clone-running = クローン中…
git-clone-progress = クローン中 { $percent }%
git-clone-invalid-url = 無効な URL です。
git-clone-invalid-name = 無効な名前です。
git-clone-no-parent = 選択した場所が存在しません。
git-clone-occupied = 対象のフォルダーは既に存在し、空ではありません。
git-repository-add-title = リポジトリを追加
git-repository-add-label = 場所
git-repository-add-placeholder = リポジトリ内のフォルダー (絶対パスまたは開いているフォルダーからの相対パス)
git-repository-add-button = 追加
git-repository-add-needs-folder = 先に Git を有効にしてフォルダーを開いてください。
git-repository-add-not-found = リポジトリを追加できませんでした: 「{ $path }」は Git リポジトリ内にありません。
git-repository-added = リポジトリ「{ $name }」を追加しました。
git-repository-removed = リポジトリ「{ $name }」を一覧から削除しました。
git-op-canceled = { $what } をキャンセルしました。
git-question-sign-in = { $host } にサインイン
git-question-unlock-key = SSH キーのロックを解除
git-question-host-key = SSH ホストを確認
git-question-host-key-message = このホストへの接続は初めてです。接続する前に指紋を確認してください。
git-question-input = Git の入力が必要です
git-question-confirm = Git の確認が必要です
git-question-server = サーバー
git-question-origin = 要求元
git-question-account = アカウント
git-question-username = ユーザー名
git-question-invalid-account = Invalid username
git-question-password = パスワード
git-question-remember = パスワードを記憶
git-question-remember-passphrase = パスフレーズを記憶
git-question-password-placeholder = パスワードまたはアクセストークン
git-question-key = キー
git-question-passphrase = パスフレーズ
git-question-host = ホスト
git-question-key-type = キーの種類
git-question-fingerprint = 指紋
git-question-response = 応答
git-question-sign-in-button = サインイン
git-question-unlock-button = ロック解除
git-question-connect-button = 接続
git-question-ok-button = OK
git-output-title = Git の出力
git-output-empty = Git 操作はまだ実行されていません。
git-output-exit-code = 終了コード: { $code }
git-output-no-exit-code = 終了コードなし
git-op-busy = 現在の Git 操作が終了するまでお待ちください。
git-op-done = { $what } が完了しました。
git-op-done-summary = { $what } が完了しました: { $summary }
git-op-done-in = 「{ $name }」で { $what } が完了しました。
git-op-failed = エラー ({ $what }): { $error }
git-op-failed-in = 「{ $name }」でエラー ({ $what }): { $error }

## Worktrees
git-worktree-group = ワークツリー
git-worktree-more =
    { $count ->
        [one] ほか1件のワークツリー…
       *[other] ほか { $count }件のワークツリー…
    }
git-worktree-merged = マージ済み
git-worktree-detached = { $oid } (HEAD から切り離し)
git-worktree-missing = フォルダーはもう存在しません。
git-worktree-copied-ignored =
    { $count ->
        [one] { $count }件の無視されたファイルをコピーしました。
       *[other] { $count }件の無視されたファイルをコピーしました。
    }
git-worktree-open-ask = ワークツリー「{ $name }」をどのウィンドウで開きますか？
git-worktree-open-ask-detail = このウィンドウで開くと、現在のタブとターミナルが閉じられ、そのワークツリーのタブとターミナルに置き換わります。
git-worktree-open-new-window = 新しいウィンドウ
git-worktree-open-this-window = このウィンドウ
git-worktree-open-remember = 今後確認しない
git-worktree-open-elsewhere = ワークツリー「{ $name }」は別のウィンドウで開かれています。
git-worktree-open-elsewhere-detail = 先にそのウィンドウを閉じてから、このワークツリーを削除してください。
git-worktree-switch-to-window = ウィンドウに切り替え
git-worktree-close-window-first = ワークツリー「{ $name }」を表示しているウィンドウを先に閉じてから、ワークツリーを削除してください。
git-worktree-remove-confirm = ワークツリー「{ $name }」を削除しますか？
git-worktree-remove-confirm-detail = ワークツリーのフォルダーは{ common-trash }へ移動され、後から復元できます。
git-worktree-remove-confirm-detail-remote = リモートホストのワークツリーフォルダーは削除され、復元できません。
git-worktree-remove-unreachable =
    { $count ->
        [one] 切り離された HEAD 上の { $count }件のコミットはどのブランチにも属しておらず、削除すると復元できません。残すには、先にこのワークツリーでそのコミット用のブランチを作成してください。
       *[other] 切り離された HEAD 上の { $count }件のコミットはどのブランチにも属しておらず、削除すると復元できません。残すには、先にこのワークツリーでそれらのコミット用のブランチを作成してください。
    }
git-worktree-modified-files =
    { $count ->
        [one] 変更されたファイル: { $count }件
       *[other] 変更されたファイル: { $count }件
    }
git-worktree-untracked-files =
    { $count ->
        [one] 未追跡ファイル: { $count }件
       *[other] 未追跡ファイル: { $count }件
    }
git-worktree-files-separator = { "、" }
git-worktree-remove-uncommitted = このワークツリーには未コミットの変更があります ({ $files })。
git-worktree-remove-button = 削除
git-worktree-remove-delete-branch = ブランチ「{ $branch }」も削除
git-worktree-close-dialog-first = 開いているダイアログを先に閉じてから、ワークツリーを削除してください。
git-worktree-trash-failed = ワークツリー「{ $name }」を削除できませんでした: { $error }
git-worktree-remove-record-failed = フォルダーは{ common-trash }へ移動されましたが、Git からワークツリーの記録を削除できませんでした ({ $error })。後で「古いワークツリーを整理」を使用してください。
git-worktree-branch-deleted = ブランチ「{ $branch }」を削除しました。
git-worktree-branch-delete-failed = フォルダーは{ common-trash }へ移動されましたが、ブランチ「{ $branch }」を削除できませんでした: { $error }
git-worktree-branch-delete-failed-remote = リモートホストのフォルダーは削除されましたが、ブランチ「{ $branch }」を削除できませんでした: { $error }
git-op-checkout-new-worktree = 新しいワークツリーでの「{ $name }」のチェックアウト
git-op-checkout-commit-new-worktree = 新しいワークツリーでの { $commit } のチェックアウト
git-op-prune-worktrees = 古いワークツリーの整理
git-op-check-worktree = ワークツリー「{ $name }」の確認
git-op-remove-worktree = ワークツリー「{ $name }」の削除

## Log details pane

git-log-no-selection = コミットを選択
git-log-no-selection-detail = 左側のコミットを選択すると、メッセージと変更されたファイルを表示できます。
git-log-details-commit = コミット
git-log-details-committed = { $time } にコミット
git-log-details-collapse = 表示を減らす
git-log-details-expand = 残り { $count } 行を表示
git-log-details-parents =
    { $count ->
        [one] 親
       *[other] 親
    }
git-log-details-children =
    { $count ->
        [one] 子
       *[other] 子
    }
git-log-local-diff-title = { $name }・{ $rev } ↔ ローカル
git-compare-branch-picker-placeholder = 比較するブランチまたはタグを検索
git-compare-branch-missing = 「{ $name }」は「{ $branch }」に存在しません。
git-compare-previous-missing = 「{ $name }」には前のバージョンがありません。
git-compare-branch-identical = 「{ $name }」は「{ $branch }」と一致します。
git-compare-branch-title = { $branch } ↔ { $name }
git-patch-merge = Git はマージコミットのパッチを作成しません。
git-log-copied-patch = コミット { $commit } のパッチをコピーしました。
git-log-file-restored = { $rev } から「{ $name }」を復元しました。
git-log-file-restore-failed = ファイルを復元できませんでした: { $error }
git-log-file-restore-confirm = { $rev } から「{ $name }」を復元しますか？
git-log-file-restore-confirm-detail = このファイルの未コミットの変更は上書きされます。この操作は元に戻せません。
git-log-file-restore-confirm-button = 復元
git-log-patch-failed = パッチを作成できませんでした: { $error }
git-log-details-branches = ブランチ
git-log-details-branches-loading = 検索中…
git-log-details-branches-none = どのブランチにも属していません。
git-log-details-branches-more = ほか { $count }件
git-log-details-loading-files = 変更されたファイルを読み込み中…
git-log-refs-title = 参照 ({ $count })
git-log-refs-local = ローカルブランチ
git-log-refs-remote = リモートブランチ
git-log-refs-tags = タグ
git-log-refs-hint = ダブルクリックでチェックアウト・右クリックでその他の操作
git-log-refresh = 更新
git-log-locate-head = HEAD へ移動
git-log-show-branches = ブランチを表示
git-log-hide-branches = ブランチを非表示
git-log-show-details = コミットの詳細を表示
git-log-hide-details = コミットの詳細を非表示
git-log-show-commit-info = Show Commit Info
git-log-hide-commit-info = Hide Commit Info
git-log-commit-info = Commit Info
git-log-view-options = 表示オプション
git-log-first-parent = 最初の親のみ
git-log-expand-branches = すべてのブランチを展開
git-log-collapse-branches = すべてのブランチを折りたたむ
git-compare-title = 2 つのバージョンを比較
git-compare-range-title = 選択した { $count }件のコミットの変更
git-log-path-placeholder = パスを検索するか、パターンを入力 (例: *.rs)
git-log-filter-date = 日付
git-log-filter-path = パス
git-log-filter-branches = { $count }件のブランチ
git-log-filter-authors = { $count }件の作成者
git-log-filter-paths = { $count }件のパス
git-go-to-title = ハッシュ、ブランチ、タグへ移動
git-go-to-label = 対象
git-go-to-placeholder = ハッシュ、ブランチ、タグ (例: a1b2c3d、main)
git-go-to-button = 移動
git-go-to-invalid = ハッシュ、ブランチ名、タグ名には空白を含められず、「-」で始めることもできません。
git-go-to-unresolved = 一致するコミット、ブランチ、タグがありません。
git-go-to-failed = 「{ $revision }」へ移動できませんでした: { $error }
git-compare-revision-title = リビジョンと比較
git-compare-commit = コミット
git-compare-with = 比較対象
git-compare-button = 比較
git-compare-failed = 「{ $revision }」と比較できませんでした: { $error }
git-compare-old = 変更前
git-compare-new = 変更後
git-compare-no-differences = 2 つのバージョンに違いはありません。
git-compare-comparing = 比較中…
git-compare-branches-title = ブランチを比較
git-compare-against = 比較先
git-compare-forked = { $commit } での分岐以降
git-compare-branches-unchanged = 分岐以降の変更はありません。
git-compare-swap = 左右を入れ替え
git-compare-no-fork = 2 つのブランチの分岐点が見つかりませんでした。
git-log-hint-exit-compare = 比較を終了
git-log-hint-exit-multi = 複数選択を終了

## Commit times

git-time-just-now = たった今
git-time-minutes-ago =
    { $count ->
        [one] { $count } 分前
       *[other] { $count } 分前
    }
git-time-today = 今日 { $time }
git-time-yesterday = 昨日 { $time }
git-time-date =
    { $month ->
        [1] 1
        [2] 2
        [3] 3
        [4] 4
        [5] 5
        [6] 6
        [7] 7
        [8] 8
        [9] 9
        [10] 10
        [11] 11
       *[12] 12
    }月{ $day }日
git-time-date-year =
    { $year }年{ $month ->
        [1] 1
        [2] 2
        [3] 3
        [4] 4
        [5] 5
        [6] 6
        [7] 7
        [8] 8
        [9] 9
        [10] 10
        [11] 11
       *[12] 12
    }月{ $day }日

## Committing and rolling back

git-commit-message-required = 先にコミットメッセージを入力してください。
git-commit-unresolved-conflicts =
    { $count ->
        [one] { $count }件のファイルに未解決の競合が残っています。先に解決してください。
       *[other] { $count }件のファイルに未解決の競合が残っています。先に解決してください。
    }
git-commit-nothing-checked = 先にコミットするファイルを選択してください。
git-commit-nothing-staged = 先にコミットするファイルをステージしてください。
git-commit-done = { $oid } をコミットしました: { $subject }
git-commit-failed = コミットできませんでした: { $error }
git-commit-done-in = 「{ $name }」で { $oid } をコミットしました。
git-commit-failed-in = 「{ $name }」でコミットできませんでした: { $error }
git-commit-target-changed = Commit targets changed. Check the selected repositories and try again.
git-commit-push-only-others = { $count ->
    [one] Commit and push 1 file in “{ $names }” only.
   *[other] Commit and push { $count } files in “{ $names }” only.
}
git-commit-push-others =
    { $count ->
        [one] ほかに 1件のリポジトリにもプッシュします: { $names }
       *[other] ほかに { $count }件のリポジトリにもプッシュします: { $names }
    }
git-push-others-failed = 現在のリポジトリはプッシュしましたが、ほかのリポジトリで失敗しました: { $failed }
git-commit-not-pushed = コミットしましたが、ほかの Git 操作が実行中だったためプッシュされませんでした。
git-commit-not-pushed-in = 「{ $name }」でコミットしましたが、コミット中にリポジトリが切り替わったためプッシュされませんでした。
git-commit-not-folded = コミットしましたが、ほかの Git 操作が実行中だったため前のコミットと統合されませんでした。
git-commit-partial = { $done } でコミットしました。{ $name }: { $error }
git-commit-others-left =
    コミットしました。{ $count ->
        [one] ほかのリポジトリでチェックした1件のファイルは
       *[other] ほかのリポジトリでチェックした { $count }件のファイルは
    }コミットされませんでした。amend や、そのリポジトリでのマージやリベースを行うと、現在のリポジトリのみがコミットされます。
git-commit-hint-subject = 件名 { $count }/{ $limit }
git-commit-hint-blank-line = 件名の後に空行
git-generate = コミットメッセージを生成
git-generate-stop = 生成を停止
git-generate-off = 先に設定の Git ページで「コミットメッセージを生成」をオンにしてください。
git-generate-unset = 先に設定の Git ページでモデルを入力してください。
git-generate-nothing = 先にコミットする変更を選択してください。
git-generate-failed = コミットメッセージを生成できませんでした: { $error }
git-generate-empty = モデルからコミットメッセージが返されませんでした。
git-commit-todo-confirm =
    { $count ->
        [one] 新しい内容に1件の TODO または FIXME があります。
       *[other] 新しい内容に { $count }件の TODO または FIXME があります。
    }
git-commit-todo-confirm-detail = それでもコミットしますか？
git-commit-todo-confirm-button = それでもコミット
git-commit-reformatted =
    { $count ->
        [one] コミット前に1件のファイルを再フォーマットしました。
       *[other] コミット前に { $count }件のファイルを再フォーマットしました。
    }
git-commit-reformat-failed =
    { $count ->
        [one] 1件のファイルを再フォーマットできませんでした。そのままコミットしました。
       *[other] { $count }件のファイルを再フォーマットできませんでした。そのままコミットしました。
    }
git-commit-fixed =
    { $count ->
        [one] コミット前に1件のファイルを修正しました。
       *[other] コミット前に { $count }件のファイルを修正しました。
    }
git-commit-fix-failed =
    { $count ->
        [one] 1件のファイルを修正できませんでした。そのままコミットしました。
       *[other] { $count }件のファイルを修正できませんでした。そのままコミットしました。
    }
git-commit-fixed-reformatted =
    { $count ->
        [one] コミット前に1件のファイルを修正して再フォーマットしました。
       *[other] コミット前に { $count }件のファイルを修正して再フォーマットしました。
    }
git-commit-fix-reformat-failed =
    { $count ->
        [one] 1件のファイルを修正または再フォーマットできませんでした。そのままコミットしました。
       *[other] { $count }件のファイルを修正または再フォーマットできませんでした。そのままコミットしました。
    }
git-undo-commit-confirm = 最後のコミットを元に戻しますか？
git-undo-commit-confirm-detail = 「{ $subject }」の変更はステージされたままになり、そのメッセージはコミット入力欄に戻ります。
git-undo-commit-confirm-button = コミットを元に戻す
git-force-push-confirm = 「{ $branch }」を強制プッシュしますか？
git-force-push-confirm-detail =
    { $count ->
        [one] 書き換えたローカルのバージョンで、アップストリームの1件のコミットが置き換えられます。それ以降にほかのユーザーが新しいコミットをプッシュしている場合、このプッシュは拒否されます。
       *[other] 書き換えたローカルのバージョンで、アップストリームの { $count }件のコミットが置き換えられます。それ以降にほかのユーザーが新しいコミットをプッシュしている場合、このプッシュは拒否されます。
    }
git-force-push-confirm-button = 強制プッシュ
git-push-rejected = { $count ->
    [one] The push was rejected because the upstream has 1 new commit
   *[other] The push was rejected because the upstream has { $count } new commits
}
git-push-rejected-detail = Choose how to combine them with your local commits. The push is then tried again.
git-push-rejected-rebase = Rebase
git-push-rejected-merge = Merge
git-push-remote-changed = The remote URL changed. Confirm the push destination again.
git-force-push-to-confirm = 「{ $remote }/{ $target }」に強制プッシュしますか？
git-force-push-to-confirm-detail =
    リモートブランチを「{ $source }」で置き換えると、リモートにのみ存在するコミットが失われる可能性があります。
    プレビューからブランチが変わった場合、Git はプッシュを拒否します。
git-force-push-create-detail =
    Git は「{ $source }」からリモートブランチを作成します。
    ブランチが既に存在する場合、Git はプッシュを拒否します。
git-push-confirm-publish-button = パブリッシュ
git-push-confirm-review = コミットを確認
git-push-confirm-more =
    { $count ->
        [one] ほか1件のコミット
       *[other] ほか { $count }件のコミット
    }
git-push-confirm-push-button = プッシュ
git-push-confirm-sync = { $upstream } と同期しますか？
git-push-confirm-sync-detail =
    { $ahead ->
        [one] { $target } と { $behind }件のコミットをプルし、{ $ahead }件のコミットをプッシュします。
       *[other] { $target } と { $behind }件のコミットをプルし、{ $ahead }件のコミットをプッシュします。
    }
git-push-confirm-sync-detail-to =
    { $behind ->
        [one] { $target } から { $behind }件のコミットをプルし、{ $destination } に { $ahead }件のコミットをプッシュします。
       *[other] { $target } から { $behind }件のコミットをプルし、{ $destination } に { $ahead }件のコミットをプッシュします。
    }
git-push-confirm-sync-button = 同期
git-push-form-title = { $branch } をプッシュ
git-push-multi-title = コミットをプッシュ
git-push-form-title-upto = { $branch } を { $commit } までプッシュ
git-push-form-remote = リモート
git-push-form-branch = ブランチ
git-push-form-commits = コミット
git-push-form-repo-commits =
    { $count ->
        [one] 1件のコミット
       *[other] { $count }件のコミット
    }
git-push-form-repo-publish = パブリッシュ
git-push-form-repo-up-to-date = 最新
git-push-form-push-count = プッシュ ({ $count })
git-force-push-multi-confirm =
    { $count ->
        [one] 選択した1件のリポジトリを強制プッシュしますか？
       *[other] 選択した { $count }件のリポジトリを強制プッシュしますか？
    }
git-force-push-multi-confirm-detail = 選択した各リポジトリのリモートブランチは --force-with-lease を使って上書きされます。リモートに新しいコミットがある場合は安全に失敗します。
git-fetch-others-failed = 一部のリポジトリでフェッチに失敗しました: { $failed }
git-push-form-review = Send to Gerrit for review
git-push-form-tags = タグをプッシュ
git-push-form-tags-hint = すべてのローカルタグ
git-push-form-force = 強制プッシュ
git-push-form-force-hint = --force-with-lease
git-push-form-pushing = プッシュ中…
git-push-form-nothing = 新しいコミットはありません。
git-push-form-branch-invalid = 無効なブランチ名です。
git-pull-form-title = { $branch } にプル
git-pull-form-button = プル
git-pull-form-rebase = リベース
git-pull-form-rebase-hint = ローカルのコミットをプルしたコミットの後に配置
git-pull-form-pulling = プル中…
git-pull-form-branch-missing = このリモートブランチはまだ存在しません。先にフェッチしてください。
git-commit-stage-all-confirm = すべての変更をステージしてコミットしますか？
git-commit-stage-all-in = Stage and commit all changes in “{ $name }”?
git-commit-stage-all-detail =
    { $count ->
        [one] 何もステージされていません。1件のファイルがステージされ、コミットされます。
       *[other] 何もステージされていません。{ $count }件のファイルがステージされ、コミットされます。
    }
git-commit-stage-all-detail-untracked =
    { $count ->
        [one] 何もステージされていません。1件の未追跡ファイルがステージされ、コミットされます。
       *[other] 何もステージされていません。{ $count }件のファイル (うち未追跡 { $untracked }件) がステージされ、コミットされます。
    }
git-commit-stage-all-button = ステージしてコミット
git-commit-unmarked-confirm =
    { $count ->
        [one] 競合した1件のファイルをそのままコミットしますか？
       *[other] 競合した { $count }件のファイルをそのままコミットしますか？
    }
git-commit-unmarked-confirm-detail = Git は { $names } を自動的にマージできませんでした。作業ツリーにあるバージョンがそのままコミットされ、そのバージョンに含まれないもう一方の変更は失われます。
git-commit-unmarked-confirm-button = このバージョンをコミット
git-commit-push-confirm = コミットしてプッシュしますか？
git-commit-push-confirm-scope =
    { $count ->
        [one] 1件のファイルが「{ $branch }」にコミットされ、アップストリームにプッシュされます。
       *[other] { $count }件のファイルが「{ $branch }」にコミットされ、アップストリームにプッシュされます。
    }
git-commit-push-confirm-all =
    { $count ->
        [one] 何もステージされていません。1件のファイルがステージされ、「{ $branch }」にコミットされてアップストリームにプッシュされます。
       *[other] 何もステージされていません。{ $count }件のファイルがすべてステージされ、「{ $branch }」にコミットされてアップストリームにプッシュされます。
    }
git-commit-push-confirm-detail = コミットはアップストリームブランチにプッシュされます。
git-commit-push-confirm-button = コミットしてプッシュ
git-commit-sync-confirm = コミットして同期しますか？
git-commit-sync-confirm-scope =
    { $count ->
        [one] 1件のファイルが「{ $branch }」にコミットされた後、アップストリームと同期されます (プルしてからプッシュ)。
       *[other] { $count }件のファイルが「{ $branch }」にコミットされた後、アップストリームと同期されます (プルしてからプッシュ)。
    }
git-commit-sync-confirm-all =
    { $count ->
        [one] 何もステージされていません。1件のファイルがステージされ、「{ $branch }」にコミットされた後、アップストリームと同期されます (プルしてからプッシュ)。
       *[other] 何もステージされていません。{ $count }件のファイルがすべてステージされ、「{ $branch }」にコミットされた後、アップストリームと同期されます (プルしてからプッシュ)。
    }
git-commit-sync-confirm-detail = コミット後、アップストリームと同期します (プルしてからプッシュ)。
git-commit-sync-confirm-button = コミットして同期
git-undo-commit-done = コミット { $oid } を元に戻しました。変更はステージされたままです。
git-undo-commit-done-in = 「{ $name }」でコミット { $oid } を元に戻しました。
git-undo-commit-failed = コミットを元に戻すことができませんでした: { $error }
git-commit-partial-not-utf8 = 「{ $name }」は UTF-8 テキストではないため、変更を部分的にコミットできません。
git-partial-link = 「{ $name }」はシンボリックリンクのため、変更はまとめてステージ、コミット、破棄することしかできません。
git-discard-partial-not-utf8 = 「{ $name }」は UTF-8 テキストではないため、変更を部分的に破棄できません。
git-rollback-nothing-unstaged = ロールバックするステージされていない変更がありません。
git-rollback-occupied = ロールバックすると「{ $name }」が上書きされます。先に別の場所へ移動してください。
git-restore-occupied = 「{ $name }」がフォルダーの復元先に存在します。先に別の場所へ移動してください。
git-restore-directory = Restoring this file would replace the folder “{ $name }” and its contents. Move the folder first.
git-stage-partial-not-utf8 = 「{ $name }」は UTF-8 テキストではないため、変更を部分的にステージできません。
git-stage-failed = ステージングエリアを更新できませんでした: { $error }
git-stage-nothing = 現在のファイルにステージされていない変更はありません。
git-skip-confirm = このコミットをスキップしますか？
git-skip-confirm-detail = このコミットの変更と解決済みの競合は破棄され、残りのコミットの処理が続行されます。
git-skip-confirm-button = コミットをスキップ
git-abort-confirm = { $operation } を中止しますか？
git-abort-confirm-detail = 作業ツリーは操作を開始する前の状態に戻り、解決した競合は破棄されます。
git-abort-confirm-button = { $operation } を中止
git-rollback-confirm-one = 「{ $name }」への変更をロールバックしますか？
git-rollback-confirm-many = { $count }件のファイルへの変更をロールバックしますか？
git-rollback-confirm-detail = 追跡されているファイルは最後のコミットの状態に復元され、未追跡ファイルは{ common-trash }へ移動されます。
git-rollback-confirm-detail-remote = 追跡されているファイルは最後のコミットの状態に復元され、未追跡ファイルは削除されて復元できません。
git-rollback-confirm-detail-index = 追跡されているファイルのステージされていない変更は破棄され、ステージされた変更は保持されます。未追跡ファイルは{ common-trash }へ移動されます。
git-rollback-confirm-detail-index-remote = 追跡されているファイルのステージされていない変更は破棄され、ステージされた変更は保持されます。未追跡ファイルは削除されて復元できません。
git-discard-checked-detail = チェックした変更は破棄され、チェックしていない変更は保持されます。未追跡ファイルは{ common-trash }へ移動されます。
git-discard-checked-detail-remote = チェックした変更は破棄され、チェックしていない変更は保持されます。未追跡ファイルは削除されて復元できません。
git-rollback-confirm-button = ロールバック
git-rollback-file-failed = 「{ $name }」をロールバックできませんでした: { $error }
git-rollback-done =
    { $count ->
        [one] { $count }件のファイルをロールバックしました。
       *[other] { $count }件のファイルをロールバックしました。
    }
git-rollback-failed = ロールバックできませんでした: { $error }
git-rollback-done-in =
    { $count ->
        [one] 「{ $name }」で { $count }件のファイルをロールバックしました。
       *[other] 「{ $name }」で { $count }件のファイルをロールバックしました。
    }
git-rollback-failed-in = 「{ $name }」でロールバックできませんでした: { $error }
git-read-file-failed = 「{ $name }」を読み込めませんでした: { $error }

## Repository status and file diffs

git-unusable = Git を使用できません: { $error }
git-no-repository-detail = ここで変更の確認、コミット、同期をするには、リポジトリを初期化してください。
git-no-repository-clone = リポジトリをクローン…
git-not-a-repository = 現在のフォルダーは Git リポジトリではありません。
git-not-on-branch = 現在はブランチにいません。先にブランチをチェックアウトしてください。
git-no-file-in-tab = 現在のタブにはファイルがありません。
git-diff-title = { $name }・差分
git-diff-title-changes = { $name }・変更
git-diff-title-staged = { $name }・ステージされた変更
git-diff-head-unreadable = 「{ $name }」の最後にコミットされたバージョンを読み込めませんでした: { $error }
git-diff-index-unreadable = 「{ $name }」のステージされたバージョンを読み込めませんでした: { $error }
git-diff-too-large = 「{ $name }」は大きすぎるため、差分は表示されません。
git-diff-binary = 「{ $name }」はバイナリファイルのため、差分は表示されません。
git-diff-directory = 「{ $name }」はフォルダーのため、差分は表示されません。
git-image-diff-missing = このバージョンには存在しません。
git-image-diff-read-failed = 画像を読み込めません: { $error }
git-image-diff-zoom = 画面に合わせる表示と元のサイズを切り替え
git-diff-identical = 「{ $name }」は最後のコミットと同じで、変更はありません。
git-diff-line-endings-only = 「{ $name }」は最後のコミットと改行コードのみ異なります。
git-diff-side-worktree-deleted = 作業ツリー・削除済み
git-diff-side-worktree-missing = 作業ツリー・存在しない
git-diff-side-head-missing = HEAD・ファイルが存在しない
git-diff-side-index = ステージングエリア
git-diff-side-index-missing = ステージングエリア・ファイルが存在しない

## Trusting repository configuration

git-trust-confirm = リポジトリ「{ $name }」を信頼しますか？
git-trust-confirm-detail = このリポジトリは、コミットやプッシュなどの Git 操作中に次のプログラムを自動的に実行します。信頼できる提供元のリポジトリのみを信頼してください。信頼しない場合でも変更のステータスは表示されますが、コミットやブランチの切り替えなど、これらのプログラムを実行する操作は利用できません。確認を止めるには、設定の Git ページで「すべてのリポジトリを信頼」をオンにしてください。
git-trust-more =
    { $count ->
        [one] …合計 { $count }件
       *[other] …合計 { $count }件
    }
git-trust-deny = 信頼しない
git-trust-allow = 信頼

## Commit view

git-commit-view-problem = { $problem }。「更新」をクリックして再試行してください。
git-commit-view-loading = リポジトリのステータスを読み込み中…
git-commit-view-empty = コミットする変更はありません。
git-commit-repository-current = 現在
git-commit-group-quiet = 変更のないリポジトリ
git-commit-empty-in-sync = アップストリームブランチと最新の状態です。
git-commit-empty-ahead =
    { $count ->
        [one] アップストリームブランチより1件のコミット分先行しています。
       *[other] アップストリームブランチより { $count }件のコミット分先行しています。
    }
git-commit-empty-behind =
    { $count ->
        [one] アップストリームブランチより1件のコミット分遅れています。
       *[other] アップストリームブランチより { $count }件のコミット分遅れています。
    }
git-commit-empty-diverged = アップストリームブランチより { $ahead }件のコミット分先行し、{ $behind }件のコミット分遅れています。
git-commit-empty-unpublished = このブランチはまだパブリッシュされていません。
git-operation-banner = { $operation } を実行中
git-operation-banner-resolved = { $operation } を実行中・競合は解決済み
git-operation-banner-conflicts =
    { $count ->
        [one] { $operation } を実行中・{ $count }件のファイルに競合
       *[other] { $operation } を実行中・{ $count }件のファイルに競合
    }
git-operation-abort = 中止
git-commit-message-placeholder = コミットメッセージ ({ $key } でコミット)
git-commit-message-amend-placeholder = 修正するコミットメッセージ
git-branch-picker-placeholder = ブランチを検索または作成
git-merge-branch-picker-placeholder = 「{ $branch }」にマージするブランチ
git-branch-picker-new = 新規ブランチ
git-branch-picker-new-worktree = 新規ワークツリー
git-branch-picker-create-row = ブランチ「{ $name }」を作成
git-branch-picker-current = 現在
git-location-picker-placeholder = リポジトリを検索
git-location-picker-empty = 一致するリポジトリがありません。
git-worktree-picker-placeholder = ワークツリーを検索
git-worktree-picker-empty = 一致するワークツリーがありません。
git-location-main-worktree = メインワークツリー
git-location-only-one = このフォルダーにはリポジトリとワークツリーが 1 つしかありません。
git-location-this-window = このウィンドウで開く
git-location-new-window = 新しいウィンドウで開く
git-location-remove = ワークツリーを削除…
git-location-prune = 古いワークツリーを整理
git-location-forget = 一覧から削除
git-tip-other-worktrees =
    { $count ->
        [one] ほかの1件のワークツリーに未コミットの変更があります。
       *[other] ほかの { $count }件のワークツリーに未コミットの変更があります。
    }
git-tip-fetch = リモートからフェッチ
git-tip-in-sync = リモートからフェッチ ({ $upstream } と同期済み)
git-tip-push =
    { $count ->
        [one] 1件のコミット
       *[other] { $count }件のコミット
    }を { $target } にプッシュ
git-tip-pull =
    { $count ->
        [one] 1件のコミット
       *[other] { $count }件のコミット
    }を { $upstream } からプル
git-tip-both = { $upstream } と同期: { $behind }件のコミットをプル、{ $ahead }件のコミットをプッシュ
git-tip-publish = ブランチをパブリッシュ: リモートにプッシュしてアップストリームを設定
git-tip-publish-to = ブランチをパブリッシュ: { $target } にプッシュ
git-tip-both-to = { $upstream } から { $behind }件のコミットをプルし、{ $target } に { $ahead }件のコミットをプッシュ
git-switch-dirty = 未コミットの変更がある状態で「{ $branch }」をチェックアウトしますか？
git-switch-dirty-detail =
    { $count ->
        [one] 「{ $current }」の1件のファイルに未コミットの変更があります。
       *[other] 「{ $current }」の { $count }件のファイルに未コミットの変更があります。
    }
git-switch-carry = 変更を移行
git-switch-stash = スタッシュしてチェックアウト
git-switch-carry-conflict = 「{ $branch }」をチェックアウトしましたが、一部の変更が競合して作業ツリーにマークされています。元の変更はスタッシュに残っています。
git-switch-carry-unapplied = 「{ $branch }」をチェックアウトしましたが、変更を適用できなかったためスタッシュに残っています: { $error }
git-carry-conflict = { $what } が完了しました。一部の未コミットの変更がプルした変更と競合し、作業ツリーにマークされています。元の変更はスタッシュに残っています。
git-carry-kept = { $what } が完了しましたが、未コミットの変更を復元できなかったためスタッシュに残っています。
git-switch-failed-restored = { $error } (未コミットの変更は復元されました)
git-switch-failed-stashed = { $error } (未コミットの変更はスタッシュされ、スタッシュ一覧から復元できます)
git-switch-index-kept = 作業ツリーは復元されましたが、ステージされたバージョンは復元できず、スタッシュに残っています。
git-switch-drop-failed = 変更は復元されましたが、スタッシュを削除できませんでした: { $error }
git-switch-stash-message = ブランチを切り替える前の「{ $branch }」の変更
git-commit-button-nothing = コミットする変更なし
git-branch-picker-empty = 一致するブランチがありません。
git-branch-picker-recent = 最近
git-branch-picker-favorites = お気に入り
git-branch-picker-other = ローカル
git-branch-picker-remote = リモート
git-commit-button = コミット
git-commit-button-files =
    { $count ->
        [one] 1件のファイルをコミット
       *[other] { $count }件のファイルをコミット
    }
git-commit-button-all = すべてコミット
git-commit-button-all-current = Commit All in This Repository
git-commit-button-repositories = { $count ->
    [one] Commit to Other Repository
   *[other] Commit to { $count } Repositories
}
git-commit-push-button = コミットしてプッシュ…
git-commit-amend = 最後のコミットを修正
git-commit-into-fixup = { $commit } にフィックスアップ
git-commit-into-squash = { $commit } にスカッシュ
git-commit-into-pushed = 強制プッシュが必要
git-commit-undo = 元に戻す
git-commit-next-push = プッシュ
git-commit-next-pull = プル
git-commit-next-both = 同期
git-commit-next-publish = ブランチをパブリッシュ
git-commit-button-amend = コミットを修正
git-commit-button-rebase = コミットしてリベース
git-commit-button-committing = コミット中…
git-commit-button-committed = { $oid } をコミットしました
git-commit-button-continue-rebase = リベースを続行
git-commit-button-finish-merge = マージを完了
git-commit-button-finish-cherry-pick = チェリーピックを完了
git-commit-button-finish-revert = リバートを完了

## Log

git-log-filter-placeholder = メッセージまたはハッシュで絞り込み
git-log-filter-placeholder-key = メッセージまたはハッシュで絞り込み ({ $key })
git-log-branch-search-placeholder = ブランチまたはタグ
git-log-all-branches = すべてのブランチ
git-log-local-branches = ローカルブランチ
git-log-remote-branches = リモートブランチ
git-log-favorite-branches = お気に入りのブランチ
git-log-filter-local = ローカル
git-log-filter-remote = リモート
git-log-filter-all = すべて
git-log-filter-repo = リポジトリ
git-log-filter-branch = ブランチ
git-log-select-hint = 切り替え
git-log-select-clear = クリア
git-log-select-apply = 適用
git-log-select-empty = 一致なし
git-log-branch-picker-placeholder = 名前でブランチを検索
git-log-filter-author = 作成者
git-log-filter-file = ファイル { $path }
git-log-clear-filter = フィルターをクリア
git-log-refreshing = 更新中…
git-log-refreshed = ログを更新しました。
git-log-loading = 読み込み中…
git-log-commit-count =
    { $count ->
        [one] { $count }{ $more }件のコミット
       *[other] { $count }{ $more }件のコミット
    }
git-log-uncommitted = 未コミットの変更
git-log-uncommitted-files =
    { $count ->
        [one] { $count }件のファイル
       *[other] { $count }件のファイル
    }
git-log-error = コミットを読み込めませんでした。
git-log-loading-commits = コミットを読み込み中…
git-log-no-matches = 一致するコミットがありません。
git-log-no-matches-detail = 別のブランチ、作成者、キーワードを試してください。
git-log-empty = コミットはまだありません。
git-log-empty-detail = ここにコミットが表示されます。

## Conflicts when another app modifies a file

git-disk-conflict-compare = 比較
git-disk-conflict-take-disk = ディスク上のバージョンを使用
git-disk-conflict-keep-mine = 自分の変更を保持
git-disk-conflict-kept-mine = 自分の変更を保持しました。次に保存すると、ディスク上のバージョンが上書きされます。
git-disk-conflict-side-disk = ディスク上のバージョン
git-disk-conflict-side-unsaved = 未保存の変更
git-disk-conflict-identical = 「{ $name }」はディスク上のバージョンと一致するため、競合は解決されました。
git-disk-conflict-compare-title = 比較: { $name }
git-disk-conflict-took-disk-key = 「{ $name }」はディスク上のバージョンを使用するようになりました。未保存の変更を復元するには { $key } を押してください。
git-disk-conflict-took-disk = 「{ $name }」はディスク上のバージョンを使用するようになりました。元に戻すと、未保存の変更が復元されます。
git-disk-conflict-reloaded = 「{ $name }」を再読み込みしました。未保存の変更は破棄されました。
git-disk-conflict-overwrite = 上書き
git-disk-conflict-modified = 「{ $name }」は別のアプリによって変更されました。
git-disk-conflict-modified-detail = 保存すると、このウィンドウの内容でディスク上のバージョンが上書きされます。先に 2 つを比較することをお勧めします。
git-disk-conflict-choose-first = 「{ $name }」は別のアプリによって変更されました。まず右上の競合のお知らせで、残すバージョンを選択してください。

## New Branch and New Worktree dialogs

git-form-base-current-branch = { $name } (現在のブランチ)
git-form-base-current-commit = 現在のコミット
git-form-base-commit = コミット { $commit }
git-form-base-existing-branch = 既存のブランチ
git-form-base-current = 現在のブランチ
git-form-name-leading-dash = ブランチ名は「-」で始めることができません。
git-form-name-exists = この名前のブランチは既に存在します。
git-form-current-branch-held = 現在のブランチは別のワークツリーでチェックアウトできません。
git-form-stale-worktree = 古いワークツリーによってチェックアウトされています。先に整理してください。
git-form-other-system = 選択した場所はリポジトリと同じシステム上にありません。
git-form-create = 作成
git-form-open = 開く
git-op-new-worktree = ワークツリー「{ $name }」の作成

## Commit actions in the log

git-op-checkout-commit = { $commit } のチェックアウト
git-op-cherry-pick = { $commit } のチェリーピック
git-op-cherry-pick-commits =
    { $count ->
        [one] { $count }件のコミットのチェリーピック
       *[other] { $count }件のコミットのチェリーピック
    }
git-op-revert = { $commit } のリバート
git-op-reset = 「{ $branch }」を { $commit } にリセット
git-op-reset-hard = 「{ $branch }」を { $commit } にハードリセット
git-op-stash-drop = スタッシュ「{ $name }」の破棄
git-op-stash-drop-all = すべてのスタッシュの破棄
git-log-copied-oid = コミットハッシュ { $commit } をコピーしました。
git-log-copied-short-oid = 短縮コミットハッシュ { $commit } をコピーしました。
git-log-copied-message = コミットメッセージをコピーしました。
git-log-copied-ref = 「{ $name }」をコピーしました。
git-log-detach-confirm = コミット { $commit } をチェックアウトしますか？
git-tag-checkout-confirm = タグ「{ $name }」をチェックアウトしますか？
git-branch-picker-tags = タグ
git-log-detach-confirm-detail = HEAD が切り離された状態になり、どのブランチにも所属しません。この状態で作成したコミットを残すには、そのコミット用のブランチを作成してください。
git-log-detach-confirm-button = チェックアウト
git-log-cherry-pick-confirm = { $commit } を「{ $branch }」にチェリーピックしますか？
git-log-cherry-pick-confirm-detail = このコミットの変更を、新しいコミットとして「{ $branch }」に適用します。
git-log-cherry-pick-confirm-button = チェリーピック
git-log-reset-hard-confirm = 「{ $branch }」を { $commit } にハードリセットしますか？
git-log-reset-hard-confirm-detail = 作業ツリーとステージングエリアの未コミットの変更はすべて破棄され、「{ $branch }」上のこのコミットより後のコミットはブランチに属さなくなります。この操作は元に戻せません。
git-log-reset-hard-confirm-button = ハードリセット

## Log tab and file history

git-log-title = Git ログ
git-panel-move-to-editor = ログをエディター領域へ移動
git-panel-move-to-panel = ログをパネルへ移動
git-panel-show = Git パネルを表示
git-panel-hide = Git パネルを非表示
git-history-title = { $name }・履歴
git-lines-history-title = { $name }:{ $start }–{ $end }・履歴
git-log-target-not-loaded = 対象のコミットはまだ読み込まれていません。一覧を下にスクロールして、もう一度試してください。
git-log-parent-not-loaded = 親コミットはまだ読み込まれていません。一覧を下にスクロールして、もう一度試してください。
git-log-loading-target = 履歴をさらに読み込み中… ({ $count })
git-log-no-parent = これは最初のコミットのため、親コミットがありません。
git-log-no-child = 一覧に子コミットがありません。
git-log-diff-back = ログに戻る
git-log-diff-hide-files = ファイルを非表示
git-log-diff-show-files = ファイルを表示
git-next-file = 次のファイルに切り替えました: { $name } ({ $index }/{ $total })
git-previous-file = 前のファイルに切り替えました: { $name } ({ $index }/{ $total })
git-press-again-next-file = 最後の変更です。もう一度実行すると次のファイルに切り替わります: { $name }
git-press-again-previous-file = 最初の変更です。もう一度実行すると前のファイルに切り替わります: { $name }
git-older-commit = 古いコミットを表示しています: { $name }
git-newer-commit = 新しいコミットを表示しています: { $name }
git-press-again-older-commit = 最後の変更です。もう一度実行すると古いコミットを表示します: { $name }
git-press-again-newer-commit = 最初の変更です。もう一度実行すると新しいコミットを表示します: { $name }
git-diff-side-commit-missing = { $commit }・ファイルが存在しない
git-diff-side-before-root = 空・最初のコミットより前

## Resolving merge conflicts

git-merge-side-current = 現在
git-merge-side-incoming = 受信
git-merge-side-base = 共通の祖先
git-merge-compare = 比較
git-merge-previous = 前へ
git-merge-next = 次へ
git-merge-mark-resolved = 解決済みとしてマーク
git-merge-complete = マージを完了
git-merge-ready = すべての競合が解決されました。マージを完了できます。
git-merge-not-utf8 = 「{ $name }」をマージできません: ファイルのエンコーディングが UTF-8 ではありません。
git-merge-accept-all-current = 現在の変更をすべて採用
git-merge-accept-all-incoming = 受信した変更をすべて採用
git-merge-card-conflicts =
    { $count ->
        [one] { $count }件の競合
       *[other] { $count }件の競合
    }
git-merge-card-resolved = すべての競合を解決済み
git-merge-compare-title = { $name }・競合 { $index }
git-merge-all-resolved = すべての競合が解決されました。ファイルは保存時に解決済みとしてマークされます。
git-merge-picked-current =
    { $count ->
        [one] 現在の変更を採用しました。残りの競合は { $count }件です。
       *[other] 現在の変更を採用しました。残りの競合は { $count }件です。
    }
git-merge-picked-incoming =
    { $count ->
        [one] 受信した変更を採用しました。残りの競合は { $count }件です。
       *[other] 受信した変更を採用しました。残りの競合は { $count }件です。
    }
git-merge-picked-both =
    { $count ->
        [one] 両方の変更を採用しました。残りの競合は { $count }件です。
       *[other] 両方の変更を採用しました。残りの競合は { $count }件です。
    }
git-merge-picked-all-current =
    { $count ->
        [one] { $count }件の競合で現在の変更を採用しました。
       *[other] { $count }件の競合すべてで現在の変更を採用しました。
    }
git-merge-picked-all-incoming =
    { $count ->
        [one] { $count }件の競合で受信した変更を採用しました。
       *[other] { $count }件の競合すべてで受信した変更を採用しました。
    }
git-merge-picked-all-both =
    { $count ->
        [one] { $count }件の競合で両方の変更を採用しました。
       *[other] { $count }件の競合すべてで両方の変更を採用しました。
    }
git-merge-no-next = 既に最後の競合です。
git-merge-no-previous = 既に最初の競合です。
git-merge-unresolved-left = 未解決の競合が残っています。
git-op-mark-resolved = 「{ $name }」を解決済みとしてマーク

## Line changes in the editor

git-change-line = { $line } 行
git-change-lines = { $start }–{ $end } 行
git-change-added = 追加・{ $lines }
git-change-modified = 変更・{ $lines }
git-change-deleted-at-start =
    { $count ->
        [one] { $count } 行を削除・ファイルの先頭
       *[other] { $count } 行を削除・ファイルの先頭
    }
git-change-deleted-after =
    { $count ->
        [one] { $count } 行を削除・{ $line } 行の後
       *[other] { $count } 行を削除・{ $line } 行の後
    }
git-change-reverted = 変更をロールバックしました。
git-change-no-next = 既に最後の変更です。
git-no-next-file = 既に最後のファイルです。
git-no-previous-file = 既に最初のファイルです。
git-change-no-previous = 既に最初の変更です。
git-change-none-at-caret = 現在の行に変更はありません。

## Diff view

git-diff-side-worktree = 作業ツリー
git-diff-side-worktree-unsaved = 作業ツリー・未保存
git-diff-identical-sides = 両側の内容は一致します。
git-diff-none-at-caret = カーソル位置に変更はありません。
git-diff-revert-failed = 変更をロールバックできませんでした: { $error }

## Change popup

git-change-popup-added =
    { $count ->
        [one] { $count } 行を追加
       *[other] { $count } 行を追加
    }
git-change-popup-deleted =
    { $count ->
        [one] { $count } 行を削除
       *[other] { $count } 行を削除
    }
git-change-popup-modified =
    { $count ->
        [one] { $count } 行を変更
       *[other] { $count } 行を変更
    }
git-change-popup-not-in-head = 新しいファイルで、最後のコミットには含まれていません。
git-change-popup-saved = 保存済みバージョン
git-change-popup-not-saved = 保存済みバージョンには含まれていません。
git-change-popup-more-lines =
    { $count ->
        [one] ほかに { $count } 行が非表示
       *[other] ほかに { $count } 行が非表示
    }

## Commit view file list

git-commit-group-changes = 変更
git-changelist-active = アクティブ
git-changelist-new = 新規変更リスト…
git-changelist-rename = 変更リストの名前を変更…
git-changelist-delete = 変更リストを削除
git-changelist-set-active = 変更リストをアクティブに設定
git-changelist-move-to = 変更リストへ移動
git-changelist-new-title = 新規変更リスト
git-changelist-new-placeholder = 変更リスト名
git-changelist-new-hint = ローカルにのみ保存
git-changelist-rename-title = 変更リストの名前を変更
git-changelist-rename-placeholder = 新しい変更リスト名
git-changelist-rename-hint = Enter で名前を変更
git-changelist-name-empty = 変更リスト名は空にできません。
git-changelist-name-duplicate = その名前の変更リストは既に存在します。
git-commit-group-staged = ステージされた変更
git-commit-group-conflicts = 競合
git-commit-group-untracked = 未追跡ファイル
git-commit-revert-group = ステージされていない変更をすべてロールバック
git-commit-revert-all = すべての変更をロールバック
git-commit-revert-folder = このフォルダーの変更をロールバック
git-commit-stage-group = すべての変更をステージ
git-commit-unstage-group = すべての変更のステージを解除
git-commit-open-deleted = ファイルは削除されたため、開けません。
git-commit-blocker-conflicts =
    { $count ->
        [one] { $count }件のファイルに未解決の競合が残っています。
       *[other] { $count }件のファイルに未解決の競合が残っています。
    }
git-log-files-changed =
    { $count ->
        [one] { $count }件のファイルを変更
       *[other] { $count }件のファイルを変更
    }
git-log-file-binary = バイナリ

## Blame

git-blame-not-in-repository = 現在のファイルは Git リポジトリ内にないため、Blame は利用できません。
git-blame-diff-unavailable = この差分は Git のバージョン間のものではないため、Blame は利用できません。
git-blame-failed = Blame を読み込めませんでした: { $error }
git-blame-uncommitted = 未コミットの変更
git-blame-line-uncommitted = この行はまだコミットされていません。
git-blame-preview-added = 追加された行
git-blame-preview-modified = 変更された行
git-blame-open-commit = コミットを表示
git-blame-open-hint = { $key } を押しながら注釈をクリック
git-rebase-not-on-branch = このコミットは現在のブランチ上にありません。
git-rebase-has-merges = このコミットより後にマージコミットがあるため、履歴を書き換えられません。
git-rebase-moved = その間に現在のブランチが変更されました。もう一度試してください。
git-op-rebase = 対話的なリベース
git-op-fixup = { $commit } のフィックスアップ
git-op-squash-into = { $commit } へのスカッシュ
git-op-rebase-load = コミットの読み込み
git-rebase-title = 対話的なリベース
git-rebase-pick = 取り込み
git-rebase-reword = メッセージを書き換え
git-rebase-edit = 編集
git-rebase-squash = スカッシュ
git-rebase-fixup = フィックスアップ
git-rebase-drop = 破棄
git-rebase-button = リベース
git-rebase-first-squash = 最初に残すコミットはスカッシュまたはフィックスアップできません。
git-rebase-all-dropped = 少なくとも 1 つのコミットを残してください。
git-rebase-empty-message = メッセージを書き換えるコミットにはメッセージが必要です。
git-rebase-stopped = リベースを一時停止しました。完了したら「リベースを続行」をクリックしてください。
git-rebase-pushed-warning =
    { $count ->
        [one] これらのコミットのうち1件は既にプッシュされています。後で強制プッシュが必要になります。
       *[other] これらのコミットのうち { $count }件は既にプッシュされています。後で強制プッシュが必要になります。
    }
git-rebase-message-placeholder = コミットを「メッセージを書き換え」に設定すると、ここで編集できます
git-reword-title = コミットメッセージを編集
git-reword-commit = コミット
git-reword-message = メッセージ
git-reword-button = 保存
git-reword-pushed-warning = このコミットは既にプッシュされています。保存後に強制プッシュが必要になります。
git-squash-title = コミットをスカッシュ
git-squash-count = { $count }件のコミット
git-squash-button = スカッシュ
git-squash-pushed-warning = これらのコミットの一部は既にプッシュされています。スカッシュ後に強制プッシュが必要になります。
git-rewrite-not-on-branch = 選択したコミットはすべて、現在のブランチの直線的な履歴上にある必要があります。
git-op-squash = コミットのスカッシュ
git-op-reword = コミットメッセージの編集
git-op-drop-commit = コミット { $commit } の破棄
git-op-drop-commits = { $count }件のコミットの破棄
git-drop-commit-confirm = 「{ $subject }」を破棄しますか？
git-drop-commits-confirm = 選択した { $count }件のコミットを破棄しますか？
git-drop-commit-confirm-detail = このコミットの変更は現在のブランチから削除されます。
git-drop-commits-confirm-detail = これらのコミットの変更は現在のブランチから削除されます。
git-drop-commit-confirm-later =
    { $count ->
        [one] 後続の1件のコミットが再適用されます。
       *[other] 後続の { $count }件のコミットが再適用されます。
    }
git-drop-commit-confirm-pushed = このコミットは既にプッシュされています。後で強制プッシュが必要になります。
git-drop-commits-confirm-pushed = 一部のコミットは既にプッシュされています。後で強制プッシュが必要になります。
git-drop-commit-confirm-button = コミットを破棄
git-merge-three-pane = 3 ウェイマージ
git-merge-panes-not-utf8 = 「{ $name }」の 3 ウェイマージを表示できません: ファイルのエンコーディングが UTF-8 ではありません。
git-merge-close-three-pane = 3 ウェイマージを終了
git-merge-side-result = 結果
git-merge-review-parent = 親・{ $commit }
git-merge-review-result = マージ結果
git-rebase-hint = ↑↓ 選択・{ $alt }↑↓ 移動・P R E S F D で操作を設定
git-merge-conflict-title = 競合 { $index }/{ $count }
git-merge-edit-conflict = 手動で編集
git-combined-title = 未コミットの変更
git-combined-select-file = 先に差分でファイルを選択してください。
git-combined-no-text-change = テキストの変更はありません。
git-combined-no-image-change = 画像の変更はありません。
git-combined-comparing = 比較中…
git-combined-empty = 未コミットの変更はありません。
git-combined-files =
    { $count ->
        [one] { $count }件のファイル
       *[other] { $count }件のファイル
    }
git-combined-open-file = ファイルを開く
git-combined-open-diff = 差分タブで開く
git-combined-previous = 前の変更
git-combined-next = 次の変更
git-combined-collapse-files = すべてのファイルを折りたたむ
git-combined-expand-files = すべてのファイルを展開
git-generate-prompt-failed = コミットメッセージのプロンプトにアクセスできません: { $error }

git-log-repositories-all = すべてのリポジトリ
git-log-repositories-count = { $count }件のリポジトリ
git-commit-graph-slow = 「{ $name }」の Git ログの読み込みに時間がかかりました。
git-commit-graph-slow-detail = Git のコミットグラフのインデックスを構築すると、コミットグラフの読み込みが速くなります。
git-commit-graph-build = インデックスを構築
git-commit-graph-building = 「{ $name }」のコミットグラフのインデックスを構築中…
git-commit-graph-done = 「{ $name }」のコミットグラフのインデックスを構築しました。
git-commit-graph-failed = 「{ $name }」のコミットグラフのインデックスを構築できませんでした: { $error }

git-conflict-use-current = 現在の変更を採用
git-conflict-use-current-target = 現在の変更を採用 ({ $target })
git-conflict-use-incoming = 受信した変更を採用
git-conflict-use-incoming-target = 受信した変更を採用 ({ $target })
git-conflict-resolve-current-one = 「{ $name }」の現在のバージョンを採用しますか？
git-conflict-resolve-current-many =
    { $count ->
        [one] { $count }件の競合ファイルの現在のバージョンを採用しますか？
       *[other] { $count }件の競合ファイルの現在のバージョンを採用しますか？
    }
git-conflict-resolve-incoming-one = 「{ $name }」の受信したバージョンを採用しますか？
git-conflict-resolve-incoming-many =
    { $count ->
        [one] { $count }件の競合ファイルの受信したバージョンを採用しますか？
       *[other] { $count }件の競合ファイルの受信したバージョンを採用しますか？
    }
git-conflict-resolve-detail = 選択したファイルの作業ツリーの変更は、選択したバージョンで上書きされ、解決済みとしてマークされます。この操作は元に戻せません。
git-conflict-resolve-detail-target = 選択したファイルの作業ツリーの変更は、「{ $target }」のバージョンに置き換えられ、解決済みとしてマークされます。この操作は元に戻せません。
git-conflict-resolve-detail-rebase = リベース中は、「現在」が対象のベース ({ $ours })、「受信」が再適用されるコミット ({ $theirs }) です。選択したファイルの作業ツリーの変更は上書きされ、解決済みとしてマークされます。この操作は元に戻せません。
git-op-accept-current =
    { $count ->
        [one] 現在のバージョンの採用 ({ $count }件のファイル)
       *[other] 現在のバージョンの採用 ({ $count }件のファイル)
    }
git-op-accept-incoming =
    { $count ->
        [one] 受信したバージョンの採用 ({ $count }件のファイル)
       *[other] 受信したバージョンの採用 ({ $count }件のファイル)
    }
git-op-mark-resolved-many =
    { $count ->
        [one] { $count }件のファイルを解決済みとしてマーク
       *[other] { $count }件のファイルを解決済みとしてマーク
    }
