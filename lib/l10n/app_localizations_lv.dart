// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Pārdēvēt Sarakstu';

  @override
  String get listName => 'Saraksta Nosaukums';

  @override
  String get cancel => 'Atcelt';

  @override
  String get rename => 'Pārdēvēt';

  @override
  String get delete => 'Dzēst';

  @override
  String get deleteList => 'Dzēst Sarakstu';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Vai tiešām vēlaties dzēst \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Notīrīt Pabeigtos Vienumus';

  @override
  String get cleanConfirmation =>
      'Noņemt visus pabeigtos vienumus no šī saraksta?';

  @override
  String get clean => 'Notīrīt';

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
  String get settings => 'Iestatījumi';

  @override
  String get theme => 'Tēma';

  @override
  String get system => 'Sistēma';

  @override
  String get light => 'Gaišs';

  @override
  String get dark => 'Tumšs';

  @override
  String get close => 'Aizvērt';

  @override
  String get listExists => 'Saraksts Jau Pastāv';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' jau pastāv';
  }

  @override
  String get addNewList => 'Pievienot jaunu sarakstu...';

  @override
  String get addNewItem => 'Pievienot jaunu vienumu...';

  @override
  String get language => 'Valoda';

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
  String get importBackup => 'Importēt dublējumu';

  @override
  String get importPreviewTitle => 'Importēt dublējumu';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Šajā dublējumā ir $lists saraksti un $items vienumi.\n$newLists saraksti ir jauni, un $replacedLists jau pastāv.\n$newItems vienumi ir jauni, un $replacedItems jau pastāv.';
  }

  @override
  String get importReplaceHint =>
      'Aizstāšana izdzēš visus pašreizējos sarakstus. Vispirms tiek saglabāts dublējums.';

  @override
  String get importMerge => 'Apvienot';

  @override
  String get importReplace => 'Aizstāt visu';

  @override
  String get importCompleteTitle => 'Imports pabeigts';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importēti $lists saraksti un $items vienumi.';
  }

  @override
  String get importFailedTitle => 'Imports neizdevās';

  @override
  String get importFailedMessage =>
      'Neizdevās importēt dublējumu. Jūsu saraksti nav mainīti. Mēģiniet vēlreiz.';

  @override
  String get importRestoreFailedMessage =>
      'Imports neizdevās, un iepriekšējos sarakstus nevarēja atjaunot. Importējiet dublējumu, ko Pandoo saglabāja pirms šī importa.';

  @override
  String get exportCalendar => 'Eksportēt kalendāru';

  @override
  String get exportCsv => 'Eksportēt CSV';

  @override
  String get csvFailedMessage => 'Neizdevās ierakstīt failu. Mēģiniet vēlreiz.';

  @override
  String get csvShareFailedMessage =>
      'Neizdevās kopīgot failu. Mēģiniet vēlreiz.';

  @override
  String get encryptExport => 'Šifrēt dublējumu';

  @override
  String get encryptExportWarning =>
      'Pazaudētu paroles frāzi nav iespējams atgūt. Ja to aizmirsīsiet, dublējumu nevarēs atvērt.';

  @override
  String get passphrase => 'Paroles frāze';

  @override
  String get confirmPassphrase => 'Apstipriniet paroles frāzi';

  @override
  String get passphraseMismatch => 'Paroles frāzes nesakrīt.';

  @override
  String get archive => 'Arhīvs';

  @override
  String get archiveEmpty => 'Nav arhivētu vienumu';

  @override
  String get restore => 'Atjaunot';

  @override
  String get permanentDelete => 'Dzēst neatgriezeniski';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Dzēst \"$listTitle\" neatgriezeniski? To nevar atsaukt.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Pabeigti $completed no $total';
  }

  @override
  String get firstRunHeadline => 'Laipni lūdzam Pandoo';

  @override
  String get firstRunBody =>
      'Jūsu saraksti paliek šajā ierīcē. Izveidojiet sarakstu zemāk, pēc tam piespraudiet, pārdēvējiet vai izdzēsiet to no tā izvēlnes.';

  @override
  String get firstRunCreateList => 'Izveidot pirmo sarakstu';

  @override
  String get firstRunSample => 'Sākt ar parauga sarakstu';

  @override
  String get sampleListName => 'Pārtika';

  @override
  String get sampleItemMilk => 'Piens';

  @override
  String get sampleItemEggs => 'Olas';

  @override
  String get sampleItemBread => 'Maize';

  @override
  String get firstRunSkip => 'Izlaist';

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
  String get noResultsTitle => 'Nav rezultātu';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Termiņš';

  @override
  String get dueTime => 'Termiņa laiks';

  @override
  String get clearDueDate => 'Notīrīt termiņu';

  @override
  String get sortByDueDate => 'Kārtot pēc termiņa';

  @override
  String get showArchived => 'Rādīt arhivētos';

  @override
  String get accentGreen => 'Zaļa';

  @override
  String get accentBlue => 'Zila';

  @override
  String get accentPurple => 'Violeta';

  @override
  String get accentOrange => 'Oranža';

  @override
  String get priority => 'Prioritāte';

  @override
  String get priorityNone => 'Nav';

  @override
  String get priorityLow => 'Zema';

  @override
  String get priorityMedium => 'Vidēja';

  @override
  String get priorityHigh => 'Augsta';

  @override
  String get sortByPriority => 'Kārtot pēc prioritātes';

  @override
  String get note => 'Piezīme';

  @override
  String get searchIncludeNotes => 'Meklēt piezīmēs';

  @override
  String get dragToReorder => 'Velciet, lai pārkārtotu';

  @override
  String get tags => 'Tagi';

  @override
  String get addTagsHint => 'Pievienojiet tagus, atdalot ar komatiem';

  @override
  String get noTagsYet => 'Vēl nav tagu';

  @override
  String get notificationPermissionTitle => 'Ieslēgt termiņu atgādinājumus';

  @override
  String get notificationPermissionMessage =>
      'Pandoo var atgādināt, kad pienācis laiks vienumam ar laiku. Atgādinājumi paliek šajā ierīcē.';

  @override
  String get notificationPermissionAction => 'Ieslēgt paziņojumus';

  @override
  String get agendaTitle => 'Šodien un gaidāmie';

  @override
  String get todayTab => 'Šodien';

  @override
  String get upcomingTab => 'Gaidāmie';

  @override
  String get nothingDueToday => 'Šodien nekas nav jādara';

  @override
  String get noUpcomingItems => 'Nav gaidāmo vienumu';

  @override
  String get quickAddTitle => 'Ātrā pievienošana';

  @override
  String get quickAddHint => 'Uzdevums, piem. rīt 17:00';

  @override
  String get quickAddList => 'Saraksts';

  @override
  String get quickAddNoDate => 'Bez datuma';

  @override
  String get quickAddSave => 'Pievienot';

  @override
  String get customizeList => 'Pielāgot sarakstu';

  @override
  String get listIcon => 'Ikona';

  @override
  String get listColor => 'Krāsa';

  @override
  String get listDefault => 'Noklusējums';

  @override
  String get save => 'Saglabāt';

  @override
  String get addSubtask => 'Pievienot apakšuzdevumu';

  @override
  String get completeSubtasksTitle => 'Pabeigt apakšuzdevumus?';

  @override
  String get completeSubtasksAll => 'Pabeigt apakšuzdevumus';

  @override
  String get completeOnlyItem => 'Tikai šis elements';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Arī $count apakšuzdevumi tiks dzēsti.',
      one: 'Arī 1 apakšuzdevums tiks dzēsts.',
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
  String get repeat => 'Atkārtot';

  @override
  String get repeatEvery => 'Ik pēc';

  @override
  String get repeatDaily => 'Katru dienu';

  @override
  String get repeatWeekly => 'Katru nedēļu';

  @override
  String get repeatMonthly => 'Katru mēnesi';

  @override
  String get repeatYearly => 'Katru gadu';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ik pēc $count dienām',
      one: 'Katru dienu',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ik pēc $count nedēļām',
      one: 'Katru nedēļu',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ik pēc $count mēnešiem',
      one: 'Katru mēnesi',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ik pēc $count gadiem',
      one: 'Katru gadu',
    );
    return '$_temp0';
  }
}
