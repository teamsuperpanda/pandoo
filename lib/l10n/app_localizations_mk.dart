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
      other: '$count ставки',
      one: '1 ставка',
      zero: 'Нема ставки',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Поставки';

  @override
  String get theme => 'Тема';

  @override
  String get toggleTheme => 'Смени тема';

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
  String get nameCannotBeEmpty => 'Името не може да биде празно';

  @override
  String get pin => 'Закачи';

  @override
  String get unpin => 'Откачи';

  @override
  String get animateAddButton => 'Анимација';

  @override
  String get hapticFeedback => 'Хаптична повратна информација';

  @override
  String get searchItems => 'Пребарај ставки...';

  @override
  String completedItemLabel(Object title) {
    return 'Завршено: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Незавршено: $title';
  }

  @override
  String get reorderList => 'Промени редослед на листата';

  @override
  String get pinnedList => 'Закачена листа';

  @override
  String get moreOptions => 'Повеќе опции';

  @override
  String get pinnedBoundaryMessage =>
      'Закачените листи остануваат на врвот. Користете го менито за да закачите или откачите.';

  @override
  String get about => 'За апликацијата';

  @override
  String versionLabel(Object version) {
    return 'Верзија $version';
  }

  @override
  String get builtBy => 'Изработено од тимот на Team Super Panda';

  @override
  String get privacy => 'Приватност';

  @override
  String get privacyStatement =>
      'Pandoo сè зачувува на овој уред. Нема сметки, мрежни барања ниту телеметрија. Вашите податоци никогаш не го напуштаат уредот.';

  @override
  String get thirdPartyLicenses => 'Лиценци на трети страни';

  @override
  String get sourceCode => 'Изворен код';

  @override
  String get license => 'Лиценца';

  @override
  String get mitLicense => 'Лиценца MIT';

  @override
  String get settingsErrorTitle => 'Поставката не можеше да се зачува';

  @override
  String get settingsErrorMessage =>
      'Промената е вратена. Обидете се повторно.';

  @override
  String get undo => 'Врати';

  @override
  String get itemDeleted => 'Ставката е избришана';

  @override
  String get completedItemsRemoved => 'Завршените ставки се отстранети';

  @override
  String get listDeleted => 'Листата е избришана';

  @override
  String get storageErrorTitle => 'Не можеше да се зачува';

  @override
  String get storageErrorMessage =>
      'Промената не можеше да се зачува. Обидете се повторно.';

  @override
  String get startupErrorTitle => 'Локалното складиште не можеше да се отвори';

  @override
  String get startupErrorMessage =>
      'Вашите податоци сè уште се на овој уред. Прво обидете се повторно. Ако повторните обиди продолжат да не успеваат, копирајте ја дијагностиката или ресетирајте ги локалните податоци како последно средство.';

  @override
  String get retry => 'Обиди се повторно';

  @override
  String get copyDiagnostics => 'Копирај дијагностика';

  @override
  String get diagnosticsCopied => 'Дијагностиката е копирана';

  @override
  String get resetLocalData => 'Ресетирај локални податоци';

  @override
  String get resetConfirmTitle => 'Да се ресетираат ли локалните податоци?';

  @override
  String get resetConfirmMessage =>
      'Ова ги брише сите листи и поставки на овој уред и не може да се врати. Прво копирајте ја дијагностиката ако сакате помош за враќање на податоците.';

  @override
  String get nameTooLong => 'Името може да има најмногу 80 знаци';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ставки не можеа да се прочитаат',
      one: '1 ставка не можеше да се прочита',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox =>
      'Целата датотека со податоци не можеше да се прочита';

  @override
  String get exportRawData => 'Извези сурови податоци';

  @override
  String rawDataSaved(String path) {
    return 'Суровите податоци се зачувани во $path';
  }

  @override
  String get rawDataExportFailed =>
      'Суровите податоци не можеа да се зачуваат. Обидете се повторно.';

  @override
  String get deepLinkNotFoundTitle => 'Врската не можеше да се отвори';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Нема листа со име \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Оваа ставка веќе не е во \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Ова не е врска на Pandoo';

  @override
  String get backup => 'Резервна копија';

  @override
  String get storageUsed => 'Искористено складиште';

  @override
  String get exportBackup => 'Извези резервна копија';

  @override
  String get backupSavedTitle => 'Резервната копија е зачувана';

  @override
  String backupSavedMessage(Object path) {
    return 'Зачувано во $path';
  }

  @override
  String get backupFailedMessage =>
      'Резервната копија не можеше да се запише. Обидете се повторно.';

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
  String get allArchivedTitle => 'Сите ставки се архивирани';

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
  String get onboardingTitle1 => 'Добредојдовте во Pandoo';

  @override
  String get onboardingBody1 =>
      'Бесплатна и приватна апликација за листи со задачи. Без сметка и без облак.';

  @override
  String get onboardingTitle2 => 'Вашите листи остануваат на овој уред';

  @override
  String get onboardingBody2 =>
      'Сè се зачувува локално. Извезете резервна копија кога сакате.';

  @override
  String get onboardingTitle3 => 'Пронајдете ги работите брзо';

  @override
  String get onboardingBody3 =>
      'Организирајте со листи и ознаки. Закачете листа за да остане на врвот.';

  @override
  String get onboardingNext => 'Следно';

  @override
  String get onboardingStart => 'Започни';

  @override
  String get onboardingSample => 'Започни со пример-листа';

  @override
  String get onboardingSkip => 'Прескокни';

  @override
  String get onboardingSwipeHint => 'Повлечете за да видите повеќе';

  @override
  String get sampleListName => 'Намирници';

  @override
  String get sampleItemMilk => 'Млеко';

  @override
  String get sampleItemEggs => 'Јајца';

  @override
  String get sampleItemBread => 'Леб';

  @override
  String get sampleListAdded => 'Додадена е пример-листа';

  @override
  String get emptyHomeTitle => 'Сè уште нема листи';

  @override
  String get emptyHomeBody => 'Создајте листа за да започнете.';

  @override
  String get emptyHomeCta => 'Создај листа';

  @override
  String get emptyListTitle => 'Овде сè уште нема ништо';

  @override
  String get emptyListCta => 'Додај ставка';

  @override
  String get noResultsTitle => 'Нема резултати';

  @override
  String noResultsMessage(Object query) {
    return 'Нема ставки што одговараат на \"$query\"';
  }

  @override
  String get clearSearch => 'Исчисти го пребарувањето';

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
  String get widgetSectionTitle => 'Виџет на почетниот екран';

  @override
  String get widgetSourceLabel => 'Виџетот прикажува';

  @override
  String get widgetSourceHint =>
      'Виџетот се ажурира кога ќе се отвори Pandoo или кога ќе се променат вашите листи.';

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

  @override
  String get whatsNew => 'Што е ново';

  @override
  String get copyLink => 'Копирај врска';

  @override
  String get linkCopied => 'Врската е копирана';

  @override
  String get linkCopyFailed => 'Врската не можеше да се копира';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
