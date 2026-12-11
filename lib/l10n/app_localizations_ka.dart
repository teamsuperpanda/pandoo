// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Georgian (`ka`).
class AppLocalizationsKa extends AppLocalizations {
  AppLocalizationsKa([String locale = 'ka']) : super(locale);

  @override
  String get appTitle => 'პანდუ';

  @override
  String get renameList => 'სიის გადარქმევა';

  @override
  String get listName => 'სიის სახელი';

  @override
  String get cancel => 'გაუქმება';

  @override
  String get rename => 'გადარქმევა';

  @override
  String get delete => 'წაშლა';

  @override
  String get deleteList => 'სიის წაშლა';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'დარწმუნებული ხართ, რომ გსურთ \"$listTitle\"-ის წაშლა?';
  }

  @override
  String get cleanCompleted => 'დასრულებული ელემენტების გასუფთავება';

  @override
  String get cleanConfirmation =>
      'წავშალოთ ყველა დასრულებული ელემენტი ამ სიიდან?';

  @override
  String get clean => 'გასუფთავება';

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
  String get settings => 'პარამეტრები';

  @override
  String get theme => 'თემა';

  @override
  String get system => 'სისტემა';

  @override
  String get light => 'ნათელი';

  @override
  String get dark => 'მუქი';

  @override
  String get close => 'დახურვა';

  @override
  String get listExists => 'სია უკვე არსებობს';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' უკვე არსებობს';
  }

  @override
  String get addNewList => 'ახალი სიის დამატება...';

  @override
  String get addNewItem => 'ახალი ელემენტის დამატება...';

  @override
  String get language => 'ენა';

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
  String get importBackup => 'სარეზერვო ასლის იმპორტი';

  @override
  String get importPreviewTitle => 'სარეზერვო ასლის იმპორტი';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'ამ სარეზერვო ასლშია $lists სია და $items ერთეული.\n$newLists სია ახალია და $replacedLists უკვე არსებობს.\n$newItems ერთეული ახალია და $replacedItems უკვე არსებობს.';
  }

  @override
  String get importReplaceHint =>
      'ჩანაცვლება შლის ყველა მიმდინარე სიას. ჯერ ინახება სარეზერვო ასლი.';

  @override
  String get importMerge => 'გაერთიანება';

  @override
  String get importReplace => 'ყველას ჩანაცვლება';

  @override
  String get importCompleteTitle => 'იმპორტი დასრულდა';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'იმპორტირებულია $lists სია და $items ერთეული.';
  }

  @override
  String get importFailedTitle => 'იმპორტი ვერ მოხერხდა';

  @override
  String get importFailedMessage =>
      'სარეზერვო ასლის იმპორტი ვერ მოხერხდა. თქვენი სიები არ შეცვლილა. სცადეთ ხელახლა.';

  @override
  String get importRestoreFailedMessage =>
      'იმპორტი ვერ შესრულდა და წინა სიების აღდგენა ვერ მოხერხდა. იმპორტი გაუკეთეთ სარეზერვო ასლს, რომელიც Pandoo-მ ამ იმპორტამდე შეინახა.';

  @override
  String get exportCalendar => 'კალენდრის ექსპორტი';

  @override
  String get exportCsv => 'CSV-ის ექსპორტი';

  @override
  String get csvFailedMessage => 'ფაილის ჩაწერა ვერ მოხერხდა. სცადეთ ხელახლა.';

  @override
  String get csvShareFailedMessage =>
      'ფაილის გაზიარება ვერ მოხერხდა. სცადეთ ხელახლა.';

  @override
  String get encryptExport => 'სარეზერვო ასლის დაშიფვრა';

  @override
  String get encryptExportWarning =>
      'დაკარგული პაროლის ფრაზის აღდგენის გზა არ არსებობს. თუ დაგავიწყდებათ, სარეზერვო ასლი ვერ გაიხსნება.';

  @override
  String get passphrase => 'პაროლის ფრაზა';

  @override
  String get confirmPassphrase => 'დაადასტურეთ პაროლის ფრაზა';

  @override
  String get passphraseMismatch => 'პაროლის ფრაზები არ ემთხვევა.';

  @override
  String get archive => 'არქივი';

  @override
  String get archiveEmpty => 'არქივში ელემენტები არ არის';

  @override
  String get restore => 'აღდგენა';

  @override
  String get permanentDelete => 'სამუდამოდ წაშლა';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'წაიშალოს \"$listTitle\" სამუდამოდ? ამის გაუქმება შეუძლებელია.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$total-დან $completed დასრულებულია';
  }

  @override
  String get firstRunHeadline => 'კეთილი იყოს თქვენი მობრძანება Pandoo-ში';

  @override
  String get firstRunBody =>
      'თქვენი სიები ამ მოწყობილობაზე რჩება. შექმენით ერთი ქვემოთ, შემდეგ დაამაგრეთ, დაარქვით ახალი სახელი ან წაშალეთ მისი მენიუდან.';

  @override
  String get firstRunCreateList => 'პირველი სიის შექმნა';

  @override
  String get firstRunSample => 'სანიმუშო სიით დაწყება';

  @override
  String get sampleListName => 'სასურსათო';

  @override
  String get sampleItemMilk => 'რძე';

  @override
  String get sampleItemEggs => 'კვერცხი';

  @override
  String get sampleItemBread => 'პური';

  @override
  String get firstRunSkip => 'გამოტოვება';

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
  String get noResultsTitle => 'შედეგი არ არის';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'ვადა';

  @override
  String get dueTime => 'ვადის დრო';

  @override
  String get clearDueDate => 'ვადის გასუფთავება';

  @override
  String get sortByDueDate => 'ვადის მიხედვით დალაგება';

  @override
  String get showArchived => 'დაარქივებულების ჩვენება';

  @override
  String get accentGreen => 'მწვანე';

  @override
  String get accentBlue => 'ლურჯი';

  @override
  String get accentPurple => 'იისფერი';

  @override
  String get accentOrange => 'ნარინჯისფერი';

  @override
  String get priority => 'პრიორიტეტი';

  @override
  String get priorityNone => 'არცერთი';

  @override
  String get priorityLow => 'დაბალი';

  @override
  String get priorityMedium => 'საშუალო';

  @override
  String get priorityHigh => 'მაღალი';

  @override
  String get sortByPriority => 'პრიორიტეტის მიხედვით დალაგება';

  @override
  String get note => 'შენიშვნა';

  @override
  String get searchIncludeNotes => 'შენიშვნებში ძიება';

  @override
  String get dragToReorder => 'გადაათრიეთ გადასაწყობად';

  @override
  String get tags => 'ტეგები';

  @override
  String get addTagsHint => 'დაამატეთ ტეგები მძიმეებით გამოყოფილი';

  @override
  String get noTagsYet => 'ტეგები ჯერ არ არის';

  @override
  String get notificationPermissionTitle => 'ვადის შეხსენებების ჩართვა';

  @override
  String get notificationPermissionMessage =>
      'Pandoo შეგახსენებთ, როცა დროის მქონე ელემენტის დრო დადგება. შეხსენებები ამ მოწყობილობაზე რჩება.';

  @override
  String get notificationPermissionAction => 'შეტყობინებების ჩართვა';

  @override
  String get agendaTitle => 'დღეს და მომავალი';

  @override
  String get todayTab => 'დღეს';

  @override
  String get upcomingTab => 'მომავალი';

  @override
  String get nothingDueToday => 'დღეს არაფერია ვადიანი';

  @override
  String get noUpcomingItems => 'მომავალი ელემენტები არ არის';

  @override
  String get quickAddTitle => 'სწრაფი დამატება';

  @override
  String get quickAddHint => 'დავალება, მაგ. ხვალ 17:00';

  @override
  String get quickAddList => 'სია';

  @override
  String get quickAddNoDate => 'თარიღის გარეშე';

  @override
  String get quickAddSave => 'დამატება';

  @override
  String get customizeList => 'სიის მორგება';

  @override
  String get listIcon => 'ხატულა';

  @override
  String get listColor => 'ფერი';

  @override
  String get listDefault => 'ნაგულისხმევი';

  @override
  String get save => 'შენახვა';

  @override
  String get addSubtask => 'ქვეამოცანის დამატება';

  @override
  String get completeSubtasksTitle => 'ქვეამოცანების დასრულება?';

  @override
  String get completeSubtasksAll => 'ქვეამოცანების დასრულება';

  @override
  String get completeOnlyItem => 'მხოლოდ ეს ელემენტი';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ქვეამოცანაც წაიშლება.',
      one: '1 ქვეამოცანაც წაიშლება.',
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
  String get repeat => 'გამეორება';

  @override
  String get repeatEvery => 'ყოველ';

  @override
  String get repeatDaily => 'ყოველდღიური';

  @override
  String get repeatWeekly => 'ყოველკვირეული';

  @override
  String get repeatMonthly => 'ყოველთვიური';

  @override
  String get repeatYearly => 'ყოველწლიური';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ყოველ $count დღეში',
      one: 'ყოველ დღეს',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ყოველ $count კვირაში',
      one: 'ყოველ კვირას',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ყოველ $count თვეში',
      one: 'ყოველ თვეს',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ყოველ $count წელში',
      one: 'ყოველ წელს',
    );
    return '$_temp0';
  }
}
