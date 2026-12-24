// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'パンドゥー';

  @override
  String get renameList => 'リスト名を変更';

  @override
  String get listName => 'リスト名';

  @override
  String get cancel => 'キャンセル';

  @override
  String get rename => '名前を変更';

  @override
  String get delete => '削除';

  @override
  String get deleteList => 'リストを削除';

  @override
  String deleteConfirmation(Object listTitle) {
    return '本当に「$listTitle」を削除しますか？';
  }

  @override
  String get cleanCompleted => '完了したアイテムを削除';

  @override
  String get cleanConfirmation => 'このリストから完了したアイテムをすべて削除しますか？';

  @override
  String get clean => '削除';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のアイテム',
      one: '1件のアイテム',
      zero: 'アイテムなし',
    );
    return '$_temp0';
  }

  @override
  String get settings => '設定';

  @override
  String get theme => 'テーマ';

  @override
  String get toggleTheme => 'テーマを切り替え';

  @override
  String get system => 'システム';

  @override
  String get light => 'ライト';

  @override
  String get dark => 'ダーク';

  @override
  String get close => '閉じる';

  @override
  String get listExists => 'リストが既に存在します';

  @override
  String listExistsMessage(Object name) {
    return '「$name」は既に存在します';
  }

  @override
  String get addNewList => '新しいリストを追加...';

  @override
  String get addNewItem => '新しいアイテムを追加...';

  @override
  String get language => '言語';

  @override
  String get nameCannotBeEmpty => '名前を空にすることはできません';

  @override
  String get pin => 'ピン留め';

  @override
  String get unpin => 'ピン留めを解除';

  @override
  String get animateAddButton => 'アニメーション';

  @override
  String get hapticFeedback => '触覚フィードバック';

  @override
  String get searchItems => 'アイテムを検索...';

  @override
  String completedItemLabel(Object title) {
    return '完了：$title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return '未完了：$title';
  }

  @override
  String get reorderList => 'リストを並べ替え';

  @override
  String get pinnedList => 'ピン留めしたリスト';

  @override
  String get moreOptions => 'その他のオプション';

  @override
  String get pinnedBoundaryMessage =>
      'ピン留めしたリストは常に一番上に表示されます。メニューからピン留めまたは解除できます。';

  @override
  String get about => 'アプリについて';

  @override
  String versionLabel(Object version) {
    return 'バージョン $version';
  }

  @override
  String get builtBy => 'Team Super Panda による開発';

  @override
  String get privacy => 'プライバシー';

  @override
  String get privacyStatement =>
      'Pandoo はすべてのデータを端末内に保存します。アカウント、ネットワークリクエスト、テレメトリはありません。データが端末の外に出ることはありません。';

  @override
  String get thirdPartyLicenses => 'サードパーティライセンス';

  @override
  String get sourceCode => 'ソースコード';

  @override
  String get license => 'ライセンス';

  @override
  String get mitLicense => 'MIT ライセンス';

  @override
  String get settingsErrorTitle => '設定を保存できませんでした';

  @override
  String get settingsErrorMessage => '変更は元に戻されました。もう一度お試しください。';

  @override
  String get undo => '元に戻す';

  @override
  String get itemDeleted => 'アイテムを削除しました';

  @override
  String get completedItemsRemoved => '完了したアイテムを削除しました';

  @override
  String get listDeleted => 'リストを削除しました';

  @override
  String get storageErrorTitle => '保存できませんでした';

  @override
  String get storageErrorMessage => '変更を保存できませんでした。もう一度お試しください。';

  @override
  String get startupErrorTitle => 'ローカルストレージを開けませんでした';

  @override
  String get startupErrorMessage =>
      'データはこの端末に残っています。まずは再試行してください。再試行しても失敗する場合は、最後の手段として診断情報をコピーするか、ローカルデータをリセットしてください。';

  @override
  String get retry => '再試行';

  @override
  String get copyDiagnostics => '診断情報をコピー';

  @override
  String get diagnosticsCopied => '診断情報をコピーしました';

  @override
  String get resetLocalData => 'ローカルデータをリセット';

  @override
  String get resetConfirmTitle => 'ローカルデータをリセットしますか？';

  @override
  String get resetConfirmMessage =>
      'この端末上のすべてのリストと設定が削除され、元に戻せません。データの復旧のサポートが必要な場合は、先に診断情報をコピーしてください。';

  @override
  String get nameTooLong => '名前は 80 文字以内で入力してください';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のアイテムを読み込めませんでした',
      one: '1件のアイテムを読み込めませんでした',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'データファイル全体を読み込めませんでした';

  @override
  String get exportRawData => '生データをエクスポート';

  @override
  String rawDataSaved(String path) {
    return '生データを $path に保存しました';
  }

  @override
  String get rawDataExportFailed => '生データを保存できませんでした。もう一度お試しください。';

  @override
  String get deepLinkNotFoundTitle => 'リンクを開けませんでした';

  @override
  String deepLinkListNotFound(Object name) {
    return '「$name」というリストはありません';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'そのアイテムは「$name」にありません';
  }

  @override
  String get deepLinkInvalid => 'これは Pandoo のリンクではありません';

  @override
  String get backup => 'バックアップ';

  @override
  String get storageUsed => '使用済みストレージ';

  @override
  String get exportBackup => 'バックアップをエクスポート';

  @override
  String get backupSavedTitle => 'バックアップを保存しました';

  @override
  String backupSavedMessage(Object path) {
    return '$path に保存しました';
  }

  @override
  String get backupFailedMessage => 'バックアップを書き込めませんでした。もう一度お試しください。';

  @override
  String get importBackup => 'バックアップをインポート';

  @override
  String get importPreviewTitle => 'バックアップをインポート';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'このバックアップには$lists件のリストと$items件の項目があります。\n$newLists件のリストが新規、$replacedLists件は既存です。\n$newItems件の項目が新規、$replacedItems件は既存です。';
  }

  @override
  String get importReplaceHint => '置き換えると現在のすべてのリストが削除されます。先にバックアップが保存されます。';

  @override
  String get importMerge => '結合';

  @override
  String get importReplace => 'すべて置き換え';

  @override
  String get importCompleteTitle => 'インポート完了';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists件のリストと$items件の項目をインポートしました。';
  }

  @override
  String get importFailedTitle => 'インポートに失敗しました';

  @override
  String get importFailedMessage =>
      'バックアップを読み込めませんでした。リストは変更されていません。もう一度お試しください。';

  @override
  String get importRestoreFailedMessage =>
      '読み込みに失敗し、以前のリストを復元できませんでした。この読み込みの前に Pandoo が保存したバックアップを読み込んでください。';

  @override
  String get exportCalendar => 'カレンダーをエクスポート';

  @override
  String get exportCsv => 'CSV をエクスポート';

  @override
  String get csvFailedMessage => 'ファイルを書き込めませんでした。もう一度お試しください。';

  @override
  String get csvShareFailedMessage => 'ファイルを共有できませんでした。もう一度お試しください。';

  @override
  String get encryptExport => 'バックアップを暗号化';

  @override
  String get encryptExportWarning =>
      '失ったパスフレーズを復元する方法はありません。忘れた場合、バックアップを開けなくなります。';

  @override
  String get passphrase => 'パスフレーズ';

  @override
  String get confirmPassphrase => 'パスフレーズを確認';

  @override
  String get passphraseMismatch => 'パスフレーズが一致しません。';

  @override
  String get archive => 'アーカイブ';

  @override
  String get archiveEmpty => 'アーカイブされた項目はありません';

  @override
  String get allArchivedTitle => 'すべての項目がアーカイブされています';

  @override
  String get restore => '復元';

  @override
  String get permanentDelete => '完全に削除';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '「$listTitle」を完全に削除しますか？この操作は元に戻せません。';
  }

  @override
  String listProgress(int completed, int total) {
    return '$total件中$completed件完了';
  }

  @override
  String get onboardingTitle1 => 'Pandoo へようこそ';

  @override
  String get onboardingBody1 => '無料でプライベートなタスクリストアプリ。アカウントもクラウドも不要です。';

  @override
  String get onboardingTitle2 => 'リストはこの端末に保存されます';

  @override
  String get onboardingBody2 => 'すべて端末内に保存されます。いつでもバックアップをエクスポートできます。';

  @override
  String get onboardingTitle3 => '必要なものをすぐ見つける';

  @override
  String get onboardingBody3 => 'リストとタグで整理しましょう。リストをピン留めすると常に上に表示されます。';

  @override
  String get onboardingNext => '次へ';

  @override
  String get onboardingStart => 'はじめる';

  @override
  String get onboardingSample => 'サンプルリストで始める';

  @override
  String get onboardingSkip => 'スキップ';

  @override
  String get onboardingSwipeHint => 'スワイプして続きを表示';

  @override
  String get sampleListName => '食料品';

  @override
  String get sampleItemMilk => '牛乳';

  @override
  String get sampleItemEggs => '卵';

  @override
  String get sampleItemBread => 'パン';

  @override
  String get sampleListAdded => 'サンプルリストを追加しました';

  @override
  String get emptyHomeTitle => 'リストはまだありません';

  @override
  String get emptyHomeBody => 'リストを作成して始めましょう。';

  @override
  String get emptyHomeCta => 'リストを作成';

  @override
  String get emptyListTitle => 'まだ何もありません';

  @override
  String get emptyListCta => 'アイテムを追加';

  @override
  String get noResultsTitle => '結果なし';

  @override
  String noResultsMessage(Object query) {
    return '「$query」に一致するアイテムはありません';
  }

  @override
  String get clearSearch => '検索をクリア';

  @override
  String get dueDate => '期日';

  @override
  String get dueTime => '期日の時刻';

  @override
  String get clearDueDate => '期日をクリア';

  @override
  String get sortByDueDate => '期日で並べ替え';

  @override
  String get showArchived => 'アーカイブ済みを表示';

  @override
  String get accentGreen => '緑';

  @override
  String get accentBlue => '青';

  @override
  String get accentPurple => '紫';

  @override
  String get accentOrange => 'オレンジ';

  @override
  String get priority => '優先度';

  @override
  String get priorityNone => 'なし';

  @override
  String get priorityLow => '低';

  @override
  String get priorityMedium => '中';

  @override
  String get priorityHigh => '高';

  @override
  String get sortByPriority => '優先度で並べ替え';

  @override
  String get note => 'メモ';

  @override
  String get searchIncludeNotes => 'メモを検索';

  @override
  String get dragToReorder => 'ドラッグして並べ替え';

  @override
  String get tags => 'タグ';

  @override
  String get addTagsHint => 'タグをカンマ区切りで追加';

  @override
  String get noTagsYet => 'タグはまだありません';

  @override
  String get notificationPermissionTitle => '期限のリマインダーをオンにする';

  @override
  String get notificationPermissionMessage =>
      '時刻付きの項目の時間になると、Pandoo がお知らせします。リマインダーはこの端末にのみ保存されます。';

  @override
  String get notificationPermissionAction => '通知をオンにする';

  @override
  String get agendaTitle => '今日と今後';

  @override
  String get todayTab => '今日';

  @override
  String get upcomingTab => '今後';

  @override
  String get nothingDueToday => '今日が期限の項目はありません';

  @override
  String get noUpcomingItems => '今後の項目はありません';

  @override
  String get quickAddTitle => 'クイック追加';

  @override
  String get quickAddHint => 'タスク、例: 明日 17:00';

  @override
  String get quickAddList => 'リスト';

  @override
  String get quickAddNoDate => '日付なし';

  @override
  String get quickAddSave => '追加';

  @override
  String get customizeList => 'リストをカスタマイズ';

  @override
  String get listIcon => 'アイコン';

  @override
  String get listColor => '色';

  @override
  String get listDefault => 'デフォルト';

  @override
  String get save => '保存';

  @override
  String get addSubtask => 'サブタスクを追加';

  @override
  String get completeSubtasksTitle => 'サブタスクも完了しますか？';

  @override
  String get completeSubtasksAll => 'サブタスクを完了';

  @override
  String get completeOnlyItem => 'この項目のみ';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'サブタスク$count件も削除されます。',
      one: 'サブタスク1件も削除されます。',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'ホーム画面ウィジェット';

  @override
  String get widgetSourceLabel => 'ウィジェットの表示';

  @override
  String get widgetSourceHint => 'ウィジェットは Pandoo を開いたとき、またはリストが変更されたときに更新されます。';

  @override
  String get repeat => '繰り返し';

  @override
  String get repeatEvery => '間隔';

  @override
  String get repeatDaily => '毎日';

  @override
  String get repeatWeekly => '毎週';

  @override
  String get repeatMonthly => '毎月';

  @override
  String get repeatYearly => '毎年';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 日ごと',
      one: '毎日',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 週間ごと',
      one: '毎週',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count か月ごと',
      one: '毎月',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 年ごと',
      one: '毎年',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => '新着情報';

  @override
  String get copyLink => 'リンクをコピー';

  @override
  String get linkCopied => 'リンクをコピーしました';

  @override
  String get linkCopyFailed => 'リンクをコピーできませんでした';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
