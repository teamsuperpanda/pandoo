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
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'تنظیمات';

  @override
  String get theme => 'تم';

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
  String get firstRunHeadline => 'به Pandoo خوش آمدید';

  @override
  String get firstRunBody =>
      'فهرست‌های شما روی همین دستگاه می‌مانند. یکی را در پایین بسازید، سپس از منوی آن سنجاق کنید، تغییر نام دهید یا حذف کنید.';

  @override
  String get firstRunCreateList => 'اولین فهرست خود را بسازید';

  @override
  String get firstRunSample => 'با یک فهرست نمونه شروع کنید';

  @override
  String get sampleListName => 'خرید';

  @override
  String get sampleItemMilk => 'شیر';

  @override
  String get sampleItemEggs => 'تخم‌مرغ';

  @override
  String get sampleItemBread => 'نان';

  @override
  String get firstRunSkip => 'رد کردن';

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
  String get noResultsTitle => 'نتیجهای یافت نشد';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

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
  String get widgetSectionTitle => 'Home-screen widget';

  @override
  String get widgetSourceLabel => 'Widget shows';

  @override
  String get widgetSourceHint =>
      'The widget updates when Pandoo opens or your lists change.';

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
}
