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
      other: '$count элементов',
      one: '1 элемент',
      zero: 'Нет элементов',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Настройки';

  @override
  String get theme => 'Тема';

  @override
  String get toggleTheme => 'Переключить тему';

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
  String get nameCannotBeEmpty => 'Название не может быть пустым';

  @override
  String get pin => 'Закрепить';

  @override
  String get unpin => 'Открепить';

  @override
  String get animateAddButton => 'Анимация';

  @override
  String get hapticFeedback => 'Тактильная отдача';

  @override
  String get searchItems => 'Поиск элементов...';

  @override
  String completedItemLabel(Object title) {
    return 'Завершено: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Не завершено: $title';
  }

  @override
  String get reorderList => 'Изменить порядок';

  @override
  String get pinnedList => 'Закреплённый список';

  @override
  String get moreOptions => 'Дополнительные параметры';

  @override
  String get pinnedBoundaryMessage =>
      'Закреплённые списки остаются вверху. Используйте меню, чтобы закрепить или открепить.';

  @override
  String get about => 'О приложении';

  @override
  String versionLabel(Object version) {
    return 'Версия $version';
  }

  @override
  String get builtBy => 'Создано командой Team Super Panda';

  @override
  String get privacy => 'Конфиденциальность';

  @override
  String get privacyStatement =>
      'Pandoo хранит все данные на вашем устройстве. Здесь нет учётных записей, сетевых запросов и телеметрии. Ваши данные никогда не покидают устройство.';

  @override
  String get thirdPartyLicenses => 'Лицензии сторонних компонентов';

  @override
  String get sourceCode => 'Исходный код';

  @override
  String get license => 'Лицензия';

  @override
  String get mitLicense => 'Лицензия MIT';

  @override
  String get settingsErrorTitle => 'Не удалось сохранить настройку';

  @override
  String get settingsErrorMessage => 'Изменение отменено. Попробуйте ещё раз.';

  @override
  String get undo => 'Отменить';

  @override
  String get itemDeleted => 'Элемент удалён';

  @override
  String get completedItemsRemoved => 'Завершённые элементы удалены';

  @override
  String get listDeleted => 'Список удалён';

  @override
  String get storageErrorTitle => 'Не удалось сохранить';

  @override
  String get storageErrorMessage =>
      'Не удалось сохранить изменение. Попробуйте ещё раз.';

  @override
  String get startupErrorTitle => 'Не удалось открыть локальное хранилище';

  @override
  String get startupErrorMessage =>
      'Ваши данные по-прежнему на этом устройстве. Сначала повторите попытку. Если повторы не помогают, скопируйте диагностику или в крайнем случае сбросьте локальные данные.';

  @override
  String get retry => 'Повторить';

  @override
  String get copyDiagnostics => 'Копировать диагностику';

  @override
  String get diagnosticsCopied => 'Диагностика скопирована';

  @override
  String get resetLocalData => 'Сбросить локальные данные';

  @override
  String get resetConfirmTitle => 'Сбросить локальные данные?';

  @override
  String get resetConfirmMessage =>
      'Все списки и настройки на этом устройстве будут удалены без возможности отмены. Сначала скопируйте диагностику, если хотите получить помощь в восстановлении данных.';

  @override
  String get nameTooLong => 'Название должно быть не длиннее 80 символов';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элементов не удалось прочитать',
      one: '1 элемент не удалось прочитать',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Не удалось прочитать весь файл данных';

  @override
  String get exportRawData => 'Экспорт необработанных данных';

  @override
  String rawDataSaved(String path) {
    return 'Необработанные данные сохранены в $path';
  }

  @override
  String get rawDataExportFailed =>
      'Не удалось сохранить необработанные данные. Попробуйте ещё раз.';

  @override
  String get deepLinkNotFoundTitle => 'Не удалось открыть ссылку';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Нет списка с названием \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Этого элемента больше нет в \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Это не ссылка Pandoo';

  @override
  String get backup => 'Резервная копия';

  @override
  String get storageUsed => 'Используемое хранилище';

  @override
  String get exportBackup => 'Экспортировать резервную копию';

  @override
  String get backupSavedTitle => 'Резервная копия сохранена';

  @override
  String backupSavedMessage(Object path) {
    return 'Сохранено в $path';
  }

  @override
  String get backupFailedMessage =>
      'Не удалось записать резервную копию. Попробуйте ещё раз.';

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
  String get allArchivedTitle => 'Все элементы в архиве';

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
  String get onboardingTitle1 => 'Добро пожаловать в Pandoo';

  @override
  String get onboardingBody1 =>
      'Бесплатное и приватное приложение для списков задач. Без аккаунта и без облака.';

  @override
  String get onboardingTitle2 => 'Ваши списки остаются на этом устройстве';

  @override
  String get onboardingBody2 =>
      'Всё хранится локально. Экспортируйте резервную копию когда захотите.';

  @override
  String get onboardingTitle3 => 'Находите всё быстро';

  @override
  String get onboardingBody3 =>
      'Организуйте с помощью списков и тегов. Закрепите список, чтобы он оставался вверху.';

  @override
  String get onboardingNext => 'Далее';

  @override
  String get onboardingStart => 'Начать';

  @override
  String get onboardingSample => 'Начать с примера списка';

  @override
  String get onboardingSkip => 'Пропустить';

  @override
  String get onboardingSwipeHint => 'Смахните, чтобы увидеть больше';

  @override
  String get sampleListName => 'Продукты';

  @override
  String get sampleItemMilk => 'Молоко';

  @override
  String get sampleItemEggs => 'Яйца';

  @override
  String get sampleItemBread => 'Хлеб';

  @override
  String get sampleListAdded => 'Пример списка добавлен';

  @override
  String get emptyHomeTitle => 'Списков пока нет';

  @override
  String get emptyHomeBody => 'Создайте список, чтобы начать.';

  @override
  String get emptyHomeCta => 'Создать список';

  @override
  String get emptyListTitle => 'Здесь пока пусто';

  @override
  String get emptyListCta => 'Добавить элемент';

  @override
  String get noResultsTitle => 'Нет результатов';

  @override
  String noResultsMessage(Object query) {
    return 'Нет элементов, соответствующих \"$query\"';
  }

  @override
  String get clearSearch => 'Очистить поиск';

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
  String get widgetSectionTitle => 'Виджет на главном экране';

  @override
  String get widgetSourceLabel => 'Виджет показывает';

  @override
  String get widgetSourceHint =>
      'Виджет обновляется, когда открывается Pandoo или меняются ваши списки.';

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

  @override
  String get whatsNew => 'Что нового';

  @override
  String get copyLink => 'Копировать ссылку';

  @override
  String get linkCopied => 'Ссылка скопирована';

  @override
  String get linkCopyFailed => 'Не удалось скопировать ссылку';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
