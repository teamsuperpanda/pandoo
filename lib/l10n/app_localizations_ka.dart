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
      other: '$count ელემენტი',
      one: '1 ელემენტი',
      zero: 'ელემენტები არ არის',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'პარამეტრები';

  @override
  String get theme => 'თემა';

  @override
  String get toggleTheme => 'თემის შეცვლა';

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
  String get nameCannotBeEmpty => 'სახელი არ შეიძლება იყოს ცარიელი';

  @override
  String get pin => 'დამაგრება';

  @override
  String get unpin => 'მოცილება';

  @override
  String get animateAddButton => 'ანიმაცია';

  @override
  String get hapticFeedback => 'ჰაპტური გამოხმაურება';

  @override
  String get searchItems => 'ელემენტების ძიება...';

  @override
  String completedItemLabel(Object title) {
    return 'დასრულებულია: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'არ არის დასრულებული: $title';
  }

  @override
  String get reorderList => 'სიის გადალაგება';

  @override
  String get pinnedList => 'დამაგრებული სია';

  @override
  String get moreOptions => 'მეტი პარამეტრი';

  @override
  String get pinnedBoundaryMessage =>
      'დამაგრებული სიები ზემოთ რჩება. დასამაგრებლად ან მოცილებლად გამოიყენეთ მენიუ.';

  @override
  String get about => 'ინფორმაცია';

  @override
  String versionLabel(Object version) {
    return 'ვერსია $version';
  }

  @override
  String get builtBy => 'შექმნილია Team Super Panda-ს მიერ';

  @override
  String get privacy => 'კონფიდენციალურობა';

  @override
  String get privacyStatement =>
      'Pandoo ყველაფერს თქვენს მოწყობილობაზე ინახავს. ანგარიშები, ქსელური მოთხოვნები და ტელემეტრია არ არსებობს. თქვენი მონაცემები არასდროს ტოვებს მოწყობილობას.';

  @override
  String get thirdPartyLicenses => 'მესამე მხარის ლიცენზიები';

  @override
  String get sourceCode => 'საწყისი კოდი';

  @override
  String get license => 'ლიცენზია';

  @override
  String get mitLicense => 'MIT ლიცენზია';

  @override
  String get settingsErrorTitle => 'პარამეტრის შენახვა ვერ მოხერხდა';

  @override
  String get settingsErrorMessage => 'ცვლილება გაუქმდა. სცადეთ ხელახლა.';

  @override
  String get undo => 'გაუქმება';

  @override
  String get itemDeleted => 'ელემენტი წაიშალა';

  @override
  String get completedItemsRemoved => 'დასრულებული ელემენტები წაიშალა';

  @override
  String get listDeleted => 'სია წაიშალა';

  @override
  String get storageErrorTitle => 'შენახვა ვერ მოხერხდა';

  @override
  String get storageErrorMessage =>
      'ცვლილების შენახვა ვერ მოხერხდა. სცადეთ ხელახლა.';

  @override
  String get startupErrorTitle => 'ლოკალური საცავის გახსნა ვერ მოხერხდა';

  @override
  String get startupErrorMessage =>
      'თქვენი მონაცემები კვლავ ამ მოწყობილობაზეა. ჯერ სცადეთ ხელახლა. თუ განმეორებითი ცდები კვლავ ვერ ხერხდება, დააკოპირეთ დიაგნოსტიკა ან ბოლო საშუალებად გადააყენეთ ლოკალური მონაცემები.';

  @override
  String get retry => 'ხელახლა ცდა';

  @override
  String get copyDiagnostics => 'დიაგნოსტიკის კოპირება';

  @override
  String get diagnosticsCopied => 'დიაგნოსტიკა დაკოპირდა';

  @override
  String get resetLocalData => 'ლოკალური მონაცემების გადაყენება';

  @override
  String get resetConfirmTitle => 'გადავაყენოთ ლოკალური მონაცემები?';

  @override
  String get resetConfirmMessage =>
      'ეს წაშლის ყველა სიას და პარამეტრს ამ მოწყობილობაზე და მისი გაუქმება შეუძლებელია. თუ მონაცემების აღდგენაში დახმარება გჭირდებათ, ჯერ დააკოპირეთ დიაგნოსტიკა.';

  @override
  String get nameTooLong => 'სახელი უნდა იყოს 80 სიმბოლო ან ნაკლები';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ელემენტის წაკითხვა ვერ მოხერხდა',
      one: '1 ელემენტის წაკითხვა ვერ მოხერხდა',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'მონაცემთა მთელი ფაილის წაკითხვა ვერ მოხერხდა';

  @override
  String get exportRawData => 'ნედლი მონაცემების ექსპორტი';

  @override
  String rawDataSaved(String path) {
    return 'ნედლი მონაცემები შენახულია: $path';
  }

  @override
  String get rawDataExportFailed =>
      'ნედლი მონაცემების შენახვა ვერ მოხერხდა. სცადეთ ხელახლა.';

  @override
  String get deepLinkNotFoundTitle => 'ბმულის გახსნა ვერ მოხერხდა';

  @override
  String deepLinkListNotFound(Object name) {
    return 'სია სახელით \"$name\" არ არსებობს';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'ეს ელემენტი აღარ არის \"$name\"-ში';
  }

  @override
  String get deepLinkInvalid => 'ეს არ არის Pandoo-ს ბმული';

  @override
  String get backup => 'სარეზერვო ასლი';

  @override
  String get storageUsed => 'გამოყენებული საცავი';

  @override
  String get exportBackup => 'სარეზერვო ასლის ექსპორტი';

  @override
  String get backupSavedTitle => 'სარეზერვო ასლი შენახულია';

  @override
  String backupSavedMessage(Object path) {
    return 'შენახულია: $path';
  }

  @override
  String get backupFailedMessage =>
      'სარეზერვო ასლის ჩაწერა ვერ მოხერხდა. სცადეთ ხელახლა.';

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
  String get allArchivedTitle => 'ყველა ელემენტი დაარქივებულია';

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
  String get onboardingTitle1 => 'კეთილი იყოს თქვენი მობრძანება Pandoo-ში';

  @override
  String get onboardingBody1 =>
      'უფასო და პირადი დავალებების სიის აპლიკაცია. ანგარიშისა და ღრუბლის გარეშე.';

  @override
  String get onboardingTitle2 => 'თქვენი სიები ამ მოწყობილობაზე რჩება';

  @override
  String get onboardingBody2 =>
      'ყველაფერი ადგილობრივად ინახება. მოახდინეთ სარეზერვო ასლის ექსპორტი, როცა გინდათ.';

  @override
  String get onboardingTitle3 => 'სწრაფად იპოვეთ ნივთები';

  @override
  String get onboardingBody3 =>
      'მოაწყვეთ სიებითა და ტეგებით. დაამაგრეთ სია, რომ ზემოთ დარჩეს.';

  @override
  String get onboardingNext => 'შემდეგი';

  @override
  String get onboardingStart => 'დაწყება';

  @override
  String get onboardingSample => 'სანიმუშო სიით დაწყება';

  @override
  String get onboardingSkip => 'გამოტოვება';

  @override
  String get onboardingSwipeHint => 'გადაფურცლეთ მეტის სანახავად';

  @override
  String get sampleListName => 'სასურსათო';

  @override
  String get sampleItemMilk => 'რძე';

  @override
  String get sampleItemEggs => 'კვერცხი';

  @override
  String get sampleItemBread => 'პური';

  @override
  String get sampleListAdded => 'ნიმუშის სია დაემატა';

  @override
  String get emptyHomeTitle => 'სიები ჯერ არ არის';

  @override
  String get emptyHomeBody => 'დასაწყებად შექმენით სია.';

  @override
  String get emptyHomeCta => 'სიის შექმნა';

  @override
  String get emptyListTitle => 'აქ ჯერ არაფერია';

  @override
  String get emptyListCta => 'ელემენტის დამატება';

  @override
  String get noResultsTitle => 'შედეგი არ არის';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\"-ს არცერთი ელემენტი არ შეესაბამება';
  }

  @override
  String get clearSearch => 'ძიების გასუფთავება';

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
  String get widgetSectionTitle => 'მთავარი ეკრანის ვიჯეტი';

  @override
  String get widgetSourceLabel => 'ვიჯეტი აჩვენებს';

  @override
  String get widgetSourceHint =>
      'ვიჯეტი განახლდება, როცა Pandoo იხსნება ან თქვენი სიები იცვლება.';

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

  @override
  String get whatsNew => 'რა არის ახალი';

  @override
  String get copyLink => 'ბმულის კოპირება';

  @override
  String get linkCopied => 'ბმული დაკოპირდა';

  @override
  String get linkCopyFailed => 'ბმულის კოპირება ვერ მოხერხდა';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
