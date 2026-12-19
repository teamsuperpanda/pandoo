// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Macedonian (`mk`).
class AppLocalizationsMk extends AppLocalizations {
  AppLocalizationsMk([String locale = 'mk']) : super(locale);

  @override
  String get appTitle => 'Пандо';

  @override
  String get renameList => 'Преименувај Листа';

  @override
  String get listName => 'Име на Листа';

  @override
  String get cancel => 'Откажи';

  @override
  String get rename => 'Преименувај';

  @override
  String get delete => 'Избриши';

  @override
  String get deleteList => 'Избриши Листа';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Дали сте сигурни дека сакате да ја избришете \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Исчисти Завршени Ставки';

  @override
  String get cleanConfirmation =>
      'Отстрани ги сите завршени ставки од оваа листа?';

  @override
  String get clean => 'Исчисти';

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
  String get settings => 'Поставки';

  @override
  String get theme => 'Тема';

  @override
  String get system => 'Систем';

  @override
  String get light => 'Светла';

  @override
  String get dark => 'Темна';

  @override
  String get close => 'Затвори';

  @override
  String get listExists => 'Листата Веќе Постои';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' веќе постои';
  }

  @override
  String get addNewList => 'Додај нова листа...';

  @override
  String get addNewItem => 'Додај нова ставка...';

  @override
  String get language => 'Јазик';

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
  String get importBackup => 'Увези резервна копија';

  @override
  String get importPreviewTitle => 'Увези резервна копија';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Оваа резервна копија има $lists списоци и $items ставки.\n$newLists списоци се нови, а $replacedLists веќе постојат.\n$newItems ставки се нови, а $replacedItems веќе постојат.';
  }

  @override
  String get importReplaceHint =>
      'Замената ги брише сите тековни списоци. Прво се зачувува резервна копија.';

  @override
  String get importMerge => 'Спој';

  @override
  String get importReplace => 'Замени сè';

  @override
  String get importCompleteTitle => 'Увозот е завршен';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Увезени $lists списоци и $items ставки.';
  }

  @override
  String get importFailedTitle => 'Увозот не успеа';

  @override
  String get importFailedMessage =>
      'Резервната копија не можеше да се увезе. Вашите списоци не се променети. Обидете се повторно.';

  @override
  String get importRestoreFailedMessage =>
      'Увозот не успеа и претходните списоци не можеа да се вратат. Увезете ја резервната копија што Pandoo ја зачува пред овој увоз.';

  @override
  String get exportCalendar => 'Извези календар';

  @override
  String get exportCsv => 'Извези CSV';

  @override
  String get csvFailedMessage =>
      'Датотеката не може да се запише. Обидете се повторно.';

  @override
  String get csvShareFailedMessage =>
      'Датотеката не може да се сподели. Обидете се повторно.';

  @override
  String get encryptExport => 'Шифрирај резервна копија';

  @override
  String get encryptExportWarning =>
      'Изгубената лозинка не може да се врати. Ако ја заборавите, резервната копија нема да може да се отвори.';

  @override
  String get passphrase => 'Лозинка';

  @override
  String get confirmPassphrase => 'Потврди лозинка';

  @override
  String get passphraseMismatch => 'Лозинките не се совпаѓаат.';

  @override
  String get archive => 'Архива';

  @override
  String get archiveEmpty => 'Нема архивирани ставки';

  @override
  String get restore => 'Врати';

  @override
  String get permanentDelete => 'Трајно избриши';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Да се избрише \"$listTitle\" трајно? Ова не може да се поврати.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Завршени $completed од $total';
  }

  @override
  String get firstRunHeadline => 'Добредојдовте во Pandoo';

  @override
  String get firstRunBody =>
      'Вашите листи остануваат на овој уред. Создајте една подолу, потоа закачете ја, преименувајте ја или избришете ја од нејзиното мени.';

  @override
  String get firstRunCreateList => 'Создај прва листа';

  @override
  String get firstRunSample => 'Започни со пример-листа';

  @override
  String get sampleListName => 'Намирници';

  @override
  String get sampleItemMilk => 'Млеко';

  @override
  String get sampleItemEggs => 'Јајца';

  @override
  String get sampleItemBread => 'Леб';

  @override
  String get firstRunSkip => 'Прескокни';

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
  String get noResultsTitle => 'Нема резултати';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Рок';

  @override
  String get dueTime => 'Време на рокот';

  @override
  String get clearDueDate => 'Исчисти рок';

  @override
  String get sortByDueDate => 'Подреди по рок';

  @override
  String get showArchived => 'Прикажи архивирани';

  @override
  String get accentGreen => 'Зелена';

  @override
  String get accentBlue => 'Сина';

  @override
  String get accentPurple => 'Виолетова';

  @override
  String get accentOrange => 'Портокалова';

  @override
  String get priority => 'Приоритет';

  @override
  String get priorityNone => 'Нема';

  @override
  String get priorityLow => 'Низок';

  @override
  String get priorityMedium => 'Среден';

  @override
  String get priorityHigh => 'Висок';

  @override
  String get sortByPriority => 'Подреди по приоритет';

  @override
  String get note => 'Белешка';

  @override
  String get searchIncludeNotes => 'Пребарај белешки';

  @override
  String get dragToReorder => 'Повлечете за прередување';

  @override
  String get tags => 'Ознаки';

  @override
  String get addTagsHint => 'Додајте ознаки одделени со запирки';

  @override
  String get noTagsYet => 'Сè уште нема ознаки';

  @override
  String get notificationPermissionTitle => 'Вклучи потсетници за рокови';

  @override
  String get notificationPermissionMessage =>
      'Pandoo може да ве потсети кога доаѓа времето на ставка со време. Потсетниците остануваат на овој уред.';

  @override
  String get notificationPermissionAction => 'Вклучи известувања';

  @override
  String get agendaTitle => 'Денес и претстојни';

  @override
  String get todayTab => 'Денес';

  @override
  String get upcomingTab => 'Претстојни';

  @override
  String get nothingDueToday => 'Денес ништо нема';

  @override
  String get noUpcomingItems => 'Нема претстојни ставки';

  @override
  String get quickAddTitle => 'Брзо додавање';

  @override
  String get quickAddHint => 'Задача, на пр. утре 17:00';

  @override
  String get quickAddList => 'Список';

  @override
  String get quickAddNoDate => 'Без датум';

  @override
  String get quickAddSave => 'Додај';

  @override
  String get customizeList => 'Приспособи ја листата';

  @override
  String get listIcon => 'Икона';

  @override
  String get listColor => 'Боја';

  @override
  String get listDefault => 'Стандардно';

  @override
  String get save => 'Зачувај';

  @override
  String get addSubtask => 'Додај подзадача';

  @override
  String get completeSubtasksTitle => 'Да се завршат подзадачите?';

  @override
  String get completeSubtasksAll => 'Заврши подзадачи';

  @override
  String get completeOnlyItem => 'Само оваа ставка';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подзадачи исто така ќе бидат избришани.',
      one: '1 подзадача исто така ќе биде избришана.',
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
  String get repeat => 'Повтори';

  @override
  String get repeatEvery => 'На секои';

  @override
  String get repeatDaily => 'Дневно';

  @override
  String get repeatWeekly => 'Неделно';

  @override
  String get repeatMonthly => 'Месечно';

  @override
  String get repeatYearly => 'Годишно';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На секои $count дена',
      one: 'Секој ден',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На секои $count недели',
      one: 'Секоја недела',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На секои $count месеци',
      one: 'Секој месец',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На секои $count години',
      one: 'Секоја година',
    );
    return '$_temp0';
  }
}
