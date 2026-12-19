// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Пандо';

  @override
  String get renameList => 'Переименовать Список';

  @override
  String get listName => 'Название Списка';

  @override
  String get cancel => 'Отмена';

  @override
  String get rename => 'Переименовать';

  @override
  String get delete => 'Удалить';

  @override
  String get deleteList => 'Удалить Список';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Вы уверены, что хотите удалить \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Очистить Завершенные Элементы';

  @override
  String get cleanConfirmation =>
      'Удалить все завершенные элементы из этого списка?';

  @override
  String get clean => 'Очистить';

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
  String get light => 'Светлая';

  @override
  String get dark => 'Темная';

  @override
  String get close => 'Закрыть';

  @override
  String get listExists => 'Список Уже Существует';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' уже существует';
  }

  @override
  String get addNewList => 'Добавить новый список...';

  @override
  String get addNewItem => 'Добавить новый элемент...';

  @override
  String get language => 'Язык';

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
  String get importBackup => 'Импортировать резервную копию';

  @override
  String get importPreviewTitle => 'Импортировать резервную копию';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'В этой резервной копии $lists списков и $items элементов.\n$newLists списков новые, а $replacedLists уже существуют.\n$newItems элементов новые, а $replacedItems уже существуют.';
  }

  @override
  String get importReplaceHint =>
      'Замена удаляет все текущие списки. Сначала сохраняется резервная копия.';

  @override
  String get importMerge => 'Объединить';

  @override
  String get importReplace => 'Заменить всё';

  @override
  String get importCompleteTitle => 'Импорт завершён';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Импортировано $lists списков и $items элементов.';
  }

  @override
  String get importFailedTitle => 'Не удалось импортировать';

  @override
  String get importFailedMessage =>
      'Не удалось импортировать резервную копию. Ваши списки не изменены. Повторите попытку.';

  @override
  String get importRestoreFailedMessage =>
      'Импорт не удался, и предыдущие списки не удалось восстановить. Импортируйте резервную копию, которую Pandoo сохранил перед этим импортом.';

  @override
  String get exportCalendar => 'Экспорт календаря';

  @override
  String get exportCsv => 'Экспорт CSV';

  @override
  String get csvFailedMessage =>
      'Не удалось записать файл. Попробуйте ещё раз.';

  @override
  String get csvShareFailedMessage =>
      'Не удалось поделиться файлом. Попробуйте ещё раз.';

  @override
  String get encryptExport => 'Зашифровать резервную копию';

  @override
  String get encryptExportWarning =>
      'Восстановить утраченную парольную фразу невозможно. Если вы её забудете, резервную копию нельзя будет открыть.';

  @override
  String get passphrase => 'Парольная фраза';

  @override
  String get confirmPassphrase => 'Подтвердите парольную фразу';

  @override
  String get passphraseMismatch => 'Парольные фразы не совпадают.';

  @override
  String get archive => 'Архив';

  @override
  String get archiveEmpty => 'Нет архивных элементов';

  @override
  String get restore => 'Восстановить';

  @override
  String get permanentDelete => 'Удалить навсегда';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Удалить \"$listTitle\" навсегда? Это нельзя отменить.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Завершено $completed из $total';
  }

  @override
  String get firstRunHeadline => 'Добро пожаловать в Pandoo';

  @override
  String get firstRunBody =>
      'Ваши списки остаются на этом устройстве. Создайте список ниже, а затем закрепите, переименуйте или удалите его из меню.';

  @override
  String get firstRunCreateList => 'Создать первый список';

  @override
  String get firstRunSample => 'Начать с примера списка';

  @override
  String get sampleListName => 'Продукты';

  @override
  String get sampleItemMilk => 'Молоко';

  @override
  String get sampleItemEggs => 'Яйца';

  @override
  String get sampleItemBread => 'Хлеб';

  @override
  String get firstRunSkip => 'Пропустить';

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
  String get noResultsTitle => 'Нет результатов';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Срок';

  @override
  String get dueTime => 'Время срока';

  @override
  String get clearDueDate => 'Очистить срок';

  @override
  String get sortByDueDate => 'Сортировать по сроку';

  @override
  String get showArchived => 'Показать архивные';

  @override
  String get accentGreen => 'Зелёный';

  @override
  String get accentBlue => 'Синий';

  @override
  String get accentPurple => 'Фиолетовый';

  @override
  String get accentOrange => 'Оранжевый';

  @override
  String get priority => 'Приоритет';

  @override
  String get priorityNone => 'Нет';

  @override
  String get priorityLow => 'Низкий';

  @override
  String get priorityMedium => 'Средний';

  @override
  String get priorityHigh => 'Высокий';

  @override
  String get sortByPriority => 'Сортировать по приоритету';

  @override
  String get note => 'Заметка';

  @override
  String get searchIncludeNotes => 'Искать в заметках';

  @override
  String get dragToReorder => 'Перетащите, чтобы изменить порядок';

  @override
  String get tags => 'Теги';

  @override
  String get addTagsHint => 'Добавьте теги через запятую';

  @override
  String get noTagsYet => 'Тегов пока нет';

  @override
  String get notificationPermissionTitle => 'Включить напоминания о сроках';

  @override
  String get notificationPermissionMessage =>
      'Pandoo может напомнить, когда наступит время элемента с указанным временем. Напоминания остаются на этом устройстве.';

  @override
  String get notificationPermissionAction => 'Включить уведомления';

  @override
  String get agendaTitle => 'Сегодня и предстоящие';

  @override
  String get todayTab => 'Сегодня';

  @override
  String get upcomingTab => 'Предстоящие';

  @override
  String get nothingDueToday => 'На сегодня ничего нет';

  @override
  String get noUpcomingItems => 'Нет предстоящих задач';

  @override
  String get quickAddTitle => 'Быстрое добавление';

  @override
  String get quickAddHint => 'Задача, напр. завтра 17:00';

  @override
  String get quickAddList => 'Список';

  @override
  String get quickAddNoDate => 'Без даты';

  @override
  String get quickAddSave => 'Добавить';

  @override
  String get customizeList => 'Настроить список';

  @override
  String get listIcon => 'Значок';

  @override
  String get listColor => 'Цвет';

  @override
  String get listDefault => 'По умолчанию';

  @override
  String get save => 'Сохранить';

  @override
  String get addSubtask => 'Добавить подзадачу';

  @override
  String get completeSubtasksTitle => 'Завершить подзадачи?';

  @override
  String get completeSubtasksAll => 'Завершить подзадачи';

  @override
  String get completeOnlyItem => 'Только этот элемент';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подзадач также будет удалено.',
      one: '1 подзадача также будет удалена.',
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
  String get repeat => 'Повторять';

  @override
  String get repeatEvery => 'Каждые';

  @override
  String get repeatDaily => 'Ежедневно';

  @override
  String get repeatWeekly => 'Еженедельно';

  @override
  String get repeatMonthly => 'Ежемесячно';

  @override
  String get repeatYearly => 'Ежегодно';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Каждые $count дня',
      many: 'Каждые $count дней',
      few: 'Каждые $count дня',
      one: 'Каждый день',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Каждые $count недели',
      many: 'Каждые $count недель',
      few: 'Каждые $count недели',
      one: 'Каждую неделю',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Каждые $count месяца',
      many: 'Каждые $count месяцев',
      few: 'Каждые $count месяца',
      one: 'Каждый месяц',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Каждые $count года',
      many: 'Каждые $count лет',
      few: 'Каждые $count года',
      one: 'Каждый год',
    );
    return '$_temp0';
  }
}
