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
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Налады';

  @override
  String get theme => 'Тэма';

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
  String get firstRunHeadline => 'Вітаем у Pandoo';

  @override
  String get firstRunBody =>
      'Вашы спісы застаюцца на гэтай прыладзе. Стварыце адзін ніжэй, затым замацуйце, перайменуйце або выдаліце яго з меню.';

  @override
  String get firstRunCreateList => 'Стварыць першы спіс';

  @override
  String get firstRunSample => 'Пачаць з прыкладу спіса';

  @override
  String get sampleListName => 'Прадукты';

  @override
  String get sampleItemMilk => 'Малако';

  @override
  String get sampleItemEggs => 'Яйкі';

  @override
  String get sampleItemBread => 'Хлеб';

  @override
  String get firstRunSkip => 'Прапусціць';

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
  String get noResultsTitle => 'Няма вынікаў';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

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
  String get widgetSectionTitle => 'Home-screen widget';

  @override
  String get widgetSourceLabel => 'Widget shows';

  @override
  String get widgetSourceHint =>
      'The widget updates when Pandoo opens or your lists change.';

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
}
