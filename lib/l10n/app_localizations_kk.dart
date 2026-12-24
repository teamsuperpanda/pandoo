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
      other: '$count элемент',
      one: '1 элемент',
      zero: 'Элемент жоқ',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Параметрлер';

  @override
  String get theme => 'Тақырып';

  @override
  String get toggleTheme => 'Тақырыпты ауыстыру';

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
  String get nameCannotBeEmpty => 'Атауы бос болмауы керек';

  @override
  String get pin => 'Бекіту';

  @override
  String get unpin => 'Бекітуден шығару';

  @override
  String get animateAddButton => 'Анимация';

  @override
  String get hapticFeedback => 'Хаптикалық кері байланыс';

  @override
  String get searchItems => 'Элементтерді іздеу...';

  @override
  String completedItemLabel(Object title) {
    return 'Аяқталды: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Аяқталмады: $title';
  }

  @override
  String get reorderList => 'Тізімнің ретін өзгерту';

  @override
  String get pinnedList => 'Бекітілген тізім';

  @override
  String get moreOptions => 'Қосымша параметрлер';

  @override
  String get pinnedBoundaryMessage =>
      'Бекітілген тізімдер жоғарыда қалады. Бекіту немесе бекітуден шығару үшін мәзірді пайдаланыңыз.';

  @override
  String get about => 'Қолданба туралы';

  @override
  String versionLabel(Object version) {
    return 'Нұсқа $version';
  }

  @override
  String get builtBy => 'Team Super Panda жасаған';

  @override
  String get privacy => 'Құпиялылық';

  @override
  String get privacyStatement =>
      'Pandoo барлығын сіздің құрылғыңызда сақтайды. Тіркелгілер, желілік сұраулар және телеметрия жоқ. Деректеріңіз ешқашан құрылғыдан кетпейді.';

  @override
  String get thirdPartyLicenses => 'Үшінші тарап лицензиялары';

  @override
  String get sourceCode => 'Бастапқы код';

  @override
  String get license => 'Лицензия';

  @override
  String get mitLicense => 'MIT лицензиясы';

  @override
  String get settingsErrorTitle => 'Параметрді сақтау мүмкін болмады';

  @override
  String get settingsErrorMessage => 'Өзгеріс қайтарылды. Қайталап көріңіз.';

  @override
  String get undo => 'Болдырмау';

  @override
  String get itemDeleted => 'Элемент жойылды';

  @override
  String get completedItemsRemoved => 'Аяқталған элементтер жойылды';

  @override
  String get listDeleted => 'Тізім жойылды';

  @override
  String get storageErrorTitle => 'Сақтау мүмкін болмады';

  @override
  String get storageErrorMessage =>
      'Өзгерісті сақтау мүмкін болмады. Қайталап көріңіз.';

  @override
  String get startupErrorTitle => 'Жергілікті сақтау орнын ашу мүмкін болмады';

  @override
  String get startupErrorMessage =>
      'Деректеріңіз әлі де осы құрылғыда. Алдымен қайталап көріңіз. Қайталау қатар сәтсіз болса, диагностиканы көшіріңіз немесе соңғы шара ретінде жергілікті деректерді қалпына келтіріңіз.';

  @override
  String get retry => 'Қайталау';

  @override
  String get copyDiagnostics => 'Диагностиканы көшіру';

  @override
  String get diagnosticsCopied => 'Диагностика көшірілді';

  @override
  String get resetLocalData => 'Жергілікті деректерді қалпына келтіру';

  @override
  String get resetConfirmTitle => 'Жергілікті деректер қалпына келтірілсін бе?';

  @override
  String get resetConfirmMessage =>
      'Бұл осы құрылғыдағы барлық тізім мен параметрді жояды және оны болдырмау мүмкін емес. Деректерді қалпына келтіруге көмек керек болса, алдымен диагностиканы көшіріңіз.';

  @override
  String get nameTooLong => 'Атауы 80 таңбадан аспауы керек';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элементті оқу мүмкін болмады',
      one: '1 элементті оқу мүмкін болмады',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Бүкіл деректер файлын оқу мүмкін болмады';

  @override
  String get exportRawData => 'Өңделмеген деректерді экспорттау';

  @override
  String rawDataSaved(String path) {
    return 'Өңделмеген деректер $path жеріне сақталды';
  }

  @override
  String get rawDataExportFailed =>
      'Өңделмеген деректерді сақтау мүмкін болмады. Қайталап көріңіз.';

  @override
  String get deepLinkNotFoundTitle => 'Сілтемені ашу мүмкін болмады';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\" атты тізім жоқ';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Бұл элемент енді \"$name\" тізімінде жоқ';
  }

  @override
  String get deepLinkInvalid => 'Бұл Pandoo сілтемесі емес';

  @override
  String get backup => 'Сақтық көшірме';

  @override
  String get storageUsed => 'Қолданылған сақтау орны';

  @override
  String get exportBackup => 'Сақтық көшірмені экспорттау';

  @override
  String get backupSavedTitle => 'Сақтық көшірме сақталды';

  @override
  String backupSavedMessage(Object path) {
    return '$path жеріне сақталды';
  }

  @override
  String get backupFailedMessage =>
      'Сақтық көшірмені жазу мүмкін болмады. Қайталап көріңіз.';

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
  String get allArchivedTitle => 'Барлық элементтер мұрағатталған';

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
  String get onboardingTitle1 => 'Pandoo-ға қош келдіңіз';

  @override
  String get onboardingBody1 =>
      'Тегін және жеке тапсырмалар тізімі қолданбасы. Тіркелгісіз және бұлтсыз.';

  @override
  String get onboardingTitle2 => 'Тізімдеріңіз осы құрылғыда қалады';

  @override
  String get onboardingBody2 =>
      'Барлығы жергілікті сақталады. Қалаған кезде сақтық көшірмені экспорттаңыз.';

  @override
  String get onboardingTitle3 => 'Заттарды тез табыңыз';

  @override
  String get onboardingBody3 =>
      'Тізімдер мен тегтермен реттеңіз. Тізім жоғарыда қалуы үшін бекітіңіз.';

  @override
  String get onboardingNext => 'Келесі';

  @override
  String get onboardingStart => 'Бастау';

  @override
  String get onboardingSample => 'Үлгі тізімнен бастау';

  @override
  String get onboardingSkip => 'Өткізіп жіберу';

  @override
  String get onboardingSwipeHint => 'Көбірек көру үшін сырғытыңыз';

  @override
  String get sampleListName => 'Азық-түлік';

  @override
  String get sampleItemMilk => 'Сүт';

  @override
  String get sampleItemEggs => 'Жұмыртқа';

  @override
  String get sampleItemBread => 'Нан';

  @override
  String get sampleListAdded => 'Үлгі тізім қосылды';

  @override
  String get emptyHomeTitle => 'Әзірге тізімдер жоқ';

  @override
  String get emptyHomeBody => 'Бастау үшін тізім жасаңыз.';

  @override
  String get emptyHomeCta => 'Тізім жасау';

  @override
  String get emptyListTitle => 'Мұнда әзірге ештеңе жоқ';

  @override
  String get emptyListCta => 'Элемент қосу';

  @override
  String get noResultsTitle => 'Нәтиже жоқ';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\" сұранысына сәйкес элемент жоқ';
  }

  @override
  String get clearSearch => 'Іздеуді тазалау';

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
  String get widgetSectionTitle => 'Басты экран виджеті';

  @override
  String get widgetSourceLabel => 'Виджет көрсетеді';

  @override
  String get widgetSourceHint =>
      'Виджет Pandoo ашылғанда немесе тізімдеріңіз өзгергенде жаңарады.';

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

  @override
  String get whatsNew => 'Жаңалықтар';

  @override
  String get copyLink => 'Сілтемені көшіру';

  @override
  String get linkCopied => 'Сілтеме көшірілді';

  @override
  String get linkCopyFailed => 'Сілтемені көшіру мүмкін болмады';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
