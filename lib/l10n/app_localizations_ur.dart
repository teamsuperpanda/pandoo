// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'پاندو';

  @override
  String get renameList => 'فہرست کا نام تبدیل کریں';

  @override
  String get listName => 'فہرست کا نام';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get rename => 'نام تبدیل کریں';

  @override
  String get delete => 'حذف کریں';

  @override
  String get deleteList => 'فہرست حذف کریں';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'کیا آپ واقعی \"$listTitle\" کو حذف کرنا چاہتے ہیں؟';
  }

  @override
  String get cleanCompleted => 'مکمل شدہ آئٹمز صاف کریں';

  @override
  String get cleanConfirmation => 'اس فہرست سے تمام مکمل شدہ آئٹمز کو ہٹا دیں؟';

  @override
  String get clean => 'صاف کریں';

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
  String get settings => 'ترتیبات';

  @override
  String get theme => 'تھیم';

  @override
  String get system => 'سسٹم';

  @override
  String get light => 'روشن';

  @override
  String get dark => 'تاریک';

  @override
  String get close => 'بند کریں';

  @override
  String get listExists => 'فہرست پہلے سے موجود ہے';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' پہلے سے موجود ہے';
  }

  @override
  String get addNewList => 'نئی فہرست شامل کریں...';

  @override
  String get addNewItem => 'نیا آئٹم شامل کریں...';

  @override
  String get language => 'زبان';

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
  String get importBackup => 'بیک اپ درآمد کریں';

  @override
  String get importPreviewTitle => 'بیک اپ درآمد کریں';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'اس بیک اپ میں $lists فہرستیں اور $items آئٹمز ہیں۔\n$newLists فہرستیں نئی ہیں اور $replacedLists پہلے سے موجود ہیں۔\n$newItems آئٹمز نئے ہیں اور $replacedItems پہلے سے موجود ہیں۔';
  }

  @override
  String get importReplaceHint =>
      'تبدیل کرنا تمام موجودہ فہرستیں حذف کر دیتا ہے۔ پہلے ایک بیک اپ محفوظ کیا جاتا ہے۔';

  @override
  String get importMerge => 'ضم کریں';

  @override
  String get importReplace => 'سب تبدیل کریں';

  @override
  String get importCompleteTitle => 'درآمد مکمل';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists فہرستیں اور $items آئٹمز درآمد کیے گئے۔';
  }

  @override
  String get importFailedTitle => 'درآمد ناکام';

  @override
  String get importFailedMessage =>
      'بیک اپ درآمد نہیں ہو سکا۔ آپ کی فہرستیں تبدیل نہیں ہوئیں۔ دوبارہ کوشش کریں۔';

  @override
  String get importRestoreFailedMessage =>
      'درآمد ناکام ہو گئی اور آپ کی پچھلی فہرستیں بحال نہیں ہو سکیں۔ وہ بیک اپ درآمد کریں جو Pandoo نے اس درآمد سے پہلے محفوظ کیا تھا۔';

  @override
  String get exportCalendar => 'کیلنڈر برآمد کریں';

  @override
  String get exportCsv => 'CSV برآمد کریں';

  @override
  String get csvFailedMessage => 'فائل لکھی نہیں جا سکی۔ دوبارہ کوشش کریں۔';

  @override
  String get csvShareFailedMessage =>
      'فائل شیئر نہیں کی جا سکی۔ دوبارہ کوشش کریں۔';

  @override
  String get encryptExport => 'بیک اپ کو خفیف کریں';

  @override
  String get encryptExportWarning =>
      'گمشدہ پاس فریز کو بحال کرنے کا کوئی طریقہ نہیں ہے۔ اگر آپ اسے بھول جائیں تو بیک اپ نہیں کھل سکے گا۔';

  @override
  String get passphrase => 'پاس فریز';

  @override
  String get confirmPassphrase => 'پاس فریز کی تصدیق کریں';

  @override
  String get passphraseMismatch => 'پاس فریز میل نہیں کھاتے۔';

  @override
  String get archive => 'محفوظ شدہ';

  @override
  String get archiveEmpty => 'کوئی محفوظ شدہ آئٹم نہیں';

  @override
  String get restore => 'بحال کریں';

  @override
  String get permanentDelete => 'مستقل طور پر حذف کریں';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" کو مستقل طور پر حذف کریں؟ اسے واپس نہیں کیا جا سکتا۔';
  }

  @override
  String listProgress(int completed, int total) {
    return '$total میں سے $completed مکمل';
  }

  @override
  String get firstRunHeadline => 'Pandoo میں خوش آمدید';

  @override
  String get firstRunBody =>
      'آپ کی فہرستیں اسی ڈیوائس پر رہتی ہیں۔ نیچے ایک بنائیں، پھر اس کے مینو سے پن کریں، نام بدلیں یا حذف کریں۔';

  @override
  String get firstRunCreateList => 'اپنی پہلی فہرست بنائیں';

  @override
  String get firstRunSample => 'نمونہ فہرست سے شروع کریں';

  @override
  String get sampleListName => 'گروسری';

  @override
  String get sampleItemMilk => 'دودھ';

  @override
  String get sampleItemEggs => 'انڈے';

  @override
  String get sampleItemBread => 'روٹی';

  @override
  String get firstRunSkip => 'چھوڑیں';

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
  String get noResultsTitle => 'کوئی نتیجہ نہیں';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'آخری تاریخ';

  @override
  String get dueTime => 'آخری وقت';

  @override
  String get clearDueDate => 'آخری تاریخ صاف کریں';

  @override
  String get sortByDueDate => 'آخری تاریخ کے مطابق ترتیب دیں';

  @override
  String get showArchived => 'محفوظ شدہ دکھائیں';

  @override
  String get accentGreen => 'سبز';

  @override
  String get accentBlue => 'نیلا';

  @override
  String get accentPurple => 'جامنی';

  @override
  String get accentOrange => 'نارنجی';

  @override
  String get priority => 'ترجیح';

  @override
  String get priorityNone => 'کوئی نہیں';

  @override
  String get priorityLow => 'کم';

  @override
  String get priorityMedium => 'درمیانہ';

  @override
  String get priorityHigh => 'زیادہ';

  @override
  String get sortByPriority => 'ترجیح کے مطابق ترتیب دیں';

  @override
  String get note => 'نوٹ';

  @override
  String get searchIncludeNotes => 'نوٹس میں تلاش کریں';

  @override
  String get dragToReorder => 'ترتیب بدلنے کے لیے گھسیٹیں';

  @override
  String get tags => 'ٹیگز';

  @override
  String get addTagsHint => 'ٹیگز کو کوما سے الگ کر کے شامل کریں';

  @override
  String get noTagsYet => 'ابھی کوئی ٹیگ نہیں';

  @override
  String get notificationPermissionTitle => 'آخری تاریخ کی یاد دہانیاں آن کریں';

  @override
  String get notificationPermissionMessage =>
      'Pandoo آپ کو یاد دلا سکتا ہے جب وقت والے کسی آئٹم کا وقت آ جائے۔ یاد دہانیاں اسی ڈیوائس پر رہتی ہیں۔';

  @override
  String get notificationPermissionAction => 'اطلاعات آن کریں';

  @override
  String get agendaTitle => 'آج اور آنے والے';

  @override
  String get todayTab => 'آج';

  @override
  String get upcomingTab => 'آنے والے';

  @override
  String get nothingDueToday => 'آج کچھ باقی نہیں';

  @override
  String get noUpcomingItems => 'کوئی آنے والی اشیاء نہیں';

  @override
  String get quickAddTitle => 'فوری شامل کریں';

  @override
  String get quickAddHint => 'کام، مثلاً کل 17:00';

  @override
  String get quickAddList => 'فہرست';

  @override
  String get quickAddNoDate => 'کوئی تاریخ نہیں';

  @override
  String get quickAddSave => 'شامل کریں';

  @override
  String get customizeList => 'فہرست کو حسب ضرورت بنائیں';

  @override
  String get listIcon => 'آئیکن';

  @override
  String get listColor => 'رنگ';

  @override
  String get listDefault => 'ڈیفالٹ';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get addSubtask => 'ذیلی کام شامل کریں';

  @override
  String get completeSubtasksTitle => 'ذیلی کام مکمل کریں؟';

  @override
  String get completeSubtasksAll => 'ذیلی کام مکمل کریں';

  @override
  String get completeOnlyItem => 'صرف یہ آئٹم';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ذیلی کام بھی حذف ہو جائیں گے۔',
      one: '1 ذیلی کام بھی حذف ہو جائے گا۔',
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
  String get repeat => 'دہرائیں';

  @override
  String get repeatEvery => 'ہر';

  @override
  String get repeatDaily => 'روزانہ';

  @override
  String get repeatWeekly => 'ہفتہ وار';

  @override
  String get repeatMonthly => 'ماہانہ';

  @override
  String get repeatYearly => 'سالانہ';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ہر $count دن',
      one: 'ہر دن',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ہر $count ہفتے',
      one: 'ہر ہفتہ',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ہر $count مہینے',
      one: 'ہر مہینہ',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ہر $count سال',
      one: 'ہر سال',
    );
    return '$_temp0';
  }
}
