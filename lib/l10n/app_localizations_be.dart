// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Belarusian (`be`).
class AppLocalizationsBe extends AppLocalizations {
  AppLocalizationsBe([String locale = 'be']) : super(locale);

  @override
  String get appTitle => 'Пандо';

  @override
  String get renameList => 'Перайменаваць Спіс';

  @override
  String get listName => 'Назва Спіса';

  @override
  String get cancel => 'Адмяніць';

  @override
  String get rename => 'Перайменаваць';

  @override
  String get delete => 'Выдаліць';

  @override
  String get deleteList => 'Выдаліць Спіс';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Вы ўпэўнены, што хочаце выдаліць \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Ачысціць Выкананыя Элементы';

  @override
  String get cleanConfirmation =>
      'Выдаліць усе выкананыя элементы з гэтага спіса?';

  @override
  String get clean => 'Ачысціць';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элементаў',
      one: '1 элемент',
      zero: 'Няма элементаў',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Налады';

  @override
  String get theme => 'Тэма';

  @override
  String get toggleTheme => 'Пераключыць тэму';

  @override
  String get system => 'Сістэма';

  @override
  String get light => 'Светлая';

  @override
  String get dark => 'Цёмная';

  @override
  String get close => 'Закрыць';

  @override
  String get listExists => 'Спіс Ужо Існуе';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' ужо існуе';
  }

  @override
  String get addNewList => 'Дадаць новы спіс...';

  @override
  String get addNewItem => 'Дадаць новы элемент...';

  @override
  String get language => 'Мова';

  @override
  String get nameCannotBeEmpty => 'Назва не можа быць пустой';

  @override
  String get pin => 'Замацаваць';

  @override
  String get unpin => 'Адмацаваць';

  @override
  String get animateAddButton => 'Анімацыя';

  @override
  String get hapticFeedback => 'Тактыльны водгук';

  @override
  String get searchItems => 'Пошук элементаў...';

  @override
  String completedItemLabel(Object title) {
    return 'Выканана: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Не выканана: $title';
  }

  @override
  String get reorderList => 'Змяніць парадак спіса';

  @override
  String get pinnedList => 'Замацаваны спіс';

  @override
  String get moreOptions => 'Яшчэ варыянты';

  @override
  String get pinnedBoundaryMessage =>
      'Замацаваныя спісы застаюцца ўверсе. Скарыстайцеся меню, каб замацаваць або адмацаваць.';

  @override
  String get about => 'Пра праграму';

  @override
  String versionLabel(Object version) {
    return 'Версія $version';
  }

  @override
  String get builtBy => 'Распрацавана камандай Team Super Panda';

  @override
  String get privacy => 'Прыватнасць';

  @override
  String get privacyStatement =>
      'Pandoo захоўвае ўсё на гэтай прыладзе. Няма ўліковых запісаў, сеткавых запытаў і тэлеметрыі. Вашыя даныя ніколі не пакідаюць гэтую прыладу.';

  @override
  String get thirdPartyLicenses => 'Ліцэнзіі трэціх бакоў';

  @override
  String get sourceCode => 'Зыходны код';

  @override
  String get license => 'Ліцэнзія';

  @override
  String get mitLicense => 'Ліцэнзія MIT';

  @override
  String get settingsErrorTitle => 'Не ўдалося захаваць наладу';

  @override
  String get settingsErrorMessage =>
      'Змена была адменена. Паспрабуйце яшчэ раз.';

  @override
  String get undo => 'Адмяніць';

  @override
  String get itemDeleted => 'Элемент выдалены';

  @override
  String get completedItemsRemoved => 'Выкананыя элементы выдалены';

  @override
  String get listDeleted => 'Спіс выдалены';

  @override
  String get storageErrorTitle => 'Не ўдалося захаваць';

  @override
  String get storageErrorMessage =>
      'Змену не ўдалося захаваць. Паспрабуйце яшчэ раз.';

  @override
  String get startupErrorTitle => 'Не ўдалося адкрыць лакальнае сховішча';

  @override
  String get startupErrorMessage =>
      'Вашыя даныя ўсё яшчэ на гэтай прыладзе. Спачатку паспрабуйце яшчэ раз. Калі паўтор не дапамагае, скапіруйце дыягностыку або скіньце лакальныя даныя ў якасці апошняй меры.';

  @override
  String get retry => 'Паўтарыць';

  @override
  String get copyDiagnostics => 'Скапіраваць дыягностыку';

  @override
  String get diagnosticsCopied => 'Дыягностыка скапіравана';

  @override
  String get resetLocalData => 'Скінуць лакальныя даныя';

  @override
  String get resetConfirmTitle => 'Скінуць лакальныя даныя?';

  @override
  String get resetConfirmMessage =>
      'Гэта выдаліць усе спісы і налады на гэтай прыладзе, і гэта нельга будзе адмяніць. Спачатку скапіруйце дыягностыку, калі хочаце атрымаць дапамогу па аднаўленні даных.';

  @override
  String get nameTooLong => 'Назва павінна быць не даўжэй за 80 сімвалаў';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не ўдалося прачытаць $count элементаў',
      one: 'Не ўдалося прачытаць 1 элемент',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Не ўдалося прачытаць увесь файл даных';

  @override
  String get exportRawData => 'Экспартаваць сырыя даныя';

  @override
  String rawDataSaved(String path) {
    return 'Сырыя даныя захаваны ў $path';
  }

  @override
  String get rawDataExportFailed =>
      'Не ўдалося захаваць сырыя даныя. Паспрабуйце яшчэ раз.';

  @override
  String get deepLinkNotFoundTitle => 'Не ўдалося адкрыць спасылку';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Няма спіса з назвай \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Гэтага элемента больш няма ў \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Гэта не спасылка Pandoo';

  @override
  String get backup => 'Рэзервовая копія';

  @override
  String get storageUsed => 'Выкарыстанае сховішча';

  @override
  String get exportBackup => 'Экспартаваць рэзервовую копію';

  @override
  String get backupSavedTitle => 'Рэзервовая копія захавана';

  @override
  String backupSavedMessage(Object path) {
    return 'Захавана ў $path';
  }

  @override
  String get backupFailedMessage =>
      'Не ўдалося запісаць рэзервовую копію. Паспрабуйце яшчэ раз.';

  @override
  String get importBackup => 'Імпартаваць рэзервовую копію';

  @override
  String get importPreviewTitle => 'Імпартаваць рэзервовую копію';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Гэтая рэзервовая копія змяшчае $lists спісаў і $items элементаў.\n$newLists спісаў новыя, а $replacedLists ужо існуюць.\n$newItems элементаў новыя, а $replacedItems ужо існуюць.';
  }

  @override
  String get importReplaceHint =>
      'Замена выдаляе ўсе бягучыя спісы. Спачатку ствараецца рэзервовая копія.';

  @override
  String get importMerge => 'Аб\'яднаць';

  @override
  String get importReplace => 'Замяніць усё';

  @override
  String get importCompleteTitle => 'Імпарт завершаны';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Імпартавана $lists спісаў і $items элементаў.';
  }

  @override
  String get importFailedTitle => 'Не ўдалося імпартаваць';

  @override
  String get importFailedMessage =>
      'Не ўдалося імпартаваць рэзервовую копію. Вашыя спісы не зменены. Паспрабуйце яшчэ раз.';

  @override
  String get importRestoreFailedMessage =>
      'Імпарт не ўдаўся, і папярэднія спісы не ўдалося аднавіць. Імпартуйце рэзервовую копію, якую Pandoo захаваў перад гэтым імпартам.';

  @override
  String get exportCalendar => 'Экспартаваць каляндар';

  @override
  String get exportCsv => 'Экспарт CSV';

  @override
  String get csvFailedMessage =>
      'Не ўдалося запісаць файл. Паспрабуйце яшчэ раз.';

  @override
  String get csvShareFailedMessage =>
      'Не ўдалося абагуліць файл. Паспрабуйце яшчэ раз.';

  @override
  String get encryptExport => 'Шыфраваць рэзервовую копію';

  @override
  String get encryptExportWarning =>
      'Няма спосабу аднавіць страчаную парольную фразу. Калі вы яе забудзеце, копію немагчыма будзе адкрыць.';

  @override
  String get passphrase => 'Парольная фраза';

  @override
  String get confirmPassphrase => 'Пацвердзіце парольную фразу';

  @override
  String get passphraseMismatch => 'Парольныя фразы не супадаюць.';

  @override
  String get archive => 'Архіў';

  @override
  String get archiveEmpty => 'Няма архіўных элементаў';

  @override
  String get allArchivedTitle => 'Усе элементы ў архіве';

  @override
  String get restore => 'Аднавіць';

  @override
  String get permanentDelete => 'Выдаліць назаўсёды';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Выдаліць \"$listTitle\" назаўсёды? Гэта нельга адмяніць.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Завершана $completed з $total';
  }

  @override
  String get onboardingTitle1 => 'Вітаем у Pandoo';

  @override
  String get onboardingBody1 =>
      'Бясплатная прыватная праграма спісаў задач. Без уліковага запісу і без хмары.';

  @override
  String get onboardingTitle2 => 'Вашы спісы застаюцца на гэтай прыладзе';

  @override
  String get onboardingBody2 =>
      'Усё захоўваецца лакальна. Экспартуйце рэзервовую копію ў любы час.';

  @override
  String get onboardingTitle3 => 'Знаходзьце ўсё хутка';

  @override
  String get onboardingBody3 =>
      'Арганізоўвайце з дапамогай спісаў і тэгаў. Замацуйце спіс, каб ён заставаўся ўверсе.';

  @override
  String get onboardingNext => 'Далей';

  @override
  String get onboardingStart => 'Пачаць';

  @override
  String get onboardingSample => 'Пачаць з прыкладу спіса';

  @override
  String get onboardingSkip => 'Прапусціць';

  @override
  String get onboardingSwipeHint => 'Правядзіце, каб убачыць больш';

  @override
  String get sampleListName => 'Прадукты';

  @override
  String get sampleItemMilk => 'Малако';

  @override
  String get sampleItemEggs => 'Яйкі';

  @override
  String get sampleItemBread => 'Хлеб';

  @override
  String get sampleListAdded => 'Прыкладны спіс дададзены';

  @override
  String get emptyHomeTitle => 'Спісаў пакуль няма';

  @override
  String get emptyHomeBody => 'Стварыце спіс, каб пачаць.';

  @override
  String get emptyHomeCta => 'Стварыць спіс';

  @override
  String get emptyListTitle => 'Тут пакуль нічога няма';

  @override
  String get emptyListCta => 'Дадаць элемент';

  @override
  String get noResultsTitle => 'Няма вынікаў';

  @override
  String noResultsMessage(Object query) {
    return 'Няма элементаў, якія адпавядаюць \"$query\"';
  }

  @override
  String get clearSearch => 'Ачысціць пошук';

  @override
  String get dueDate => 'Тэрмін';

  @override
  String get dueTime => 'Час тэрміну';

  @override
  String get clearDueDate => 'Ачысціць тэрмін';

  @override
  String get sortByDueDate => 'Сартаваць па тэрміне';

  @override
  String get showArchived => 'Паказваць архіўныя';

  @override
  String get accentGreen => 'Зялёны';

  @override
  String get accentBlue => 'Сіні';

  @override
  String get accentPurple => 'Фіялетавы';

  @override
  String get accentOrange => 'Аранжавы';

  @override
  String get priority => 'Прыярытэт';

  @override
  String get priorityNone => 'Няма';

  @override
  String get priorityLow => 'Нізкі';

  @override
  String get priorityMedium => 'Сярэдні';

  @override
  String get priorityHigh => 'Высокі';

  @override
  String get sortByPriority => 'Сартаваць па прыярытэце';

  @override
  String get note => 'Нататка';

  @override
  String get searchIncludeNotes => 'Шукаць у нататках';

  @override
  String get dragToReorder => 'Перацягніце, каб змяніць парадак';

  @override
  String get tags => 'Тэгі';

  @override
  String get addTagsHint => 'Дадайце тэгі, падзяляючы іх коскамі';

  @override
  String get noTagsYet => 'Тэгаў пакуль няма';

  @override
  String get notificationPermissionTitle => 'Уключыць напаміны аб тэрмінах';

  @override
  String get notificationPermissionMessage =>
      'Pandoo можа нагадаць, калі надыходзіць час элемента з тэрмінам. Напаміны застаюцца на гэтай прыладзе.';

  @override
  String get notificationPermissionAction => 'Уключыць апавяшчэнні';

  @override
  String get agendaTitle => 'Сёння і хутка';

  @override
  String get todayTab => 'Сёння';

  @override
  String get upcomingTab => 'Хутка';

  @override
  String get nothingDueToday => 'На сёння нічога няма';

  @override
  String get noUpcomingItems => 'Няма будучых спраў';

  @override
  String get quickAddTitle => 'Хуткае даданне';

  @override
  String get quickAddHint => 'Задача, напр. заўтра 17:00';

  @override
  String get quickAddList => 'Спіс';

  @override
  String get quickAddNoDate => 'Без даты';

  @override
  String get quickAddSave => 'Дадаць';

  @override
  String get customizeList => 'Наладзіць спіс';

  @override
  String get listIcon => 'Значок';

  @override
  String get listColor => 'Колер';

  @override
  String get listDefault => 'Прадвызначана';

  @override
  String get save => 'Захаваць';

  @override
  String get addSubtask => 'Дадаць падзадачу';

  @override
  String get completeSubtasksTitle => 'Завяршыць падзадачы?';

  @override
  String get completeSubtasksAll => 'Завяршыць падзадачы';

  @override
  String get completeOnlyItem => 'Толькі гэты элемент';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count падзадач таксама будзе выдалена.',
      one: '1 падзадача таксама будзе выдалена.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Віджэт на галоўным экране';

  @override
  String get widgetSourceLabel => 'Віджэт паказвае';

  @override
  String get widgetSourceHint =>
      'Віджэт абнаўляецца, калі Pandoo адкрываецца або калі змяняюцца вашыя спісы.';

  @override
  String get repeat => 'Паўтарэнне';

  @override
  String get repeatEvery => 'Кожны';

  @override
  String get repeatDaily => 'Штодзённа';

  @override
  String get repeatWeekly => 'Штотыдзень';

  @override
  String get repeatMonthly => 'Штомесяц';

  @override
  String get repeatYearly => 'Штогод';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кожныя $count дзён',
      one: 'Кожны дзень',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кожныя $count тыдняў',
      one: 'Кожны тыдзень',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кожныя $count месяцаў',
      one: 'Кожны месяц',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кожныя $count гадоў',
      one: 'Кожны год',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Што новага';

  @override
  String get copyLink => 'Скапіраваць спасылку';

  @override
  String get linkCopied => 'Спасылка скапіравана';

  @override
  String get linkCopyFailed => 'Не ўдалося скапіраваць спасылку';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
