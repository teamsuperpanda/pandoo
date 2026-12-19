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
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get settings => '設定';

  @override
  String get theme => 'テーマ';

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
  String get nameCannotBeEmpty => 'Name cannot be empty';

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Unpin';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get searchItems => 'Search items...';

  @override
  String completedItemLabel(Object title) {
    return 'Completed: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Incomplete: $title';
  }

  @override
  String get reorderList => 'Reorder list';

  @override
  String get pinnedList => 'Pinned list';

  @override
  String get moreOptions => 'More options';

  @override
  String get pinnedBoundaryMessage =>
      'Pinned lists stay at the top. Use the menu to pin or unpin.';

  @override
  String get about => 'About';

  @override
  String versionLabel(Object version) {
    return 'Version $version';
  }

  @override
  String get builtBy => 'Built by Team Super Panda';

  @override
  String get privacy => 'Privacy';

  @override
  String get privacyStatement =>
      'Pandoo stores everything on your device. There are no accounts, no network requests and no telemetry. Your data never leaves the device.';

  @override
  String get thirdPartyLicenses => 'Third-party licenses';

  @override
  String get sourceCode => 'Source code';

  @override
  String get license => 'License';

  @override
  String get mitLicense => 'MIT License';

  @override
  String get settingsErrorTitle => 'Could not save setting';

  @override
  String get settingsErrorMessage => 'The change was reverted. Try again.';

  @override
  String get undo => 'Undo';

  @override
  String get itemDeleted => 'Item deleted';

  @override
  String get completedItemsRemoved => 'Completed items removed';

  @override
  String get listDeleted => 'List deleted';

  @override
  String get storageErrorTitle => 'Could not save';

  @override
  String get storageErrorMessage => 'The change could not be saved. Try again.';

  @override
  String get startupErrorTitle => 'Local storage could not be opened';

  @override
  String get startupErrorMessage =>
      'Your data is still on this device. Retry first. If retrying keeps failing, copy the diagnostics or reset local data as a last resort.';

  @override
  String get retry => 'Retry';

  @override
  String get copyDiagnostics => 'Copy diagnostics';

  @override
  String get diagnosticsCopied => 'Diagnostics copied';

  @override
  String get resetLocalData => 'Reset local data';

  @override
  String get resetConfirmTitle => 'Reset local data?';

  @override
  String get resetConfirmMessage =>
      'This deletes every list and setting on this device and cannot be undone. Copy the diagnostics first if you want help recovering the data.';

  @override
  String get nameTooLong => 'Name must be 80 characters or fewer';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items could not be read',
      one: '1 item could not be read',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'The whole data file could not be read';

  @override
  String get exportRawData => 'Export raw data';

  @override
  String rawDataSaved(String path) {
    return 'Raw data saved to $path';
  }

  @override
  String get rawDataExportFailed => 'Could not save the raw data. Try again.';

  @override
  String get deepLinkNotFoundTitle => 'Could not open link';

  @override
  String deepLinkListNotFound(Object name) {
    return 'No list named \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'That item is no longer in \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'That is not a Pandoo link';

  @override
  String get exportBackup => 'Export backup';

  @override
  String get backupSavedTitle => 'Backup saved';

  @override
  String backupSavedMessage(Object path) {
    return 'Saved to $path';
  }

  @override
  String get backupFailedMessage =>
      'The backup could not be written. Try again.';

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
  String get firstRunHeadline => 'Pandoo へようこそ';

  @override
  String get firstRunBody =>
      'リストはこの端末に保存されます。下でリストを作成し、メニューからピン留め、名前の変更、削除ができます。';

  @override
  String get firstRunCreateList => '最初のリストを作成';

  @override
  String get firstRunSample => 'サンプルリストで始める';

  @override
  String get sampleListName => '食料品';

  @override
  String get sampleItemMilk => '牛乳';

  @override
  String get sampleItemEggs => '卵';

  @override
  String get sampleItemBread => 'パン';

  @override
  String get firstRunSkip => 'スキップ';

  @override
  String get emptyHomeTitle => 'No lists yet';

  @override
  String get emptyHomeBody => 'Create a list to get started.';

  @override
  String get emptyHomeCta => 'Create a list';

  @override
  String get emptyListTitle => 'Nothing here yet';

  @override
  String get emptyListCta => 'Add an item';

  @override
  String get noResultsTitle => '結果なし';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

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
  String get widgetSectionTitle => 'Home-screen widget';

  @override
  String get widgetSourceLabel => 'Widget shows';

  @override
  String get widgetSourceHint =>
      'The widget updates when Pandoo opens or your lists change.';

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
}
