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
      other: '$count عناصر',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'الإعدادات';

  @override
  String get theme => 'المظهر';

  @override
  String get toggleTheme => 'تبديل المظهر';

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
  String get nameCannotBeEmpty => 'لا يمكن أن يكون الاسم فارغًا';

  @override
  String get pin => 'تثبيت';

  @override
  String get unpin => 'إلغاء التثبيت';

  @override
  String get animateAddButton => 'الحركة';

  @override
  String get hapticFeedback => 'استجابة لمسية';

  @override
  String get searchItems => 'ابحث في العناصر...';

  @override
  String completedItemLabel(Object title) {
    return 'مكتمل: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'غير مكتمل: $title';
  }

  @override
  String get reorderList => 'إعادة ترتيب القائمة';

  @override
  String get pinnedList => 'قائمة مثبّتة';

  @override
  String get moreOptions => 'المزيد من الخيارات';

  @override
  String get pinnedBoundaryMessage =>
      'تبقى القوائم المثبّتة في الأعلى. استخدم القائمة لتثبيت أو إلغاء التثبيت.';

  @override
  String get about => 'حول';

  @override
  String versionLabel(Object version) {
    return 'الإصدار $version';
  }

  @override
  String get builtBy => 'من إنشاء Team Super Panda';

  @override
  String get privacy => 'الخصوصية';

  @override
  String get privacyStatement =>
      'يخزّن Pandoo كل شيء على جهازك. لا توجد حسابات ولا طلبات شبكة ولا تتبّع. بياناتك لا تغادر الجهاز أبدًا.';

  @override
  String get thirdPartyLicenses => 'تراخيص الطرف الثالث';

  @override
  String get sourceCode => 'الكود المصدري';

  @override
  String get license => 'الترخيص';

  @override
  String get mitLicense => 'ترخيص MIT';

  @override
  String get settingsErrorTitle => 'تعذّر حفظ الإعداد';

  @override
  String get settingsErrorMessage => 'تم التراجع عن التغيير. حاول مرة أخرى.';

  @override
  String get undo => 'تراجع';

  @override
  String get itemDeleted => 'تم حذف العنصر';

  @override
  String get completedItemsRemoved => 'تمت إزالة العناصر المكتملة';

  @override
  String get listDeleted => 'تم حذف القائمة';

  @override
  String get storageErrorTitle => 'تعذّر الحفظ';

  @override
  String get storageErrorMessage => 'تعذّر حفظ التغيير. حاول مرة أخرى.';

  @override
  String get startupErrorTitle => 'تعذّر فتح التخزين المحلي';

  @override
  String get startupErrorMessage =>
      'بياناتك لا تزال على هذا الجهاز. أعد المحاولة أولًا. إذا استمر فشل إعادة المحاولة، انسخ التشخيصات أو أعد تعيين البيانات المحلية كملاذ أخير.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get copyDiagnostics => 'نسخ التشخيصات';

  @override
  String get diagnosticsCopied => 'تم نسخ التشخيصات';

  @override
  String get resetLocalData => 'إعادة تعيين البيانات المحلية';

  @override
  String get resetConfirmTitle => 'إعادة تعيين البيانات المحلية؟';

  @override
  String get resetConfirmMessage =>
      'سيؤدي هذا إلى حذف كل قائمة وإعداد على هذا الجهاز ولا يمكن التراجع عنه. انسخ التشخيصات أولًا إذا أردت المساعدة في استعادة البيانات.';

  @override
  String get nameTooLong => 'يجب أن يكون الاسم 80 حرفًا أو أقل';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تعذّرت قراءة $count عناصر',
      one: 'تعذّرت قراءة عنصر واحد',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'تعذّرت قراءة ملف البيانات بأكمله';

  @override
  String get exportRawData => 'تصدير البيانات الخام';

  @override
  String rawDataSaved(String path) {
    return 'تم حفظ البيانات الخام في $path';
  }

  @override
  String get rawDataExportFailed => 'تعذّر حفظ البيانات الخام. حاول مرة أخرى.';

  @override
  String get deepLinkNotFoundTitle => 'تعذّر فتح الرابط';

  @override
  String deepLinkListNotFound(Object name) {
    return 'لا توجد قائمة باسم \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'هذا العنصر لم يعد موجودًا في \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'هذا ليس رابط Pandoo';

  @override
  String get backup => 'نسخة احتياطية';

  @override
  String get storageUsed => 'التخزين المستخدم';

  @override
  String get exportBackup => 'تصدير النسخة الاحتياطية';

  @override
  String get backupSavedTitle => 'تم حفظ النسخة الاحتياطية';

  @override
  String backupSavedMessage(Object path) {
    return 'تم الحفظ في $path';
  }

  @override
  String get backupFailedMessage =>
      'تعذّرت كتابة النسخة الاحتياطية. حاول مرة أخرى.';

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
  String get allArchivedTitle => 'كل العناصر مؤرشفة';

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
  String get onboardingTitle1 => 'مرحبًا بك في Pandoo';

  @override
  String get onboardingBody1 =>
      'تطبيق قوائم مهام مجاني وخاص. بدون حساب وبدون سحابة.';

  @override
  String get onboardingTitle2 => 'تبقى قوائمك على هذا الجهاز';

  @override
  String get onboardingBody2 =>
      'يتم تخزين كل شيء محليًا. صدّر نسخة احتياطية في أي وقت.';

  @override
  String get onboardingTitle3 => 'اعثر على الأشياء بسرعة';

  @override
  String get onboardingBody3 =>
      'نظّم باستخدام القوائم والوسوم. ثبّت قائمة لتبقى في الأعلى.';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingStart => 'ابدأ الآن';

  @override
  String get onboardingSample => 'ابدأ بقائمة نموذجية';

  @override
  String get onboardingSkip => 'تخطٍّ';

  @override
  String get onboardingSwipeHint => 'اسحب لرؤية المزيد';

  @override
  String get sampleListName => 'البقالة';

  @override
  String get sampleItemMilk => 'حليب';

  @override
  String get sampleItemEggs => 'بيض';

  @override
  String get sampleItemBread => 'خبز';

  @override
  String get sampleListAdded => 'تمت إضافة القائمة النموذجية';

  @override
  String get emptyHomeTitle => 'لا توجد قوائم بعد';

  @override
  String get emptyHomeBody => 'أنشئ قائمة للبدء.';

  @override
  String get emptyHomeCta => 'أنشئ قائمة';

  @override
  String get emptyListTitle => 'لا يوجد شيء هنا بعد';

  @override
  String get emptyListCta => 'أضف عنصرًا';

  @override
  String get noResultsTitle => 'لا توجد نتائج';

  @override
  String noResultsMessage(Object query) {
    return 'لا توجد عناصر تطابق \"$query\"';
  }

  @override
  String get clearSearch => 'مسح البحث';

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
  String get widgetSectionTitle => 'أداة الشاشة الرئيسية';

  @override
  String get widgetSourceLabel => 'تعرض الأداة';

  @override
  String get widgetSourceHint =>
      'تتحدّث الأداة عند فتح Pandoo أو عند تغيير قوائمك.';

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

  @override
  String get whatsNew => 'ما الجديد';

  @override
  String get copyLink => 'نسخ الرابط';

  @override
  String get linkCopied => 'تم نسخ الرابط';

  @override
  String get linkCopyFailed => 'تعذّر نسخ الرابط';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
