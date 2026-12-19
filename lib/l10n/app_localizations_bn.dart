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
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'সেটিংস';

  @override
  String get theme => 'থিম';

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
  String get firstRunHeadline => 'Pandoo-তে স্বাগতম';

  @override
  String get firstRunBody =>
      'আপনার তালিকাগুলো এই ডিভাইসেই থাকে। নিচে একটি তৈরি করুন, তারপর এর মেনু থেকে পিন, নাম বদল বা মুছে ফেলুন।';

  @override
  String get firstRunCreateList => 'আপনার প্রথম তালিকা তৈরি করুন';

  @override
  String get firstRunSample => 'একটি নমুনা তালিকা দিয়ে শুরু করুন';

  @override
  String get sampleListName => 'মুদি';

  @override
  String get sampleItemMilk => 'দুধ';

  @override
  String get sampleItemEggs => 'ডিম';

  @override
  String get sampleItemBread => 'রুটি';

  @override
  String get firstRunSkip => 'এড়িয়ে যান';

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
  String get noResultsTitle => 'কোনো ফলাফল নেই';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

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
  String get widgetSectionTitle => 'Home-screen widget';

  @override
  String get widgetSourceLabel => 'Widget shows';

  @override
  String get widgetSourceHint =>
      'The widget updates when Pandoo opens or your lists change.';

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
}
