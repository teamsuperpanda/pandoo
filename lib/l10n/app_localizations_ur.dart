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
      other: '$count آئٹمز',
      one: '1 آئٹم',
      zero: 'کوئی آئٹم نہیں',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'ترتیبات';

  @override
  String get theme => 'تھیم';

  @override
  String get toggleTheme => 'تھیم تبدیل کریں';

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
  String get nameCannotBeEmpty => 'نام خالی نہیں ہو سکتا';

  @override
  String get pin => 'پن کریں';

  @override
  String get unpin => 'پن ہٹائیں';

  @override
  String get animateAddButton => 'اینیمیشن';

  @override
  String get hapticFeedback => 'ہیپٹک رائے';

  @override
  String get searchItems => 'آئٹمز تلاش کریں...';

  @override
  String completedItemLabel(Object title) {
    return 'مکمل: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'نامکمل: $title';
  }

  @override
  String get reorderList => 'فہرست کی ترتیب بدلیں';

  @override
  String get pinnedList => 'پن شدہ فہرست';

  @override
  String get moreOptions => 'مزید اختیارات';

  @override
  String get pinnedBoundaryMessage =>
      'پن شدہ فہرستیں اوپر رہتی ہیں۔ پن کرنے یا ہٹانے کے لیے مینو استعمال کریں۔';

  @override
  String get about => 'تعارف';

  @override
  String versionLabel(Object version) {
    return 'ورژن $version';
  }

  @override
  String get builtBy => 'Team Super Panda کی طرف سے بنایا گیا';

  @override
  String get privacy => 'رازداری';

  @override
  String get privacyStatement =>
      'Pandoo سب کچھ آپ کے ڈیوائس پر رکھتا ہے۔ کوئی اکاؤنٹ، نیٹ ورک درخواست یا ٹیلی میٹری نہیں ہے۔ آپ کا ڈیٹا کبھی ڈیوائس سے باہر نہیں جاتا۔';

  @override
  String get thirdPartyLicenses => 'فریق ثالث کے لائسنس';

  @override
  String get sourceCode => 'سورس کوڈ';

  @override
  String get license => 'لائسنس';

  @override
  String get mitLicense => 'MIT لائسنس';

  @override
  String get settingsErrorTitle => 'ترتیب محفوظ نہیں ہو سکی';

  @override
  String get settingsErrorMessage => 'تبدیلی واپس کر دی گئی۔ دوبارہ کوشش کریں۔';

  @override
  String get undo => 'واپس لیں';

  @override
  String get itemDeleted => 'آئٹم حذف ہو گیا';

  @override
  String get completedItemsRemoved => 'مکمل شدہ آئٹمز ہٹا دیے گئے';

  @override
  String get listDeleted => 'فہرست حذف ہو گئی';

  @override
  String get storageErrorTitle => 'محفوظ نہیں ہو سکا';

  @override
  String get storageErrorMessage =>
      'تبدیلی محفوظ نہیں ہو سکی۔ دوبارہ کوشش کریں۔';

  @override
  String get startupErrorTitle => 'مقامی اسٹوریج نہیں کھل سکی';

  @override
  String get startupErrorMessage =>
      'آپ کا ڈیٹا اب بھی اسی ڈیوائس پر ہے۔ پہلے دوبارہ کوشش کریں۔ اگر دوبارہ کوشش کرنے پر مسلسل ناکامی ہو تو تشخیصات کاپی کریں یا آخری چارہ کے طور پر مقامی ڈیٹا ری سیٹ کریں۔';

  @override
  String get retry => 'دوبارہ کوشش کریں';

  @override
  String get copyDiagnostics => 'تشخیصات کاپی کریں';

  @override
  String get diagnosticsCopied => 'تشخیصات کاپی ہو گئیں';

  @override
  String get resetLocalData => 'مقامی ڈیٹا ری سیٹ کریں';

  @override
  String get resetConfirmTitle => 'مقامی ڈیٹا ری سیٹ کریں؟';

  @override
  String get resetConfirmMessage =>
      'یہ اس ڈیوائس کی ہر فہرست اور ہر ترتیب کو حذف کر دیتا ہے اور اسے واپس نہیں کیا جا سکتا۔ اگر آپ ڈیٹا کی بحالی میں مدد چاہتے ہیں تو پہلے تشخیصات کاپی کریں۔';

  @override
  String get nameTooLong => 'نام 80 حروف یا اس سے کم ہونا چاہیے';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آئٹمز نہیں پڑھے جا سکے',
      one: '1 آئٹم نہیں پڑھا جا سکا',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'پوری ڈیٹا فائل پڑھی نہیں جا سکی';

  @override
  String get exportRawData => 'خام ڈیٹا برآمد کریں';

  @override
  String rawDataSaved(String path) {
    return 'خام ڈیٹا $path میں محفوظ ہو گیا';
  }

  @override
  String get rawDataExportFailed =>
      'خام ڈیٹا محفوظ نہیں ہو سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get deepLinkNotFoundTitle => 'لنک نہیں کھل سکا';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\" کے نام سے کوئی فہرست نہیں';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'یہ آئٹم اب \"$name\" میں نہیں ہے';
  }

  @override
  String get deepLinkInvalid => 'یہ Pandoo لنک نہیں ہے';

  @override
  String get backup => 'بیک اپ';

  @override
  String get storageUsed => 'استعمال شدہ اسٹوریج';

  @override
  String get exportBackup => 'بیک اپ برآمد کریں';

  @override
  String get backupSavedTitle => 'بیک اپ محفوظ ہو گیا';

  @override
  String backupSavedMessage(Object path) {
    return '$path میں محفوظ کیا گیا';
  }

  @override
  String get backupFailedMessage =>
      'بیک اپ نہیں لکھا جا سکا۔ دوبارہ کوشش کریں۔';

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
  String get allArchivedTitle => 'تمام آئٹمز محفوظ ہیں';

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
  String get onboardingTitle1 => 'Pandoo میں خوش آمدید';

  @override
  String get onboardingBody1 =>
      'کاموں کی فہرستوں کے لیے مفت اور نجی ایپ۔ کوئی اکاؤنٹ نہیں اور کوئی کلاؤڈ نہیں۔';

  @override
  String get onboardingTitle2 => 'آپ کی فہرستیں اسی ڈیوائس پر رہتی ہیں';

  @override
  String get onboardingBody2 =>
      'سب کچھ مقامی طور پر محفوظ کیا جاتا ہے۔ جب چاہیں بیک اپ برآمد کریں۔';

  @override
  String get onboardingTitle3 => 'چیزیں تیزی سے تلاش کریں';

  @override
  String get onboardingBody3 =>
      'فہرستوں اور ٹیگز کے ساتھ ترتیب دیں۔ فہرست کو اوپر رکھنے کے لیے پن کریں۔';

  @override
  String get onboardingNext => 'اگلا';

  @override
  String get onboardingStart => 'شروع کریں';

  @override
  String get onboardingSample => 'نمونہ فہرست سے شروع کریں';

  @override
  String get onboardingSkip => 'چھوڑیں';

  @override
  String get onboardingSwipeHint => 'مزید دیکھنے کے لیے سوائپ کریں';

  @override
  String get sampleListName => 'گروسری';

  @override
  String get sampleItemMilk => 'دودھ';

  @override
  String get sampleItemEggs => 'انڈے';

  @override
  String get sampleItemBread => 'روٹی';

  @override
  String get sampleListAdded => 'نمونہ فہرست شامل کر دی گئی';

  @override
  String get emptyHomeTitle => 'ابھی کوئی فہرست نہیں';

  @override
  String get emptyHomeBody => 'شروع کرنے کے لیے ایک فہرست بنائیں۔';

  @override
  String get emptyHomeCta => 'فہرست بنائیں';

  @override
  String get emptyListTitle => 'ابھی یہاں کچھ نہیں';

  @override
  String get emptyListCta => 'آئٹم شامل کریں';

  @override
  String get noResultsTitle => 'کوئی نتیجہ نہیں';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\" سے کوئی آئٹم مطابقت نہیں رکھتا';
  }

  @override
  String get clearSearch => 'تلاش صاف کریں';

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
  String get widgetSectionTitle => 'ہوم اسکرین ویجیٹ';

  @override
  String get widgetSourceLabel => 'ویجیٹ دکھاتا ہے';

  @override
  String get widgetSourceHint =>
      'ویجیٹ Pandoo کھلنے یا آپ کی فہرستوں میں تبدیلی پر اپ ڈیٹ ہوتا ہے۔';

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

  @override
  String get whatsNew => 'کیا نیا ہے';

  @override
  String get copyLink => 'لنک کاپی کریں';

  @override
  String get linkCopied => 'لنک کاپی ہو گیا';

  @override
  String get linkCopyFailed => 'لنک کاپی نہیں ہو سکا';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
