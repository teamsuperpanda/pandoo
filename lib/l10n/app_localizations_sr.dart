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
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Подешавања';

  @override
  String get theme => 'Тема';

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
  String get firstRunHeadline => 'Добро дошли у Pandoo';

  @override
  String get firstRunBody =>
      'Ваше листе остају на овом уређају. Направите једну испод, затим је закачите, преименујте или избришите из њеног менија.';

  @override
  String get firstRunCreateList => 'Направи прву листу';

  @override
  String get firstRunSample => 'Почни са примером листе';

  @override
  String get sampleListName => 'Намирнице';

  @override
  String get sampleItemMilk => 'Млеко';

  @override
  String get sampleItemEggs => 'Јаја';

  @override
  String get sampleItemBread => 'Хлеб';

  @override
  String get firstRunSkip => 'Прескочи';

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
  String get noResultsTitle => 'Нема резултата';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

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
  String get widgetSectionTitle => 'Home-screen widget';

  @override
  String get widgetSourceLabel => 'Widget shows';

  @override
  String get widgetSourceHint =>
      'The widget updates when Pandoo opens or your lists change.';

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
}
