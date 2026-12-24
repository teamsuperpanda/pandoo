// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'پاندو';

  @override
  String get renameList => 'تغییر نام لیست';

  @override
  String get listName => 'نام لیست';

  @override
  String get cancel => 'لغو';

  @override
  String get rename => 'تغییر نام';

  @override
  String get delete => 'حذف';

  @override
  String get deleteList => 'حذف لیست';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'آیا مطمئن هستید که می‌خواهید \"$listTitle\" را حذف کنید؟';
  }

  @override
  String get cleanCompleted => 'پاک کردن موارد تکمیل شده';

  @override
  String get cleanConfirmation => 'همه موارد تکمیل شده از این لیست حذف شوند؟';

  @override
  String get clean => 'پاک کردن';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد',
      one: '۱ مورد',
      zero: 'هیچ موردی نیست',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'تنظیمات';

  @override
  String get theme => 'تم';

  @override
  String get toggleTheme => 'تغییر تم';

  @override
  String get system => 'سیستم';

  @override
  String get light => 'روشن';

  @override
  String get dark => 'تاریک';

  @override
  String get close => 'بستن';

  @override
  String get listExists => 'لیست از قبل وجود دارد';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' از قبل وجود دارد';
  }

  @override
  String get addNewList => 'افزودن لیست جدید...';

  @override
  String get addNewItem => 'افزودن مورد جدید...';

  @override
  String get language => 'زبان';

  @override
  String get nameCannotBeEmpty => 'نام نمی‌تواند خالی باشد';

  @override
  String get pin => 'سنجاق کردن';

  @override
  String get unpin => 'برداشتن سنجاق';

  @override
  String get animateAddButton => 'انیمیشن';

  @override
  String get hapticFeedback => 'بازخورد لمسی';

  @override
  String get searchItems => 'جستجوی موارد...';

  @override
  String completedItemLabel(Object title) {
    return 'تکمیل‌شده: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'تکمیل‌نشده: $title';
  }

  @override
  String get reorderList => 'تغییر ترتیب فهرست';

  @override
  String get pinnedList => 'فهرست سنجاق‌شده';

  @override
  String get moreOptions => 'گزینه‌های بیشتر';

  @override
  String get pinnedBoundaryMessage =>
      'فهرست‌های سنجاق‌شده در بالا می‌مانند. برای سنجاق کردن یا برداشتن سنجاق از منو استفاده کنید.';

  @override
  String get about => 'درباره';

  @override
  String versionLabel(Object version) {
    return 'نسخه $version';
  }

  @override
  String get builtBy => 'ساخته‌شده توسط Team Super Panda';

  @override
  String get privacy => 'حریم خصوصی';

  @override
  String get privacyStatement =>
      'Pandoo همه چیز را روی دستگاه شما ذخیره می‌کند. هیچ حساب کاربری، درخواست شبکه یا ردیابی وجود ندارد. داده‌های شما هرگز از دستگاه خارج نمی‌شود.';

  @override
  String get thirdPartyLicenses => 'مجوزهای شخص ثالث';

  @override
  String get sourceCode => 'کد منبع';

  @override
  String get license => 'مجوز';

  @override
  String get mitLicense => 'مجوز MIT';

  @override
  String get settingsErrorTitle => 'تنظیم ذخیره نشد';

  @override
  String get settingsErrorMessage => 'تغییر برگردانده شد. دوباره تلاش کنید.';

  @override
  String get undo => 'واگرد';

  @override
  String get itemDeleted => 'مورد حذف شد';

  @override
  String get completedItemsRemoved => 'موارد تکمیل‌شده حذف شدند';

  @override
  String get listDeleted => 'فهرست حذف شد';

  @override
  String get storageErrorTitle => 'ذخیره نشد';

  @override
  String get storageErrorMessage => 'تغییر ذخیره نشد. دوباره تلاش کنید.';

  @override
  String get startupErrorTitle => 'ذخیره‌سازی محلی باز نشد';

  @override
  String get startupErrorMessage =>
      'داده‌های شما هنوز روی این دستگاه است. ابتدا دوباره تلاش کنید. اگر تلاش دوباره ادامه یافت، تشخیص‌ها را کپی کنید یا به‌عنوان آخرین راه، داده‌های محلی را بازنشانی کنید.';

  @override
  String get retry => 'تلاش دوباره';

  @override
  String get copyDiagnostics => 'کپی تشخیص‌ها';

  @override
  String get diagnosticsCopied => 'تشخیص‌ها کپی شدند';

  @override
  String get resetLocalData => 'بازنشانی داده‌های محلی';

  @override
  String get resetConfirmTitle => 'داده‌های محلی بازنشانی شوند؟';

  @override
  String get resetConfirmMessage =>
      'این کار همه فهرست‌ها و تنظیمات این دستگاه را حذف می‌کند و قابل بازگشت نیست. اگر کمک برای بازیابی داده‌ها می‌خواهید، ابتدا تشخیص‌ها را کپی کنید.';

  @override
  String get nameTooLong => 'نام باید ۸۰ نویسه یا کمتر باشد';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'خواندن $count مورد ممکن نشد',
      one: 'خواندن ۱ مورد ممکن نشد',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'کل فایل داده خوانده نشد';

  @override
  String get exportRawData => 'خروجی داده‌های خام';

  @override
  String rawDataSaved(String path) {
    return 'داده‌های خام در $path ذخیره شد';
  }

  @override
  String get rawDataExportFailed =>
      'ذخیره داده‌های خام ممکن نشد. دوباره تلاش کنید.';

  @override
  String get deepLinkNotFoundTitle => 'پیوند باز نشد';

  @override
  String deepLinkListNotFound(Object name) {
    return 'فهرستی با نام \"$name\" وجود ندارد';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'این مورد دیگر در \"$name\" نیست';
  }

  @override
  String get deepLinkInvalid => 'این پیوند Pandoo نیست';

  @override
  String get backup => 'پشتیبان‌گیری';

  @override
  String get storageUsed => 'فضای ذخیره‌سازی استفاده‌شده';

  @override
  String get exportBackup => 'خروجی نسخه پشتیبان';

  @override
  String get backupSavedTitle => 'نسخه پشتیبان ذخیره شد';

  @override
  String backupSavedMessage(Object path) {
    return 'در $path ذخیره شد';
  }

  @override
  String get backupFailedMessage =>
      'نوشتن نسخه پشتیبان ممکن نشد. دوباره تلاش کنید.';

  @override
  String get importBackup => 'وارد کردن نسخه پشتیبان';

  @override
  String get importPreviewTitle => 'وارد کردن نسخه پشتیبان';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'این نسخه پشتیبان $lists فهرست و $items مورد دارد.\n$newLists فهرست جدید است و $replacedLists از قبل وجود دارد.\n$newItems مورد جدید است و $replacedItems از قبل وجود دارد.';
  }

  @override
  String get importReplaceHint =>
      'جایگزینی همه فهرست‌های فعلی را حذف می‌کند. ابتدا یک نسخه پشتیبان ذخیره می‌شود.';

  @override
  String get importMerge => 'ادغام';

  @override
  String get importReplace => 'جایگزینی همه';

  @override
  String get importCompleteTitle => 'وارد کردن کامل شد';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists فهرست و $items مورد وارد شد.';
  }

  @override
  String get importFailedTitle => 'وارد کردن ناموفق بود';

  @override
  String get importFailedMessage =>
      'پشتیبانگیری وارد نشد. فهرستهای شما تغییر نکردهاند. دوباره تلاش کنید.';

  @override
  String get importRestoreFailedMessage =>
      'وارد کردن ناموفق بود و فهرستهای قبلی شما بازیابی نشدند. پشتیبانی را که Pandoo پیش از این وارد کردن ذخیره کرده بود وارد کنید.';

  @override
  String get exportCalendar => 'خروجی تقویم';

  @override
  String get exportCsv => 'خروجی CSV';

  @override
  String get csvFailedMessage => 'نوشتن فایل ممکن نشد. دوباره تلاش کنید.';

  @override
  String get csvShareFailedMessage =>
      'اشتراک‌گذاری فایل ممکن نشد. دوباره تلاش کنید.';

  @override
  String get encryptExport => 'رمزگذاری نسخه پشتیبان';

  @override
  String get encryptExportWarning =>
      'راهی برای بازیابی عبارت عبور ازدست‌رفته وجود ندارد. اگر آن را فراموش کنید، نسخه پشتیبان باز نمی‌شود.';

  @override
  String get passphrase => 'عبارت عبور';

  @override
  String get confirmPassphrase => 'تأیید عبارت عبور';

  @override
  String get passphraseMismatch => 'عبارت‌های عبور یکسان نیستند.';

  @override
  String get archive => 'بایگانی';

  @override
  String get archiveEmpty => 'هیچ مورد بایگانی‌شده‌ای وجود ندارد';

  @override
  String get allArchivedTitle => 'همه موارد بایگانیشدهاند';

  @override
  String get restore => 'بازیابی';

  @override
  String get permanentDelete => 'حذف دائمی';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" برای همیشه حذف شود؟ این کار قابل بازگشت نیست.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed از $total تکمیل شده';
  }

  @override
  String get onboardingTitle1 => 'به Pandoo خوش آمدید';

  @override
  String get onboardingBody1 =>
      'یک برنامه رایگان و خصوصی برای فهرست کارها. بدون حساب و بدون ابر.';

  @override
  String get onboardingTitle2 => 'فهرست‌های شما روی همین دستگاه می‌مانند';

  @override
  String get onboardingBody2 =>
      'همه چیز به صورت محلی ذخیره می‌شود. هر زمان که خواستید نسخه پشتیبان صادر کنید.';

  @override
  String get onboardingTitle3 => 'چیزها را سریع پیدا کنید';

  @override
  String get onboardingBody3 =>
      'با فهرست‌ها و برچسب‌ها سازماندهی کنید. یک فهرست را سنجاق کنید تا بالا بماند.';

  @override
  String get onboardingNext => 'بعدی';

  @override
  String get onboardingStart => 'شروع کنید';

  @override
  String get onboardingSample => 'با یک فهرست نمونه شروع کنید';

  @override
  String get onboardingSkip => 'رد کردن';

  @override
  String get onboardingSwipeHint => 'برای دیدن موارد بیشتر بکشید';

  @override
  String get sampleListName => 'خرید';

  @override
  String get sampleItemMilk => 'شیر';

  @override
  String get sampleItemEggs => 'تخم‌مرغ';

  @override
  String get sampleItemBread => 'نان';

  @override
  String get sampleListAdded => 'فهرست نمونه اضافه شد';

  @override
  String get emptyHomeTitle => 'هنوز فهرستی وجود ندارد';

  @override
  String get emptyHomeBody => 'برای شروع یک فهرست بسازید.';

  @override
  String get emptyHomeCta => 'ساختن فهرست';

  @override
  String get emptyListTitle => 'هنوز چیزی اینجا نیست';

  @override
  String get emptyListCta => 'افزودن مورد';

  @override
  String get noResultsTitle => 'نتیجهای یافت نشد';

  @override
  String noResultsMessage(Object query) {
    return 'هیچ موردی با \"$query\" مطابقت ندارد';
  }

  @override
  String get clearSearch => 'پاک کردن جستجو';

  @override
  String get dueDate => 'تاریخ سررسید';

  @override
  String get dueTime => 'زمان سررسید';

  @override
  String get clearDueDate => 'پاک کردن تاریخ سررسید';

  @override
  String get sortByDueDate => 'مرتب‌سازی بر اساس تاریخ سررسید';

  @override
  String get showArchived => 'نمایش بایگانیشدهها';

  @override
  String get accentGreen => 'سبز';

  @override
  String get accentBlue => 'آبی';

  @override
  String get accentPurple => 'بنفش';

  @override
  String get accentOrange => 'نارنجی';

  @override
  String get priority => 'اولویت';

  @override
  String get priorityNone => 'هیچ‌کدام';

  @override
  String get priorityLow => 'کم';

  @override
  String get priorityMedium => 'متوسط';

  @override
  String get priorityHigh => 'زیاد';

  @override
  String get sortByPriority => 'مرتب‌سازی بر اساس اولویت';

  @override
  String get note => 'یادداشت';

  @override
  String get searchIncludeNotes => 'جستجو در یادداشت‌ها';

  @override
  String get dragToReorder => 'برای مرتب‌سازی بکشید';

  @override
  String get tags => 'برچسب‌ها';

  @override
  String get addTagsHint => 'برچسب‌ها را با ویرگول جدا کنید و اضافه کنید';

  @override
  String get noTagsYet => 'هنوز برچسبی وجود ندارد';

  @override
  String get notificationPermissionTitle => 'روشن کردن یادآورهای سررسید';

  @override
  String get notificationPermissionMessage =>
      'Pandoo می‌تواند وقتی زمان یک مورد با ساعت فرامی‌رسد به شما یادآوری کند. یادآورها روی این دستگاه می‌مانند.';

  @override
  String get notificationPermissionAction => 'روشن کردن اعلان‌ها';

  @override
  String get agendaTitle => 'امروز و آینده';

  @override
  String get todayTab => 'امروز';

  @override
  String get upcomingTab => 'آینده';

  @override
  String get nothingDueToday => 'امروز چیزی سررسید نیست';

  @override
  String get noUpcomingItems => 'موردی برای آینده نیست';

  @override
  String get quickAddTitle => 'افزودن سریع';

  @override
  String get quickAddHint => 'کار، مثلاً فردا ۱۷:۰۰';

  @override
  String get quickAddList => 'فهرست';

  @override
  String get quickAddNoDate => 'بدون تاریخ';

  @override
  String get quickAddSave => 'افزودن';

  @override
  String get customizeList => 'سفارشی‌سازی فهرست';

  @override
  String get listIcon => 'نماد';

  @override
  String get listColor => 'رنگ';

  @override
  String get listDefault => 'پیش‌فرض';

  @override
  String get save => 'ذخیره';

  @override
  String get addSubtask => 'افزودن زیرکار';

  @override
  String get completeSubtasksTitle => 'زیرکارها تکمیل شوند؟';

  @override
  String get completeSubtasksAll => 'تکمیل زیرکارها';

  @override
  String get completeOnlyItem => 'فقط این مورد';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count زیرکار هم حذف می‌شوند.',
      one: '۱ زیرکار هم حذف می‌شود.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'ویجت صفحه اصلی';

  @override
  String get widgetSourceLabel => 'ویجت نشان می‌دهد';

  @override
  String get widgetSourceHint =>
      'ویجت هنگام باز شدن Pandoo یا تغییر فهرست‌های شما به‌روزرسانی می‌شود.';

  @override
  String get repeat => 'تکرار';

  @override
  String get repeatEvery => 'هر';

  @override
  String get repeatDaily => 'روزانه';

  @override
  String get repeatWeekly => 'هفتگی';

  @override
  String get repeatMonthly => 'ماهانه';

  @override
  String get repeatYearly => 'سالانه';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'هر $count روز',
      one: 'هر روز',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'هر $count هفته',
      one: 'هر هفته',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'هر $count ماه',
      one: 'هر ماه',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'هر $count سال',
      one: 'هر سال',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'تازه‌ها';

  @override
  String get copyLink => 'کپی پیوند';

  @override
  String get linkCopied => 'پیوند کپی شد';

  @override
  String get linkCopyFailed => 'پیوند کپی نشد';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
