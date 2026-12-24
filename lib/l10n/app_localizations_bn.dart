// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'পান্ডু';

  @override
  String get renameList => 'তালিকার নাম পরিবর্তন করুন';

  @override
  String get listName => 'তালিকার নাম';

  @override
  String get cancel => 'বাতিল';

  @override
  String get rename => 'নাম পরিবর্তন';

  @override
  String get delete => 'মুছুন';

  @override
  String get deleteList => 'তালিকা মুছুন';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'আপনি কি নিশ্চিত যে আপনি \"$listTitle\" মুছতে চান?';
  }

  @override
  String get cleanCompleted => 'সম্পন্ন আইটেমগুলি পরিষ্কার করুন';

  @override
  String get cleanConfirmation => 'এই তালিকা থেকে সমস্ত সম্পন্ন আইটেম সরাবেন?';

  @override
  String get clean => 'পরিষ্কার';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম',
      one: '1টি আইটেম',
      zero: 'কোনো আইটেম নেই',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'সেটিংস';

  @override
  String get theme => 'থিম';

  @override
  String get toggleTheme => 'থিম পরিবর্তন';

  @override
  String get system => 'সিস্টেম';

  @override
  String get light => 'লাইট';

  @override
  String get dark => 'ডার্ক';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get listExists => 'তালিকা ইতিমধ্যে বিদ্যমান';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' ইতিমধ্যে বিদ্যমান';
  }

  @override
  String get addNewList => 'নতুন তালিকা যোগ করুন...';

  @override
  String get addNewItem => 'নতুন আইটেম যোগ করুন...';

  @override
  String get language => 'ভাষা';

  @override
  String get nameCannotBeEmpty => 'নাম খালি হতে পারে না';

  @override
  String get pin => 'পিন করুন';

  @override
  String get unpin => 'পিন সরান';

  @override
  String get animateAddButton => 'অ্যানিমেশন';

  @override
  String get hapticFeedback => 'হ্যাপটিক ফিডব্যাক';

  @override
  String get searchItems => 'আইটেম খুঁজুন...';

  @override
  String completedItemLabel(Object title) {
    return 'সম্পন্ন: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'অসম্পন্ন: $title';
  }

  @override
  String get reorderList => 'তালিকার ক্রম পরিবর্তন করুন';

  @override
  String get pinnedList => 'পিন করা তালিকা';

  @override
  String get moreOptions => 'আরও বিকল্প';

  @override
  String get pinnedBoundaryMessage =>
      'পিন করা তালিকাগুলি সবার উপরে থাকে। পিন বা আনপিন করতে মেনু ব্যবহার করুন।';

  @override
  String get about => 'সম্পর্কে';

  @override
  String versionLabel(Object version) {
    return 'সংস্করণ $version';
  }

  @override
  String get builtBy => 'Team Super Panda দ্বারা নির্মিত';

  @override
  String get privacy => 'গোপনীয়তা';

  @override
  String get privacyStatement =>
      'Pandoo সবকিছু আপনার ডিভাইসেই সংরক্ষণ করে। কোনো অ্যাকাউন্ট নেই, কোনো নেটওয়ার্ক অনুরোধ নেই এবং কোনো টেলিমেট্রি নেই। আপনার ডেটা কখনও ডিভাইস ছেড়ে যায় না।';

  @override
  String get thirdPartyLicenses => 'তৃতীয় পক্ষের লাইসেন্স';

  @override
  String get sourceCode => 'সোর্স কোড';

  @override
  String get license => 'লাইসেন্স';

  @override
  String get mitLicense => 'MIT লাইসেন্স';

  @override
  String get settingsErrorTitle => 'সেটিং সংরক্ষণ করা যায়নি';

  @override
  String get settingsErrorMessage =>
      'পরিবর্তনটি ফিরিয়ে দেওয়া হয়েছে। আবার চেষ্টা করুন।';

  @override
  String get undo => 'পূর্বাবস্থায় ফেরান';

  @override
  String get itemDeleted => 'আইটেম মুছে ফেলা হয়েছে';

  @override
  String get completedItemsRemoved => 'সম্পন্ন আইটেমগুলি সরানো হয়েছে';

  @override
  String get listDeleted => 'তালিকা মুছে ফেলা হয়েছে';

  @override
  String get storageErrorTitle => 'সংরক্ষণ করা যায়নি';

  @override
  String get storageErrorMessage =>
      'পরিবর্তনটি সংরক্ষণ করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get startupErrorTitle => 'স্থানীয় স্টোরেজ খোলা যায়নি';

  @override
  String get startupErrorMessage =>
      'আপনার ডেটা এখনও এই ডিভাইসেই আছে। আগে আবার চেষ্টা করুন। চেষ্টা করে করে যদি বারবার ব্যর্থ হয়, তবে শেষ উপায় হিসেবে ডায়াগনস্টিকস কপি করুন বা স্থানীয় ডেটা রিসেট করুন।';

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String get copyDiagnostics => 'ডায়াগনস্টিকস কপি করুন';

  @override
  String get diagnosticsCopied => 'ডায়াগনস্টিকস কপি করা হয়েছে';

  @override
  String get resetLocalData => 'স্থানীয় ডেটা রিসেট করুন';

  @override
  String get resetConfirmTitle => 'স্থানীয় ডেটা রিসেট করবেন?';

  @override
  String get resetConfirmMessage =>
      'এটি এই ডিভাইসের প্রতিটি তালিকা ও সেটিং মুছে ফেলবে এবং ফিরিয়ে আনা যাবে না। ডেটা ফিরে পেতে সাহায্য চাইলে আগে ডায়াগনস্টিকস কপি করুন।';

  @override
  String get nameTooLong => 'নাম 80 অক্ষর বা তার কম হতে হবে';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম পড়া যায়নি',
      one: '1টি আইটেম পড়া যায়নি',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'পুরো ডেটা ফাইলটি পড়া যায়নি';

  @override
  String get exportRawData => 'কাঁচা ডেটা রপ্তানি করুন';

  @override
  String rawDataSaved(String path) {
    return 'কাঁচা ডেটা $path-এ সংরক্ষণ করা হয়েছে';
  }

  @override
  String get rawDataExportFailed =>
      'কাঁচা ডেটা সংরক্ষণ করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get deepLinkNotFoundTitle => 'লিঙ্ক খোলা যায়নি';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\" নামের কোনো তালিকা নেই';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'সেই আইটেমটি এখন আর \"$name\"-এ নেই';
  }

  @override
  String get deepLinkInvalid => 'এটি কোনো Pandoo লিঙ্ক নয়';

  @override
  String get backup => 'ব্যাকআপ';

  @override
  String get storageUsed => 'ব্যবহৃত স্টোরেজ';

  @override
  String get exportBackup => 'ব্যাকআপ রপ্তানি করুন';

  @override
  String get backupSavedTitle => 'ব্যাকআপ সংরক্ষিত হয়েছে';

  @override
  String backupSavedMessage(Object path) {
    return '$path-এ সংরক্ষণ করা হয়েছে';
  }

  @override
  String get backupFailedMessage => 'ব্যাকআপ লেখা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get importBackup => 'ব্যাকআপ আমদানি করুন';

  @override
  String get importPreviewTitle => 'ব্যাকআপ আমদানি করুন';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'এই ব্যাকআপে $listsটি তালিকা এবং $itemsটি আইটেম আছে।\n$newListsটি তালিকা নতুন এবং $replacedListsটি আগে থেকেই আছে।\n$newItemsটি আইটেম নতুন এবং $replacedItemsটি আগে থেকেই আছে।';
  }

  @override
  String get importReplaceHint =>
      'প্রতিস্থাপন সব বর্তমান তালিকা মুছে ফেলে। আগে একটি ব্যাকআপ সংরক্ষণ করা হয়।';

  @override
  String get importMerge => 'একত্র করুন';

  @override
  String get importReplace => 'সব প্রতিস্থাপন করুন';

  @override
  String get importCompleteTitle => 'আমদানি সম্পন্ন';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$listsটি তালিকা এবং $itemsটি আইটেম আমদানি করা হয়েছে।';
  }

  @override
  String get importFailedTitle => 'আমদানি ব্যর্থ হয়েছে';

  @override
  String get importFailedMessage =>
      'ব্যাকআপটি আমদানি করা যায়নি। আপনার তালিকাগুলি পরিবর্তন করা হয়নি। আবার চেষ্টা করুন।';

  @override
  String get importRestoreFailedMessage =>
      'আমদানি ব্যর্থ হয়েছে এবং আপনার আগের তালিকাগুলি পুনরুদ্ধার করা যায়নি। এই আমদানির আগে Pandoo যে ব্যাকআপ সংরক্ষণ করেছিল তা আমদানি করুন।';

  @override
  String get exportCalendar => 'ক্যালেন্ডার রপ্তানি করুন';

  @override
  String get exportCsv => 'CSV এক্সপোর্ট করুন';

  @override
  String get csvFailedMessage => 'ফাইলটি লেখা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get csvShareFailedMessage =>
      'ফাইলটি শেয়ার করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get encryptExport => 'ব্যাকআপ এনক্রিপ্ট করুন';

  @override
  String get encryptExportWarning =>
      'হারানো পাসফ্রেজ পুনরুদ্ধারের কোনো উপায় নেই। এটি ভুলে গেলে ব্যাকআপ খোলা যাবে না।';

  @override
  String get passphrase => 'পাসফ্রেজ';

  @override
  String get confirmPassphrase => 'পাসফ্রেজ নিশ্চিত করুন';

  @override
  String get passphraseMismatch => 'পাসফ্রেজ দুটি মিলছে না।';

  @override
  String get archive => 'আর্কাইভ';

  @override
  String get archiveEmpty => 'কোনো আর্কাইভ করা আইটেম নেই';

  @override
  String get allArchivedTitle => 'সব আইটেম আর্কাইভ করা হয়েছে';

  @override
  String get restore => 'পুনরুদ্ধার করুন';

  @override
  String get permanentDelete => 'স্থায়ীভাবে মুছুন';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" স্থায়ীভাবে মুছবেন? এটি ফিরিয়ে আনা যাবে না।';
  }

  @override
  String listProgress(int completed, int total) {
    return '$totalটির মধ্যে $completedটি সম্পন্ন';
  }

  @override
  String get onboardingTitle1 => 'Pandoo-তে স্বাগতম';

  @override
  String get onboardingBody1 =>
      'একটি বিনামূল্যের, ব্যক্তিগত কাজের তালিকার অ্যাপ। বিনা অ্যাকাউন্ট, বিনা ক্লাউড।';

  @override
  String get onboardingTitle2 => 'আপনার তালিকাগুলো এই ডিভাইসেই থাকে';

  @override
  String get onboardingBody2 =>
      'সবকিছু স্থানীয়ভাবে সংরক্ষিত থাকে। যখন খুশি ব্যাকআপ রপ্তানি করুন।';

  @override
  String get onboardingTitle3 => 'দ্রুত জিনিস খুঁজে নিন';

  @override
  String get onboardingBody3 =>
      'তালিকা ও ট্যাগ দিয়ে গুছিয়ে রাখুন। তালিকা উপরে রাখতে পিন করুন।';

  @override
  String get onboardingNext => 'পরবর্তী';

  @override
  String get onboardingStart => 'শুরু করুন';

  @override
  String get onboardingSample => 'একটি নমুনা তালিকা দিয়ে শুরু করুন';

  @override
  String get onboardingSkip => 'এড়িয়ে যান';

  @override
  String get onboardingSwipeHint => 'আরও দেখতে সোয়াইপ করুন';

  @override
  String get sampleListName => 'মুদি';

  @override
  String get sampleItemMilk => 'দুধ';

  @override
  String get sampleItemEggs => 'ডিম';

  @override
  String get sampleItemBread => 'রুটি';

  @override
  String get sampleListAdded => 'নমুনা তালিকা যোগ করা হয়েছে';

  @override
  String get emptyHomeTitle => 'এখনও কোনো তালিকা নেই';

  @override
  String get emptyHomeBody => 'শুরু করতে একটি তালিকা তৈরি করুন।';

  @override
  String get emptyHomeCta => 'তালিকা তৈরি করুন';

  @override
  String get emptyListTitle => 'এখানে এখনও কিছু নেই';

  @override
  String get emptyListCta => 'আইটেম যোগ করুন';

  @override
  String get noResultsTitle => 'কোনো ফলাফল নেই';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\"-এর সাথে মেলে এমন কোনো আইটেম নেই';
  }

  @override
  String get clearSearch => 'অনুসন্ধান পরিষ্কার করুন';

  @override
  String get dueDate => 'সময়সীমা';

  @override
  String get dueTime => 'সময়সীমার সময়';

  @override
  String get clearDueDate => 'সময়সীমা মুছুন';

  @override
  String get sortByDueDate => 'সময়সীমা অনুযায়ী সাজান';

  @override
  String get showArchived => 'সংরক্ষণাগারভুক্ত দেখান';

  @override
  String get accentGreen => 'সবুজ';

  @override
  String get accentBlue => 'নীল';

  @override
  String get accentPurple => 'বেগুনি';

  @override
  String get accentOrange => 'কমলা';

  @override
  String get priority => 'অগ্রাধিকার';

  @override
  String get priorityNone => 'কোনোটিই নয়';

  @override
  String get priorityLow => 'নিম্ন';

  @override
  String get priorityMedium => 'মাঝারি';

  @override
  String get priorityHigh => 'উচ্চ';

  @override
  String get sortByPriority => 'অগ্রাধিকার অনুসারে সাজান';

  @override
  String get note => 'নোট';

  @override
  String get searchIncludeNotes => 'নোটে খুঁজুন';

  @override
  String get dragToReorder => 'পুনরায় সাজাতে টেনে নিন';

  @override
  String get tags => 'ট্যাগ';

  @override
  String get addTagsHint => 'কমা দিয়ে আলাদা করে ট্যাগ যোগ করুন';

  @override
  String get noTagsYet => 'এখনও কোনো ট্যাগ নেই';

  @override
  String get notificationPermissionTitle => 'সময়সীমার রিমাইন্ডার চালু করুন';

  @override
  String get notificationPermissionMessage =>
      'সময়সহ কোনো আইটেমের সময় এলে Pandoo আপনাকে মনে করিয়ে দিতে পারে। রিমাইন্ডারগুলো এই ডিভাইসেই থাকে।';

  @override
  String get notificationPermissionAction => 'বিজ্ঞপ্তি চালু করুন';

  @override
  String get agendaTitle => 'আজ এবং আসন্ন';

  @override
  String get todayTab => 'আজ';

  @override
  String get upcomingTab => 'আসন্ন';

  @override
  String get nothingDueToday => 'আজ কিছু বাকি নেই';

  @override
  String get noUpcomingItems => 'কোনো আসন্ন আইটেম নেই';

  @override
  String get quickAddTitle => 'দ্রুত যোগ করুন';

  @override
  String get quickAddHint => 'কাজ, যেমন আগামীকাল 17:00';

  @override
  String get quickAddList => 'তালিকা';

  @override
  String get quickAddNoDate => 'তারিখ নেই';

  @override
  String get quickAddSave => 'যোগ করুন';

  @override
  String get customizeList => 'তালিকা কাস্টমাইজ করুন';

  @override
  String get listIcon => 'আইকন';

  @override
  String get listColor => 'রং';

  @override
  String get listDefault => 'ডিফল্ট';

  @override
  String get save => 'সংরক্ষণ';

  @override
  String get addSubtask => 'সাবটাস্ক যোগ করুন';

  @override
  String get completeSubtasksTitle => 'সাবটাস্ক সম্পূর্ণ করবেন?';

  @override
  String get completeSubtasksAll => 'সাবটাস্ক সম্পূর্ণ করুন';

  @override
  String get completeOnlyItem => 'শুধু এই আইটেম';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সাবটাস্কও মুছে যাবে।',
      one: '1টি সাবটাস্কও মুছে যাবে।',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'হোম-স্ক্রিন উইজেট';

  @override
  String get widgetSourceLabel => 'উইজেট দেখায়';

  @override
  String get widgetSourceHint =>
      'Pandoo খুললে বা আপনার তালিকা বদলালে উইজেট হালনাগাদ হয়।';

  @override
  String get repeat => 'পুনরাবৃত্তি';

  @override
  String get repeatEvery => 'প্রতি';

  @override
  String get repeatDaily => 'দৈনিক';

  @override
  String get repeatWeekly => 'সাপ্তাহিক';

  @override
  String get repeatMonthly => 'মাসিক';

  @override
  String get repeatYearly => 'বার্ষিক';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'প্রতি $count দিনে',
      one: 'প্রতিদিন',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'প্রতি $count সপ্তাহে',
      one: 'প্রতি সপ্তাহে',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'প্রতি $count মাসে',
      one: 'প্রতি মাসে',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'প্রতি $count বছরে',
      one: 'প্রতি বছরে',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'নতুন কী';

  @override
  String get copyLink => 'লিঙ্ক কপি করুন';

  @override
  String get linkCopied => 'লিঙ্ক কপি করা হয়েছে';

  @override
  String get linkCopyFailed => 'লিঙ্ক কপি করা যায়নি';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
