// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get appTitle => 'Пандоо';

  @override
  String get renameList => 'Тізім Атын Өзгерту';

  @override
  String get listName => 'Тізім Аты';

  @override
  String get cancel => 'Бас Тарту';

  @override
  String get rename => 'Атын Өзгерту';

  @override
  String get delete => 'Жою';

  @override
  String get deleteList => 'Тізімді Жою';

  @override
  String deleteConfirmation(Object listTitle) {
    return '\"$listTitle\" тізімін жойғыңыз келетініне сенімдісіз бе?';
  }

  @override
  String get cleanCompleted => 'Аяқталған Элементтерді Тазалау';

  @override
  String get cleanConfirmation =>
      'Осы тізімнен барлық аяқталған элементтерді жою керек пе?';

  @override
  String get clean => 'Тазалау';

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
  String get settings => 'Параметрлер';

  @override
  String get theme => 'Тақырып';

  @override
  String get system => 'Жүйе';

  @override
  String get light => 'Ашық';

  @override
  String get dark => 'Қараңғы';

  @override
  String get close => 'Жабу';

  @override
  String get listExists => 'Тізім Әлдеқашан Бар';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' әлдеқашан бар';
  }

  @override
  String get addNewList => 'Жаңа тізім қосу...';

  @override
  String get addNewItem => 'Жаңа элемент қосу...';

  @override
  String get language => 'Тіл';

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
  String get importBackup => 'Сақтық көшірмені импорттау';

  @override
  String get importPreviewTitle => 'Сақтық көшірмені импорттау';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Бұл сақтық көшірмеде $lists тізім және $items элемент бар.\n$newLists тізім жаңа, ал $replacedLists бұрыннан бар.\n$newItems элемент жаңа, ал $replacedItems бұрыннан бар.';
  }

  @override
  String get importReplaceHint =>
      'Ауыстыру барлық ағымдағы тізімді жояды. Алдымен сақтық көшірме сақталады.';

  @override
  String get importMerge => 'Біріктіру';

  @override
  String get importReplace => 'Барлығын ауыстыру';

  @override
  String get importCompleteTitle => 'Импорт аяқталды';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists тізім және $items элемент импортталды.';
  }

  @override
  String get importFailedTitle => 'Импорт сәтсіз аяқталды';

  @override
  String get importFailedMessage =>
      'Сақтық көшірмені импорттау мүмкін болмады. Тізімдеріңіз өзгерген жоқ. Қайталап көріңіз.';

  @override
  String get importRestoreFailedMessage =>
      'Импорт сәтсіз аяқталды және алдыңғы тізімдеріңізді қалпына келтіру мүмкін болмады. Pandoo осы импорттан бұрын сақтаған сақтық көшірмені импорттаңыз.';

  @override
  String get exportCalendar => 'Күнтізбені экспорттау';

  @override
  String get exportCsv => 'CSV экспорты';

  @override
  String get csvFailedMessage =>
      'Файлды жазу мүмкін болмады. Қайталап көріңіз.';

  @override
  String get csvShareFailedMessage =>
      'Файлмен бөлісу мүмкін болмады. Қайталап көріңіз.';

  @override
  String get encryptExport => 'Сақтық көшірмені шифрлау';

  @override
  String get encryptExportWarning =>
      'Жоғалған құпия сөз тіркесін қалпына келтіру мүмкін емес. Оны ұмытып қалсаңыз, сақтық көшірме ашылмайды.';

  @override
  String get passphrase => 'Құпия сөз тіркесі';

  @override
  String get confirmPassphrase => 'Құпия сөз тіркесін растаңыз';

  @override
  String get passphraseMismatch => 'Құпия сөз тіркестері сәйкес келмейді.';

  @override
  String get archive => 'Мұрағат';

  @override
  String get archiveEmpty => 'Мұрағатталған элементтер жоқ';

  @override
  String get restore => 'Қалпына келтіру';

  @override
  String get permanentDelete => 'Біржола жою';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" біржола жойылсын ба? Бұны қайтару мүмкін емес.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$total ішінен $completed орындалды';
  }

  @override
  String get firstRunHeadline => 'Pandoo-ға қош келдіңіз';

  @override
  String get firstRunBody =>
      'Тізімдеріңіз осы құрылғыда қалады. Төменде біреуін жасаңыз, содан кейін оның мәзірінен бекітіңіз, атын өзгертіңіз немесе жойыңыз.';

  @override
  String get firstRunCreateList => 'Бірінші тізімді жасау';

  @override
  String get firstRunSample => 'Үлгі тізімнен бастау';

  @override
  String get sampleListName => 'Азық-түлік';

  @override
  String get sampleItemMilk => 'Сүт';

  @override
  String get sampleItemEggs => 'Жұмыртқа';

  @override
  String get sampleItemBread => 'Нан';

  @override
  String get firstRunSkip => 'Өткізіп жіберу';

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
  String get noResultsTitle => 'Нәтиже жоқ';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Мерзімі';

  @override
  String get dueTime => 'Мерзім уақыты';

  @override
  String get clearDueDate => 'Мерзімді тазалау';

  @override
  String get sortByDueDate => 'Мерзімі бойынша сұрыптау';

  @override
  String get showArchived => 'Мұрағатталғандарды көрсету';

  @override
  String get accentGreen => 'Жасыл';

  @override
  String get accentBlue => 'Көк';

  @override
  String get accentPurple => 'Күлгін';

  @override
  String get accentOrange => 'Қызғылт сары';

  @override
  String get priority => 'Басымдық';

  @override
  String get priorityNone => 'Жоқ';

  @override
  String get priorityLow => 'Төмен';

  @override
  String get priorityMedium => 'Орташа';

  @override
  String get priorityHigh => 'Жоғары';

  @override
  String get sortByPriority => 'Басымдық бойынша сұрыптау';

  @override
  String get note => 'Жазба';

  @override
  String get searchIncludeNotes => 'Жазбалардан іздеу';

  @override
  String get dragToReorder => 'Ретін өзгерту үшін сүйреңіз';

  @override
  String get tags => 'Тегтер';

  @override
  String get addTagsHint => 'Тегтерді үтірмен бөліп қосыңыз';

  @override
  String get noTagsYet => 'Әзірге тегтер жоқ';

  @override
  String get notificationPermissionTitle => 'Мерзім еске салғыштарын қосу';

  @override
  String get notificationPermissionMessage =>
      'Pandoo уақыты бар элементтің уақыты келгенде еске сала алады. Еске салғыштар осы құрылғыда қалады.';

  @override
  String get notificationPermissionAction => 'Хабарламаларды қосу';

  @override
  String get agendaTitle => 'Бүгін және алдағы';

  @override
  String get todayTab => 'Бүгін';

  @override
  String get upcomingTab => 'Алдағы';

  @override
  String get nothingDueToday => 'Бүгін ештеңе жоқ';

  @override
  String get noUpcomingItems => 'Алдағы элементтер жоқ';

  @override
  String get quickAddTitle => 'Жылдам қосу';

  @override
  String get quickAddHint => 'Тапсырма, мыс. ертең 17:00';

  @override
  String get quickAddList => 'Тізім';

  @override
  String get quickAddNoDate => 'Күнсіз';

  @override
  String get quickAddSave => 'Қосу';

  @override
  String get customizeList => 'Тізімді теңшеу';

  @override
  String get listIcon => 'Белгіше';

  @override
  String get listColor => 'Түс';

  @override
  String get listDefault => 'Әдепкі';

  @override
  String get save => 'Сақтау';

  @override
  String get addSubtask => 'Ішкі тапсырма қосу';

  @override
  String get completeSubtasksTitle => 'Ішкі тапсырмаларды аяқтау керек пе?';

  @override
  String get completeSubtasksAll => 'Ішкі тапсырмаларды аяқтау';

  @override
  String get completeOnlyItem => 'Тек осы элемент';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ішкі тапсырма да жойылады.',
      one: '1 ішкі тапсырма да жойылады.',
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
  String get repeat => 'Қайталау';

  @override
  String get repeatEvery => 'Әр';

  @override
  String get repeatDaily => 'Күн сайын';

  @override
  String get repeatWeekly => 'Апта сайын';

  @override
  String get repeatMonthly => 'Ай сайын';

  @override
  String get repeatYearly => 'Жыл сайын';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Әр $count күнде',
      one: 'Күн сайын',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Әр $count аптада',
      one: 'Апта сайын',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Әр $count айда',
      one: 'Ай сайын',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Әр $count жылда',
      one: 'Жыл сайын',
    );
    return '$_temp0';
  }
}
