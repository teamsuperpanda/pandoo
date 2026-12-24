// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get appTitle => 'Пандо';

  @override
  String get renameList => 'Преименуј Листу';

  @override
  String get listName => 'Име Листе';

  @override
  String get cancel => 'Откажи';

  @override
  String get rename => 'Преименуј';

  @override
  String get delete => 'Обриши';

  @override
  String get deleteList => 'Обриши Листу';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Да ли сте сигурни да желите да обришете \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Очисти Завршене Ставке';

  @override
  String get cleanConfirmation => 'Уклонити све завршене ставке са ове листе?';

  @override
  String get clean => 'Очисти';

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
  String get settings => 'Подешавања';

  @override
  String get theme => 'Тема';

  @override
  String get toggleTheme => 'Промени тему';

  @override
  String get system => 'Систем';

  @override
  String get light => 'Светла';

  @override
  String get dark => 'Тамна';

  @override
  String get close => 'Затвори';

  @override
  String get listExists => 'Листа Већ Постоји';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' већ постоји';
  }

  @override
  String get addNewList => 'Додај нову листу...';

  @override
  String get addNewItem => 'Додај нову ставку...';

  @override
  String get language => 'Језик';

  @override
  String get nameCannotBeEmpty => 'Назив не може бити празан';

  @override
  String get pin => 'Закачи';

  @override
  String get unpin => 'Откачи';

  @override
  String get animateAddButton => 'Анимација';

  @override
  String get hapticFeedback => 'Хаптична повратна информација';

  @override
  String get searchItems => 'Претражи ставке...';

  @override
  String completedItemLabel(Object title) {
    return 'Завршено: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Није завршено: $title';
  }

  @override
  String get reorderList => 'Промени редослед листе';

  @override
  String get pinnedList => 'Закачена листа';

  @override
  String get moreOptions => 'Више опција';

  @override
  String get pinnedBoundaryMessage =>
      'Закачене листе остају на врху. Користите мени да их закачите или откачите.';

  @override
  String get about => 'О апликацији';

  @override
  String versionLabel(Object version) {
    return 'Верзија $version';
  }

  @override
  String get builtBy => 'Направио тим Team Super Panda';

  @override
  String get privacy => 'Приватност';

  @override
  String get privacyStatement =>
      'Pandoo чува све на вашем уређају. Нема налога, мрежних захтева ни телеметрије. Ваши подаци никада не напуштају уређај.';

  @override
  String get thirdPartyLicenses => 'Лиценце трећих страна';

  @override
  String get sourceCode => 'Изворни код';

  @override
  String get license => 'Лиценца';

  @override
  String get mitLicense => 'MIT лиценца';

  @override
  String get settingsErrorTitle => 'Није могуће сачувати подешавање';

  @override
  String get settingsErrorMessage => 'Промена је враћена. Покушајте поново.';

  @override
  String get undo => 'Опозови';

  @override
  String get itemDeleted => 'Ставка је избрисана';

  @override
  String get completedItemsRemoved => 'Завршене ставке су уклоњене';

  @override
  String get listDeleted => 'Листа је избрисана';

  @override
  String get storageErrorTitle => 'Није могуће сачувати';

  @override
  String get storageErrorMessage =>
      'Промену није било могуће сачувати. Покушајте поново.';

  @override
  String get startupErrorTitle => 'Није могуће отворити локално складиште';

  @override
  String get startupErrorMessage =>
      'Ваши подаци су и даље на овом уређају. Прво покушајте поново. Ако понављање стално не успева, копирајте дијагностику или као последњу меру ресетујте локалне податке.';

  @override
  String get retry => 'Покушај поново';

  @override
  String get copyDiagnostics => 'Копирај дијагностику';

  @override
  String get diagnosticsCopied => 'Дијагностика је копирана';

  @override
  String get resetLocalData => 'Ресетуј локалне податке';

  @override
  String get resetConfirmTitle => 'Ресетовати локалне податке?';

  @override
  String get resetConfirmMessage =>
      'Ово брише сваку листу и подешавање на овом уређају и не може се опозвати. Прво копирајте дијагностику ако желите помоћ око опоравка података.';

  @override
  String get nameTooLong => 'Назив може имати највише 80 знакова';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ставки није могуће прочитати',
      one: '1 ставку није могуће прочитати',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Целу датотеку са подацима није могуће прочитати';

  @override
  String get exportRawData => 'Извези сирове податке';

  @override
  String rawDataSaved(String path) {
    return 'Сирови подаци су сачувани у $path';
  }

  @override
  String get rawDataExportFailed =>
      'Није могуће сачувати сирове податке. Покушајте поново.';

  @override
  String get deepLinkNotFoundTitle => 'Није могуће отворити везу';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Нема листе са називом \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Та ставка више није на листи \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'То није Pandoo веза';

  @override
  String get backup => 'Резервна копија';

  @override
  String get storageUsed => 'Искоришћени простор';

  @override
  String get exportBackup => 'Извези резервну копију';

  @override
  String get backupSavedTitle => 'Резервна копија је сачувана';

  @override
  String backupSavedMessage(Object path) {
    return 'Сачувано у $path';
  }

  @override
  String get backupFailedMessage =>
      'Резервну копију није могуће уписати. Покушајте поново.';

  @override
  String get importBackup => 'Увези резервну копију';

  @override
  String get importPreviewTitle => 'Увези резервну копију';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Ова резервна копија има $lists листа и $items ставки.\n$newLists листа су нова, а $replacedLists већ постоје.\n$newItems ставки су нове, а $replacedItems већ постоје.';
  }

  @override
  String get importReplaceHint =>
      'Замена брише све тренутне листе. Прво се чува резервна копија.';

  @override
  String get importMerge => 'Споји';

  @override
  String get importReplace => 'Замени све';

  @override
  String get importCompleteTitle => 'Увоз је завршен';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Увезено $lists листа и $items ставки.';
  }

  @override
  String get importFailedTitle => 'Увоз није успео';

  @override
  String get importFailedMessage =>
      'Резервну копију није било могуће увести. Ваше листе нису промењене. Покушајте поново.';

  @override
  String get importRestoreFailedMessage =>
      'Увоз није успео и претходне листе није било могуће вратити. Увезите резервну копију коју је Pandoo сачувао пре овог увоза.';

  @override
  String get exportCalendar => 'Извези календар';

  @override
  String get exportCsv => 'Извези CSV';

  @override
  String get csvFailedMessage =>
      'Није могуће сачувати датотеку. Покушајте поново.';

  @override
  String get csvShareFailedMessage =>
      'Није могуће поделити датотеку. Покушајте поново.';

  @override
  String get encryptExport => 'Шифрирај резервну копију';

  @override
  String get encryptExportWarning =>
      'Изгубљену лозинку није могуће вратити. Ако је заборавите, резервна копија се неће моћи отворити.';

  @override
  String get passphrase => 'Лозинка';

  @override
  String get confirmPassphrase => 'Потврди лозинку';

  @override
  String get passphraseMismatch => 'Лозинке се не поклапају.';

  @override
  String get archive => 'Архива';

  @override
  String get archiveEmpty => 'Нема архивираних ставки';

  @override
  String get allArchivedTitle => 'Све ставке су архивиране';

  @override
  String get restore => 'Врати';

  @override
  String get permanentDelete => 'Трајно избриши';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Трајно избрисати \"$listTitle\"? Ово се не може опозвати.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Завршено $completed од $total';
  }

  @override
  String get onboardingTitle1 => 'Добро дошли у Pandoo';

  @override
  String get onboardingBody1 =>
      'Бесплатна и приватна апликација за листе задатака. Без налога и без облака.';

  @override
  String get onboardingTitle2 => 'Ваше листе остају на овом уређају';

  @override
  String get onboardingBody2 =>
      'Све се чува локално. Извезите резервну копију кад год желите.';

  @override
  String get onboardingTitle3 => 'Брзо пронађите ствари';

  @override
  String get onboardingBody3 =>
      'Организујте помоћу листа и ознака. Закачите листу да остане на врху.';

  @override
  String get onboardingNext => 'Даље';

  @override
  String get onboardingStart => 'Почни';

  @override
  String get onboardingSample => 'Почни са примером листе';

  @override
  String get onboardingSkip => 'Прескочи';

  @override
  String get onboardingSwipeHint => 'Повуците за више';

  @override
  String get sampleListName => 'Намирнице';

  @override
  String get sampleItemMilk => 'Млеко';

  @override
  String get sampleItemEggs => 'Јаја';

  @override
  String get sampleItemBread => 'Хлеб';

  @override
  String get sampleListAdded => 'Додата је пример листа';

  @override
  String get emptyHomeTitle => 'Још нема листа';

  @override
  String get emptyHomeBody => 'Направите листу да бисте почели.';

  @override
  String get emptyHomeCta => 'Направи листу';

  @override
  String get emptyListTitle => 'Овде још нема ничега';

  @override
  String get emptyListCta => 'Додај ставку';

  @override
  String get noResultsTitle => 'Нема резултата';

  @override
  String noResultsMessage(Object query) {
    return 'Ниједна ставка не одговара упиту \"$query\"';
  }

  @override
  String get clearSearch => 'Обриши претрагу';

  @override
  String get dueDate => 'Рок';

  @override
  String get dueTime => 'Време рока';

  @override
  String get clearDueDate => 'Обриши рок';

  @override
  String get sortByDueDate => 'Сортирај по року';

  @override
  String get showArchived => 'Прикажи архивиране';

  @override
  String get accentGreen => 'Зелена';

  @override
  String get accentBlue => 'Плава';

  @override
  String get accentPurple => 'Љубичаста';

  @override
  String get accentOrange => 'Наранџаста';

  @override
  String get priority => 'Приоритет';

  @override
  String get priorityNone => 'Нема';

  @override
  String get priorityLow => 'Низак';

  @override
  String get priorityMedium => 'Средњи';

  @override
  String get priorityHigh => 'Висок';

  @override
  String get sortByPriority => 'Сортирај по приоритету';

  @override
  String get note => 'Белешка';

  @override
  String get searchIncludeNotes => 'Претражи белешке';

  @override
  String get dragToReorder => 'Prevucite da promenite redosled';

  @override
  String get tags => 'Ознаке';

  @override
  String get addTagsHint => 'Додајте ознаке одвојене зарезима';

  @override
  String get noTagsYet => 'Још нема ознака';

  @override
  String get notificationPermissionTitle => 'Укључи подсетнике за рокове';

  @override
  String get notificationPermissionMessage =>
      'Pandoo може да вас подсети када дође време ставке са временом. Подсетници остају на овом уређају.';

  @override
  String get notificationPermissionAction => 'Укључи обавештења';

  @override
  String get agendaTitle => 'Данас и предстојеће';

  @override
  String get todayTab => 'Данас';

  @override
  String get upcomingTab => 'Предстојеће';

  @override
  String get nothingDueToday => 'Данас нема ничега';

  @override
  String get noUpcomingItems => 'Нема предстојећих ставки';

  @override
  String get quickAddTitle => 'Брзо додавање';

  @override
  String get quickAddHint => 'Задатак, нпр. сутра 17:00';

  @override
  String get quickAddList => 'Листа';

  @override
  String get quickAddNoDate => 'Без датума';

  @override
  String get quickAddSave => 'Додај';

  @override
  String get customizeList => 'Прилагоди листу';

  @override
  String get listIcon => 'Икона';

  @override
  String get listColor => 'Боја';

  @override
  String get listDefault => 'Подразумевано';

  @override
  String get save => 'Сачувај';

  @override
  String get addSubtask => 'Додај подзадатак';

  @override
  String get completeSubtasksTitle => 'Завршити подзадатке?';

  @override
  String get completeSubtasksAll => 'Заврши подзадатке';

  @override
  String get completeOnlyItem => 'Само ова ставка';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подзадатака ће такође бити избрисано.',
      one: '1 подзадатак ће такође бити избрисан.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Виџет на почетном екрану';

  @override
  String get widgetSourceLabel => 'Виџет приказује';

  @override
  String get widgetSourceHint =>
      'Виџет се ажурира када се Pandoo отвори или када се ваше листе промене.';

  @override
  String get repeat => 'Понови';

  @override
  String get repeatEvery => 'Сваких';

  @override
  String get repeatDaily => 'Дневно';

  @override
  String get repeatWeekly => 'Недељно';

  @override
  String get repeatMonthly => 'Месечно';

  @override
  String get repeatYearly => 'Годишње';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сваких $count дана',
      one: 'Сваки дан',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сваких $count недеља',
      one: 'Сваке недеље',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сваких $count месеци',
      one: 'Сваког месеца',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сваких $count година',
      one: 'Сваке године',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Шта је ново';

  @override
  String get copyLink => 'Копирај везу';

  @override
  String get linkCopied => 'Веза је копирана';

  @override
  String get linkCopyFailed => 'Није могуће копирати везу';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
