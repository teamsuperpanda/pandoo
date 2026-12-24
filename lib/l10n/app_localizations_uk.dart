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
      other: '$count елементів',
      one: '1 елемент',
      zero: 'Немає елементів',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Налаштування';

  @override
  String get theme => 'Тема';

  @override
  String get toggleTheme => 'Змінити тему';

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
  String get nameCannotBeEmpty => 'Назва не може бути порожньою';

  @override
  String get pin => 'Закріпити';

  @override
  String get unpin => 'Відкріпити';

  @override
  String get animateAddButton => 'Анімація';

  @override
  String get hapticFeedback => 'Тактильний відгук';

  @override
  String get searchItems => 'Пошук елементів...';

  @override
  String completedItemLabel(Object title) {
    return 'Завершено: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Не завершено: $title';
  }

  @override
  String get reorderList => 'Змінити порядок списку';

  @override
  String get pinnedList => 'Закріплений список';

  @override
  String get moreOptions => 'Більше параметрів';

  @override
  String get pinnedBoundaryMessage =>
      'Закріплені списки завжди вгорі. Закріпіть або відкріпіть їх через меню.';

  @override
  String get about => 'Про програму';

  @override
  String versionLabel(Object version) {
    return 'Версія $version';
  }

  @override
  String get builtBy => 'Створено командою Team Super Panda';

  @override
  String get privacy => 'Конфіденційність';

  @override
  String get privacyStatement =>
      'Pandoo зберігає всі дані на вашому пристрої. Тут немає облікових записів, мережевих запитів чи телеметрії. Ваші дані ніколи не покидають пристрій.';

  @override
  String get thirdPartyLicenses => 'Ліцензії сторонніх компонентів';

  @override
  String get sourceCode => 'Вихідний код';

  @override
  String get license => 'Ліцензія';

  @override
  String get mitLicense => 'Ліцензія MIT';

  @override
  String get settingsErrorTitle => 'Не вдалося зберегти налаштування';

  @override
  String get settingsErrorMessage => 'Зміну скасовано. Спробуйте ще раз.';

  @override
  String get undo => 'Відмінити';

  @override
  String get itemDeleted => 'Елемент видалено';

  @override
  String get completedItemsRemoved => 'Завершені елементи видалено';

  @override
  String get listDeleted => 'Список видалено';

  @override
  String get storageErrorTitle => 'Не вдалося зберегти';

  @override
  String get storageErrorMessage =>
      'Не вдалося зберегти зміну. Спробуйте ще раз.';

  @override
  String get startupErrorTitle => 'Не вдалося відкрити локальне сховище';

  @override
  String get startupErrorMessage =>
      'Ваші дані все ще на цьому пристрої. Спершу повторіть спробу. Якщо повторні спроби не допомагають, скопіюйте діагностику або в крайньому разі скиньте локальні дані.';

  @override
  String get retry => 'Повторити';

  @override
  String get copyDiagnostics => 'Копіювати діагностику';

  @override
  String get diagnosticsCopied => 'Діагностику скопійовано';

  @override
  String get resetLocalData => 'Скинути локальні дані';

  @override
  String get resetConfirmTitle => 'Скинути локальні дані?';

  @override
  String get resetConfirmMessage =>
      'Це видалить усі списки й налаштування на цьому пристрої, і скасувати це буде неможливо. Спершу скопіюйте діагностику, якщо хочете отримати допомогу з відновленням даних.';

  @override
  String get nameTooLong => 'Назва має містити не більше 80 символів';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елементів не вдалося прочитати',
      one: '1 елемент не вдалося прочитати',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Не вдалося прочитати весь файл даних';

  @override
  String get exportRawData => 'Експортувати необроблені дані';

  @override
  String rawDataSaved(String path) {
    return 'Необроблені дані збережено в $path';
  }

  @override
  String get rawDataExportFailed =>
      'Не вдалося зберегти необроблені дані. Спробуйте ще раз.';

  @override
  String get deepLinkNotFoundTitle => 'Не вдалося відкрити посилання';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Немає списку з назвою \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Цього елемента більше немає в \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Це не посилання Pandoo';

  @override
  String get backup => 'Резервна копія';

  @override
  String get storageUsed => 'Використане сховище';

  @override
  String get exportBackup => 'Експортувати резервну копію';

  @override
  String get backupSavedTitle => 'Резервну копію збережено';

  @override
  String backupSavedMessage(Object path) {
    return 'Збережено в $path';
  }

  @override
  String get backupFailedMessage =>
      'Не вдалося записати резервну копію. Спробуйте ще раз.';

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
  String get allArchivedTitle => 'Усі елементи в архіві';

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
  String get onboardingTitle1 => 'Ласкаво просимо до Pandoo';

  @override
  String get onboardingBody1 =>
      'Безкоштовний і приватний застосунок для списків завдань. Без облікового запису й без хмари.';

  @override
  String get onboardingTitle2 => 'Ваші списки залишаються на цьому пристрої';

  @override
  String get onboardingBody2 =>
      'Усе зберігається локально. Експортуйте резервну копію коли завгодно.';

  @override
  String get onboardingTitle3 => 'Знаходьте все швидко';

  @override
  String get onboardingBody3 =>
      'Упорядковуйте за допомогою списків і тегів. Закріпіть список, щоб він залишався вгорі.';

  @override
  String get onboardingNext => 'Далі';

  @override
  String get onboardingStart => 'Почати';

  @override
  String get onboardingSample => 'Почати з прикладу списку';

  @override
  String get onboardingSkip => 'Пропустити';

  @override
  String get onboardingSwipeHint => 'Проведіть, щоб побачити більше';

  @override
  String get sampleListName => 'Продукти';

  @override
  String get sampleItemMilk => 'Молоко';

  @override
  String get sampleItemEggs => 'Яйця';

  @override
  String get sampleItemBread => 'Хліб';

  @override
  String get sampleListAdded => 'Додано приклад списку';

  @override
  String get emptyHomeTitle => 'Списків ще немає';

  @override
  String get emptyHomeBody => 'Створіть список, щоб почати.';

  @override
  String get emptyHomeCta => 'Створити список';

  @override
  String get emptyListTitle => 'Тут ще нічого немає';

  @override
  String get emptyListCta => 'Додати елемент';

  @override
  String get noResultsTitle => 'Немає результатів';

  @override
  String noResultsMessage(Object query) {
    return 'Немає елементів, що відповідають \"$query\"';
  }

  @override
  String get clearSearch => 'Очистити пошук';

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
  String get widgetSectionTitle => 'Віджет на головному екрані';

  @override
  String get widgetSourceLabel => 'Віджет показує';

  @override
  String get widgetSourceHint =>
      'Віджет оновлюється, коли відкривається Pandoo або змінюються ваші списки.';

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

  @override
  String get whatsNew => 'Що нового';

  @override
  String get copyLink => 'Копіювати посилання';

  @override
  String get linkCopied => 'Посилання скопійовано';

  @override
  String get linkCopyFailed => 'Не вдалося скопіювати посилання';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
