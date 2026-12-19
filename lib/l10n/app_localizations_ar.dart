// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'باندو';

  @override
  String get renameList => 'إعادة تسمية القائمة';

  @override
  String get listName => 'اسم القائمة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get rename => 'إعادة تسمية';

  @override
  String get delete => 'حذف';

  @override
  String get deleteList => 'حذف القائمة';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'هل أنت متأكد أنك تريد حذف \"$listTitle\"؟';
  }

  @override
  String get cleanCompleted => 'تنظيف العناصر المكتملة';

  @override
  String get cleanConfirmation => 'إزالة جميع العناصر المكتملة من هذه القائمة؟';

  @override
  String get clean => 'تنظيف';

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
  String get settings => 'الإعدادات';

  @override
  String get theme => 'المظهر';

  @override
  String get system => 'النظام';

  @override
  String get light => 'فاتح';

  @override
  String get dark => 'داكن';

  @override
  String get close => 'إغلاق';

  @override
  String get listExists => 'القائمة موجودة بالفعل';

  @override
  String listExistsMessage(Object name) {
    return 'القائمة \'$name\' موجودة بالفعل';
  }

  @override
  String get addNewList => 'إضافة قائمة جديدة...';

  @override
  String get addNewItem => 'إضافة عنصر جديد...';

  @override
  String get language => 'اللغة';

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
  String get importBackup => 'استيراد نسخة احتياطية';

  @override
  String get importPreviewTitle => 'استيراد نسخة احتياطية';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'تحتوي هذه النسخة الاحتياطية على $lists قوائم و$items عناصر.\n$newLists قوائم جديدة و$replacedLists موجودة بالفعل.\n$newItems عناصر جديدة و$replacedItems موجودة بالفعل.';
  }

  @override
  String get importReplaceHint =>
      'الاستبدال يحذف كل القوائم الحالية. يتم حفظ نسخة احتياطية أولاً.';

  @override
  String get importMerge => 'دمج';

  @override
  String get importReplace => 'استبدال الكل';

  @override
  String get importCompleteTitle => 'اكتمل الاستيراد';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'تم استيراد $lists قوائم و$items عناصر.';
  }

  @override
  String get importFailedTitle => 'فشل الاستيراد';

  @override
  String get importFailedMessage =>
      'تعذّر استيراد النسخة الاحتياطية. لم يتم تغيير قوائمك. حاول مرة أخرى.';

  @override
  String get importRestoreFailedMessage =>
      'فشل الاستيراد وتعذّرت استعادة قوائمك السابقة. استورد النسخة الاحتياطية التي حفظها Pandoo قبل هذا الاستيراد.';

  @override
  String get exportCalendar => 'تصدير التقويم';

  @override
  String get exportCsv => 'تصدير CSV';

  @override
  String get csvFailedMessage => 'تعذّرت كتابة الملف. حاول مرة أخرى.';

  @override
  String get csvShareFailedMessage => 'تعذّرت مشاركة الملف. حاول مرة أخرى.';

  @override
  String get encryptExport => 'تشفير النسخة الاحتياطية';

  @override
  String get encryptExportWarning =>
      'لا توجد طريقة لاستعادة عبارة المرور المفقودة. إذا نسيتها، فلن يمكن فتح النسخة الاحتياطية.';

  @override
  String get passphrase => 'عبارة المرور';

  @override
  String get confirmPassphrase => 'تأكيد عبارة المرور';

  @override
  String get passphraseMismatch => 'عبارتا المرور غير متطابقتين.';

  @override
  String get archive => 'أرشيف';

  @override
  String get archiveEmpty => 'لا توجد عناصر مؤرشفة';

  @override
  String get restore => 'استعادة';

  @override
  String get permanentDelete => 'حذف نهائي';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'هل تريد حذف \"$listTitle\" نهائيًا؟ لا يمكن التراجع عن ذلك.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'تم إكمال $completed من $total';
  }

  @override
  String get firstRunHeadline => 'مرحبًا بك في Pandoo';

  @override
  String get firstRunBody =>
      'تبقى قوائمك على هذا الجهاز. أنشئ قائمة أدناه، ثم ثبّتها أو أعد تسميتها أو احذفها من قائمتها.';

  @override
  String get firstRunCreateList => 'أنشئ قائمتك الأولى';

  @override
  String get firstRunSample => 'ابدأ بقائمة نموذجية';

  @override
  String get sampleListName => 'البقالة';

  @override
  String get sampleItemMilk => 'حليب';

  @override
  String get sampleItemEggs => 'بيض';

  @override
  String get sampleItemBread => 'خبز';

  @override
  String get firstRunSkip => 'تخطٍّ';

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
  String get noResultsTitle => 'لا توجد نتائج';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'تاريخ الاستحقاق';

  @override
  String get dueTime => 'وقت الاستحقاق';

  @override
  String get clearDueDate => 'مسح تاريخ الاستحقاق';

  @override
  String get sortByDueDate => 'الترتيب حسب تاريخ الاستحقاق';

  @override
  String get showArchived => 'إظهار المؤرشفة';

  @override
  String get accentGreen => 'أخضر';

  @override
  String get accentBlue => 'أزرق';

  @override
  String get accentPurple => 'بنفسجي';

  @override
  String get accentOrange => 'برتقالي';

  @override
  String get priority => 'الأولوية';

  @override
  String get priorityNone => 'لا شيء';

  @override
  String get priorityLow => 'منخفضة';

  @override
  String get priorityMedium => 'متوسطة';

  @override
  String get priorityHigh => 'عالية';

  @override
  String get sortByPriority => 'الترتيب حسب الأولوية';

  @override
  String get note => 'ملاحظة';

  @override
  String get searchIncludeNotes => 'البحث في الملاحظات';

  @override
  String get dragToReorder => 'اسحب لإعادة الترتيب';

  @override
  String get tags => 'الوسوم';

  @override
  String get addTagsHint => 'أضف وسومًا مفصولة بفواصل';

  @override
  String get noTagsYet => 'لا توجد وسوم بعد';

  @override
  String get notificationPermissionTitle => 'تشغيل تذكيرات تاريخ الاستحقاق';

  @override
  String get notificationPermissionMessage =>
      'يمكن أن يذكّرك Pandoo عند حلول موعد عنصر له وقت استحقاق. تبقى التذكيرات على هذا الجهاز.';

  @override
  String get notificationPermissionAction => 'تشغيل الإشعارات';

  @override
  String get agendaTitle => 'اليوم والقادم';

  @override
  String get todayTab => 'اليوم';

  @override
  String get upcomingTab => 'القادم';

  @override
  String get nothingDueToday => 'لا شيء مستحق اليوم';

  @override
  String get noUpcomingItems => 'لا توجد عناصر قادمة';

  @override
  String get quickAddTitle => 'إضافة سريعة';

  @override
  String get quickAddHint => 'مهمة، مثل غدًا 17:00';

  @override
  String get quickAddList => 'قائمة';

  @override
  String get quickAddNoDate => 'بلا تاريخ';

  @override
  String get quickAddSave => 'إضافة';

  @override
  String get customizeList => 'تخصيص القائمة';

  @override
  String get listIcon => 'أيقونة';

  @override
  String get listColor => 'لون';

  @override
  String get listDefault => 'افتراضي';

  @override
  String get save => 'حفظ';

  @override
  String get addSubtask => 'إضافة مهمة فرعية';

  @override
  String get completeSubtasksTitle => 'إكمال المهام الفرعية؟';

  @override
  String get completeSubtasksAll => 'إكمال المهام الفرعية';

  @override
  String get completeOnlyItem => 'هذا العنصر فقط';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ستُحذف $count مهام فرعية أيضًا.',
      one: 'ستُحذف مهمة فرعية واحدة أيضًا.',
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
  String get repeat => 'تكرار';

  @override
  String get repeatEvery => 'كل';

  @override
  String get repeatDaily => 'يومي';

  @override
  String get repeatWeekly => 'أسبوعي';

  @override
  String get repeatMonthly => 'شهري';

  @override
  String get repeatYearly => 'سنوي';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count أيام',
      one: 'كل يوم',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count أسابيع',
      one: 'كل أسبوع',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count أشهر',
      one: 'كل شهر',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count سنوات',
      one: 'كل سنة',
    );
    return '$_temp0';
  }
}
