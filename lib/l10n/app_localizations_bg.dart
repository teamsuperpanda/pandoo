// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get appTitle => 'Пандо';

  @override
  String get renameList => 'Преименувай Списък';

  @override
  String get listName => 'Име на Списък';

  @override
  String get cancel => 'Отказ';

  @override
  String get rename => 'Преименувай';

  @override
  String get delete => 'Изтрий';

  @override
  String get deleteList => 'Изтрий Списък';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Сигурни ли сте, че искате да изтриете \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Изчисти Завършените Елементи';

  @override
  String get cleanConfirmation =>
      'Премахване на всички завършени елементи от този списък?';

  @override
  String get clean => 'Изчисти';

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
  String get settings => 'Настройки';

  @override
  String get theme => 'Тема';

  @override
  String get system => 'Система';

  @override
  String get light => 'Светла';

  @override
  String get dark => 'Тъмна';

  @override
  String get close => 'Затвори';

  @override
  String get listExists => 'Списъкът Вече Съществува';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' вече съществува';
  }

  @override
  String get addNewList => 'Добави нов списък...';

  @override
  String get addNewItem => 'Добави нов елемент...';

  @override
  String get language => 'Език';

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
  String get importBackup => 'Импортиране на резервно копие';

  @override
  String get importPreviewTitle => 'Импортиране на резервно копие';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Това резервно копие има $lists списъка и $items елемента.\n$newLists списъка са нови, а $replacedLists вече съществуват.\n$newItems елемента са нови, а $replacedItems вече съществуват.';
  }

  @override
  String get importReplaceHint =>
      'Заместването изтрива всички текущи списъци. Първо се запазва резервно копие.';

  @override
  String get importMerge => 'Обединяване';

  @override
  String get importReplace => 'Замести всички';

  @override
  String get importCompleteTitle => 'Импортирането е завършено';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Импортирани $lists списъка и $items елемента.';
  }

  @override
  String get importFailedTitle => 'Импортирането не бе успешно';

  @override
  String get importFailedMessage =>
      'Резервното копие не можа да бъде импортирано. Списъците ви не са променени. Опитайте отново.';

  @override
  String get importRestoreFailedMessage =>
      'Импортирането се провали и предишните ви списъци не можаха да бъдат възстановени. Импортирайте резервното копие, което Pandoo запази преди това импортиране.';

  @override
  String get exportCalendar => 'Експортиране на календар';

  @override
  String get exportCsv => 'Експорт на CSV';

  @override
  String get csvFailedMessage =>
      'Файлът не можа да бъде записан. Опитайте отново.';

  @override
  String get csvShareFailedMessage =>
      'Файлът не можа да бъде споделен. Опитайте отново.';

  @override
  String get encryptExport => 'Шифроване на резервното копие';

  @override
  String get encryptExportWarning =>
      'Няма начин да се възстанови загубена парола. Ако я забравите, резервното копие не може да бъде отворено.';

  @override
  String get passphrase => 'Парола';

  @override
  String get confirmPassphrase => 'Потвърдете паролата';

  @override
  String get passphraseMismatch => 'Паролите не съвпадат.';

  @override
  String get archive => 'Архив';

  @override
  String get archiveEmpty => 'Няма архивирани елементи';

  @override
  String get restore => 'Възстанови';

  @override
  String get permanentDelete => 'Изтрий завинаги';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Да се изтрие ли \"$listTitle\" завинаги? Това не може да бъде отменено.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Завършени $completed от $total';
  }

  @override
  String get firstRunHeadline => 'Добре дошли в Pandoo';

  @override
  String get firstRunBody =>
      'Списъците ви остават на това устройство. Създайте списък по-долу, след което го закачете, преименувайте или изтрийте от менюто му.';

  @override
  String get firstRunCreateList => 'Създайте първия си списък';

  @override
  String get firstRunSample => 'Започнете с примерен списък';

  @override
  String get sampleListName => 'Хранителни стоки';

  @override
  String get sampleItemMilk => 'Мляко';

  @override
  String get sampleItemEggs => 'Яйца';

  @override
  String get sampleItemBread => 'Хляб';

  @override
  String get firstRunSkip => 'Пропусни';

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
  String get noResultsTitle => 'Няма резултати';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Срок';

  @override
  String get dueTime => 'Час на срока';

  @override
  String get clearDueDate => 'Изчистване на срока';

  @override
  String get sortByDueDate => 'Сортиране по срок';

  @override
  String get showArchived => 'Показване на архивираните';

  @override
  String get accentGreen => 'Зелено';

  @override
  String get accentBlue => 'Синьо';

  @override
  String get accentPurple => 'Лилаво';

  @override
  String get accentOrange => 'Оранжево';

  @override
  String get priority => 'Приоритет';

  @override
  String get priorityNone => 'Няма';

  @override
  String get priorityLow => 'Нисък';

  @override
  String get priorityMedium => 'Среден';

  @override
  String get priorityHigh => 'Висок';

  @override
  String get sortByPriority => 'Сортиране по приоритет';

  @override
  String get note => 'Бележка';

  @override
  String get searchIncludeNotes => 'Търсене в бележките';

  @override
  String get dragToReorder => 'Плъзнете за пренареждане';

  @override
  String get tags => 'Етикети';

  @override
  String get addTagsHint => 'Добавете етикети, разделени със запетаи';

  @override
  String get noTagsYet => 'Още няма етикети';

  @override
  String get notificationPermissionTitle =>
      'Включване на напомняния за срокове';

  @override
  String get notificationPermissionMessage =>
      'Pandoo може да ви напомни, когато настъпи часът на елемент със срок. Напомнянията остават на това устройство.';

  @override
  String get notificationPermissionAction => 'Включване на известията';

  @override
  String get agendaTitle => 'Днес и предстоящи';

  @override
  String get todayTab => 'Днес';

  @override
  String get upcomingTab => 'Предстоящи';

  @override
  String get nothingDueToday => 'Няма задачи за днес';

  @override
  String get noUpcomingItems => 'Няма предстоящи задачи';

  @override
  String get quickAddTitle => 'Бързо добавяне';

  @override
  String get quickAddHint => 'Задача, напр. утре 17:00';

  @override
  String get quickAddList => 'Списък';

  @override
  String get quickAddNoDate => 'Без дата';

  @override
  String get quickAddSave => 'Добави';

  @override
  String get customizeList => 'Персонализиране на списък';

  @override
  String get listIcon => 'Икона';

  @override
  String get listColor => 'Цвят';

  @override
  String get listDefault => 'По подразбиране';

  @override
  String get save => 'Запази';

  @override
  String get addSubtask => 'Добавяне на подзадача';

  @override
  String get completeSubtasksTitle => 'Завършване на подзадачите?';

  @override
  String get completeSubtasksAll => 'Завърши подзадачите';

  @override
  String get completeOnlyItem => 'Само този елемент';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подзадачи също ще бъдат изтрити.',
      one: '1 подзадача също ще бъде изтрита.',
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
  String get repeat => 'Повтаряне';

  @override
  String get repeatEvery => 'Всеки';

  @override
  String get repeatDaily => 'Ежедневно';

  @override
  String get repeatWeekly => 'Седмично';

  @override
  String get repeatMonthly => 'Месечно';

  @override
  String get repeatYearly => 'Годишно';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Всеки $count дни',
      one: 'Всеки ден',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Всяка $count седмици',
      one: 'Всяка седмица',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Всеки $count месеца',
      one: 'Всеки месец',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Всяка $count години',
      one: 'Всяка година',
    );
    return '$_temp0';
  }
}
