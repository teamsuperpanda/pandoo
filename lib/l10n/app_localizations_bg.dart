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
      other: '$count елемента',
      one: '1 елемент',
      zero: 'Няма елементи',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Настройки';

  @override
  String get theme => 'Тема';

  @override
  String get toggleTheme => 'Превключване на тема';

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
  String get nameCannotBeEmpty => 'Името не може да е празно';

  @override
  String get pin => 'Закачи';

  @override
  String get unpin => 'Откачи';

  @override
  String get animateAddButton => 'Анимация';

  @override
  String get hapticFeedback => 'Тактилна обратна връзка';

  @override
  String get searchItems => 'Търсене на елементи...';

  @override
  String completedItemLabel(Object title) {
    return 'Завършено: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Незавършено: $title';
  }

  @override
  String get reorderList => 'Пренареди списъка';

  @override
  String get pinnedList => 'Закачен списък';

  @override
  String get moreOptions => 'Още опции';

  @override
  String get pinnedBoundaryMessage =>
      'Закачените списъци остават отгоре. Използвайте менюто, за да закачите или откачите.';

  @override
  String get about => 'Относно';

  @override
  String versionLabel(Object version) {
    return 'Версия $version';
  }

  @override
  String get builtBy => 'Създадено от екипа на Team Super Panda';

  @override
  String get privacy => 'Поверителност';

  @override
  String get privacyStatement =>
      'Pandoo съхранява всичко на това устройство. Няма акаунти, мрежови заявки и телеметрия. Вашите данни никога не напускат устройството.';

  @override
  String get thirdPartyLicenses => 'Лицензи на трети страни';

  @override
  String get sourceCode => 'Изходен код';

  @override
  String get license => 'Лиценз';

  @override
  String get mitLicense => 'Лиценз MIT';

  @override
  String get settingsErrorTitle => 'Настройката не можа да бъде запазена';

  @override
  String get settingsErrorMessage =>
      'Промяната беше отменена. Опитайте отново.';

  @override
  String get undo => 'Отмени';

  @override
  String get itemDeleted => 'Елементът е изтрит';

  @override
  String get completedItemsRemoved => 'Завършените елементи са премахнати';

  @override
  String get listDeleted => 'Списъкът е изтрит';

  @override
  String get storageErrorTitle => 'Не можа да се запази';

  @override
  String get storageErrorMessage =>
      'Промяната не можа да бъде запазена. Опитайте отново.';

  @override
  String get startupErrorTitle => 'Локалното хранилище не можа да се отвори';

  @override
  String get startupErrorMessage =>
      'Данните ви все още са на това устройство. Първо опитайте отново. Ако повторните опити продължават да се провалят, копирайте диагностиката или нулирайте локалните данни в краен случай.';

  @override
  String get retry => 'Опитай отново';

  @override
  String get copyDiagnostics => 'Копирай диагностиката';

  @override
  String get diagnosticsCopied => 'Диагностиката е копирана';

  @override
  String get resetLocalData => 'Нулирай локалните данни';

  @override
  String get resetConfirmTitle => 'Да се нулират ли локалните данни?';

  @override
  String get resetConfirmMessage =>
      'Това изтрива всички списъци и настройки на това устройство и не може да бъде отменено. Първо копирайте диагностиката, ако искате помощ за възстановяване на данните.';

  @override
  String get nameTooLong => 'Името трябва да е с не повече от 80 знака';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента не можаха да бъдат прочетени',
      one: '1 елемент не можа да бъде прочетен',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Целият файл с данни не можа да бъде прочетен';

  @override
  String get exportRawData => 'Експортирай необработените данни';

  @override
  String rawDataSaved(String path) {
    return 'Необработените данни са запазени в $path';
  }

  @override
  String get rawDataExportFailed =>
      'Необработените данни не можаха да бъдат запазени. Опитайте отново.';

  @override
  String get deepLinkNotFoundTitle => 'Връзката не можа да се отвори';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Няма списък с име \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Този елемент вече не е в \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Това не е връзка към Pandoo';

  @override
  String get backup => 'Резервно копие';

  @override
  String get storageUsed => 'Използвано хранилище';

  @override
  String get exportBackup => 'Експортирай резервно копие';

  @override
  String get backupSavedTitle => 'Резервното копие е запазено';

  @override
  String backupSavedMessage(Object path) {
    return 'Запазено в $path';
  }

  @override
  String get backupFailedMessage =>
      'Резервното копие не можа да бъде записано. Опитайте отново.';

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
  String get allArchivedTitle => 'Всички елементи са архивирани';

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
  String get onboardingTitle1 => 'Добре дошли в Pandoo';

  @override
  String get onboardingBody1 =>
      'Безплатно приложение за списъци със задачи. Без профил и без облак.';

  @override
  String get onboardingTitle2 => 'Списъците ви остават на това устройство';

  @override
  String get onboardingBody2 =>
      'Всичко се пази локално. Експортирай резервно копие по всяко време.';

  @override
  String get onboardingTitle3 => 'Намирайте нещата бързо';

  @override
  String get onboardingBody3 =>
      'Организирайте със списъци и етикети. Закачете списък, за да остане отгоре.';

  @override
  String get onboardingNext => 'Напред';

  @override
  String get onboardingStart => 'Започни';

  @override
  String get onboardingSample => 'Започнете с примерен списък';

  @override
  String get onboardingSkip => 'Пропусни';

  @override
  String get onboardingSwipeHint => 'Плъзнете, за да видите повече';

  @override
  String get sampleListName => 'Хранителни стоки';

  @override
  String get sampleItemMilk => 'Мляко';

  @override
  String get sampleItemEggs => 'Яйца';

  @override
  String get sampleItemBread => 'Хляб';

  @override
  String get sampleListAdded => 'Добавен е примерен списък';

  @override
  String get emptyHomeTitle => 'Още няма списъци';

  @override
  String get emptyHomeBody => 'Създайте списък, за да започнете.';

  @override
  String get emptyHomeCta => 'Създай списък';

  @override
  String get emptyListTitle => 'Тук все още няма нищо';

  @override
  String get emptyListCta => 'Добави елемент';

  @override
  String get noResultsTitle => 'Няма резултати';

  @override
  String noResultsMessage(Object query) {
    return 'Няма елементи, отговарящи на \"$query\"';
  }

  @override
  String get clearSearch => 'Изчисти търсенето';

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
  String get widgetSectionTitle => 'Уиджет на началния екран';

  @override
  String get widgetSourceLabel => 'Уиджетът показва';

  @override
  String get widgetSourceHint =>
      'Уиджетът се обновява, когато Pandoo се отвори или когато списъците ви се променят.';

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

  @override
  String get whatsNew => 'Какво ново';

  @override
  String get copyLink => 'Копирай връзката';

  @override
  String get linkCopied => 'Връзката е копирана';

  @override
  String get linkCopyFailed => 'Връзката не можа да се копира';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
