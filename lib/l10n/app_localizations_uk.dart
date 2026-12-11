// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'Панду';

  @override
  String get renameList => 'Перейменувати Список';

  @override
  String get listName => 'Назва Списку';

  @override
  String get cancel => 'Скасувати';

  @override
  String get rename => 'Перейменувати';

  @override
  String get delete => 'Видалити';

  @override
  String get deleteList => 'Видалити Список';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Ви впевнені, що хочете видалити \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Очистити Завершені Елементи';

  @override
  String get cleanConfirmation =>
      'Видалити всі завершені елементи з цього списку?';

  @override
  String get clean => 'Очистити';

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
  String get settings => 'Налаштування';

  @override
  String get theme => 'Тема';

  @override
  String get system => 'Система';

  @override
  String get light => 'Світла';

  @override
  String get dark => 'Темна';

  @override
  String get close => 'Закрити';

  @override
  String get listExists => 'Список Вже Існує';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' вже існує';
  }

  @override
  String get addNewList => 'Додати новий список...';

  @override
  String get addNewItem => 'Додати новий елемент...';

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
  String get importBackup => 'Імпортувати резервну копію';

  @override
  String get importPreviewTitle => 'Імпортувати резервну копію';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'У цій резервній копії $lists списків і $items елементів.\n$newLists списків нові, а $replacedLists уже існують.\n$newItems елементів нові, а $replacedItems уже існують.';
  }

  @override
  String get importReplaceHint =>
      'Заміна видаляє всі поточні списки. Спершу зберігається резервна копія.';

  @override
  String get importMerge => 'Об\'єднати';

  @override
  String get importReplace => 'Замінити все';

  @override
  String get importCompleteTitle => 'Імпорт завершено';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Імпортовано $lists списків і $items елементів.';
  }

  @override
  String get importFailedTitle => 'Не вдалося імпортувати';

  @override
  String get importFailedMessage =>
      'Не вдалося імпортувати резервну копію. Ваші списки не змінено. Спробуйте ще раз.';

  @override
  String get importRestoreFailedMessage =>
      'Імпорт не вдався, і попередні списки не вдалося відновити. Імпортуйте резервну копію, яку Pandoo зберіг перед цим імпортом.';

  @override
  String get exportCalendar => 'Експортувати календар';

  @override
  String get exportCsv => 'Експорт CSV';

  @override
  String get csvFailedMessage => 'Не вдалося записати файл. Спробуйте ще раз.';

  @override
  String get csvShareFailedMessage =>
      'Не вдалося поділитися файлом. Спробуйте ще раз.';

  @override
  String get encryptExport => 'Зашифрувати резервну копію';

  @override
  String get encryptExportWarning =>
      'Відновити втрачену парольну фразу неможливо. Якщо ви її забудете, резервну копію не можна буде відкрити.';

  @override
  String get passphrase => 'Парольна фраза';

  @override
  String get confirmPassphrase => 'Підтвердьте парольну фразу';

  @override
  String get passphraseMismatch => 'Парольні фрази не збігаються.';

  @override
  String get archive => 'Архів';

  @override
  String get archiveEmpty => 'Немає архівованих елементів';

  @override
  String get restore => 'Відновити';

  @override
  String get permanentDelete => 'Видалити назавжди';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Видалити \"$listTitle\" назавжди? Це неможливо скасувати.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Завершено $completed з $total';
  }

  @override
  String get firstRunHeadline => 'Ласкаво просимо до Pandoo';

  @override
  String get firstRunBody =>
      'Ваші списки залишаються на цьому пристрої. Створіть список нижче, а потім закріпіть, перейменуйте або видаліть його з меню.';

  @override
  String get firstRunCreateList => 'Створити перший список';

  @override
  String get firstRunSample => 'Почати з прикладу списку';

  @override
  String get sampleListName => 'Продукти';

  @override
  String get sampleItemMilk => 'Молоко';

  @override
  String get sampleItemEggs => 'Яйця';

  @override
  String get sampleItemBread => 'Хліб';

  @override
  String get firstRunSkip => 'Пропустити';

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
  String get noResultsTitle => 'Немає результатів';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Термін';

  @override
  String get dueTime => 'Час терміну';

  @override
  String get clearDueDate => 'Очистити термін';

  @override
  String get sortByDueDate => 'Сортувати за терміном';

  @override
  String get showArchived => 'Показати архівовані';

  @override
  String get accentGreen => 'Зелений';

  @override
  String get accentBlue => 'Синій';

  @override
  String get accentPurple => 'Фіолетовий';

  @override
  String get accentOrange => 'Помаранчевий';

  @override
  String get priority => 'Пріоритет';

  @override
  String get priorityNone => 'Немає';

  @override
  String get priorityLow => 'Низький';

  @override
  String get priorityMedium => 'Середній';

  @override
  String get priorityHigh => 'Високий';

  @override
  String get sortByPriority => 'Сортувати за пріоритетом';

  @override
  String get note => 'Нотатка';

  @override
  String get searchIncludeNotes => 'Шукати в нотатках';

  @override
  String get dragToReorder => 'Перетягніть, щоб змінити порядок';

  @override
  String get tags => 'Теги';

  @override
  String get addTagsHint => 'Додайте теги через кому';

  @override
  String get noTagsYet => 'Тегів ще немає';

  @override
  String get notificationPermissionTitle => 'Увімкнути нагадування про терміни';

  @override
  String get notificationPermissionMessage =>
      'Pandoo може нагадати, коли настане час елемента із зазначеним часом. Нагадування залишаються на цьому пристрої.';

  @override
  String get notificationPermissionAction => 'Увімкнути сповіщення';

  @override
  String get agendaTitle => 'Сьогодні й наступні';

  @override
  String get todayTab => 'Сьогодні';

  @override
  String get upcomingTab => 'Наступні';

  @override
  String get nothingDueToday => 'На сьогодні нічого немає';

  @override
  String get noUpcomingItems => 'Немає майбутніх завдань';

  @override
  String get quickAddTitle => 'Швидке додавання';

  @override
  String get quickAddHint => 'Завдання, напр. завтра 17:00';

  @override
  String get quickAddList => 'Список';

  @override
  String get quickAddNoDate => 'Без дати';

  @override
  String get quickAddSave => 'Додати';

  @override
  String get customizeList => 'Налаштувати список';

  @override
  String get listIcon => 'Значок';

  @override
  String get listColor => 'Колір';

  @override
  String get listDefault => 'Типовий';

  @override
  String get save => 'Зберегти';

  @override
  String get addSubtask => 'Додати підзавдання';

  @override
  String get completeSubtasksTitle => 'Завершити підзавдання?';

  @override
  String get completeSubtasksAll => 'Завершити підзавдання';

  @override
  String get completeOnlyItem => 'Лише цей елемент';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count підзавдань також буде видалено.',
      one: '1 підзавдання також буде видалено.',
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
  String get repeat => 'Повторювати';

  @override
  String get repeatEvery => 'Кожні';

  @override
  String get repeatDaily => 'Щодня';

  @override
  String get repeatWeekly => 'Щотижня';

  @override
  String get repeatMonthly => 'Щомісяця';

  @override
  String get repeatYearly => 'Щороку';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кожні $count дня',
      many: 'Кожні $count днів',
      few: 'Кожні $count дні',
      one: 'Щодня',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кожні $count тижня',
      many: 'Кожні $count тижнів',
      few: 'Кожні $count тижні',
      one: 'Щотижня',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кожні $count місяця',
      many: 'Кожні $count місяців',
      few: 'Кожні $count місяці',
      one: 'Щомісяця',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кожні $count року',
      many: 'Кожні $count років',
      few: 'Кожні $count роки',
      one: 'Щороку',
    );
    return '$_temp0';
  }
}
