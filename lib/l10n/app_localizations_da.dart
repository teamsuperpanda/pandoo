// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Omdøb Liste';

  @override
  String get listName => 'Listenavn';

  @override
  String get cancel => 'Annuller';

  @override
  String get rename => 'Omdøb';

  @override
  String get delete => 'Slet';

  @override
  String get deleteList => 'Slet Liste';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Er du sikker på, at du vil slette \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Ryd Færdige Elementer';

  @override
  String get cleanConfirmation =>
      'Fjern alle færdige elementer fra denne liste?';

  @override
  String get clean => 'Ryd';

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
  String get settings => 'Indstillinger';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'System';

  @override
  String get light => 'Lys';

  @override
  String get dark => 'Mørk';

  @override
  String get close => 'Luk';

  @override
  String get listExists => 'Listen Findes Allerede';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' findes allerede';
  }

  @override
  String get addNewList => 'Tilføj ny liste...';

  @override
  String get addNewItem => 'Tilføj nyt element...';

  @override
  String get language => 'Sprog';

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
  String get importBackup => 'Importér sikkerhedskopi';

  @override
  String get importPreviewTitle => 'Importér sikkerhedskopi';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Denne sikkerhedskopi har $lists lister og $items elementer.\n$newLists lister er nye, og $replacedLists findes allerede.\n$newItems elementer er nye, og $replacedItems findes allerede.';
  }

  @override
  String get importReplaceHint =>
      'Erstatning sletter alle nuværende lister. Der gemmes først en sikkerhedskopi.';

  @override
  String get importMerge => 'Flet';

  @override
  String get importReplace => 'Erstat alle';

  @override
  String get importCompleteTitle => 'Import fuldført';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importerede $lists lister og $items elementer.';
  }

  @override
  String get importFailedTitle => 'Import mislykkedes';

  @override
  String get importFailedMessage =>
      'Sikkerhedskopien kunne ikke importeres. Dine lister er ikke ændret. Prøv igen.';

  @override
  String get importRestoreFailedMessage =>
      'Importen mislykkedes, og dine tidligere lister kunne ikke gendannes. Importér den sikkerhedskopi, som Pandoo gemte før denne import.';

  @override
  String get exportCalendar => 'Eksportér kalender';

  @override
  String get exportCsv => 'Eksporter CSV';

  @override
  String get csvFailedMessage => 'Filen kunne ikke skrives. Prøv igen.';

  @override
  String get csvShareFailedMessage => 'Filen kunne ikke deles. Prøv igen.';

  @override
  String get encryptExport => 'Kryptér backup';

  @override
  String get encryptExportWarning =>
      'Der er ingen måde at gendanne en mistet adgangsfrase. Hvis du glemmer den, kan backuppen ikke åbnes.';

  @override
  String get passphrase => 'Adgangsfrase';

  @override
  String get confirmPassphrase => 'Bekræft adgangsfrase';

  @override
  String get passphraseMismatch => 'Adgangsfraserne er ikke ens.';

  @override
  String get archive => 'Arkiv';

  @override
  String get archiveEmpty => 'Ingen arkiverede elementer';

  @override
  String get restore => 'Gendan';

  @override
  String get permanentDelete => 'Slet permanent';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Vil du slette \"$listTitle\" permanent? Dette kan ikke fortrydes.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed af $total fuldført';
  }

  @override
  String get firstRunHeadline => 'Velkommen til Pandoo';

  @override
  String get firstRunBody =>
      'Dine lister bliver på denne enhed. Opret en nedenfor, og fastgør, omdøb eller slet den derefter fra dens menu.';

  @override
  String get firstRunCreateList => 'Opret din første liste';

  @override
  String get firstRunSample => 'Start med en eksempelliste';

  @override
  String get sampleListName => 'Dagligvarer';

  @override
  String get sampleItemMilk => 'Mælk';

  @override
  String get sampleItemEggs => 'Æg';

  @override
  String get sampleItemBread => 'Brød';

  @override
  String get firstRunSkip => 'Spring over';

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
  String get noResultsTitle => 'Ingen resultater';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Forfaldsdato';

  @override
  String get dueTime => 'Forfaldstid';

  @override
  String get clearDueDate => 'Ryd forfaldsdato';

  @override
  String get sortByDueDate => 'Sortér efter forfaldsdato';

  @override
  String get showArchived => 'Vis arkiverede';

  @override
  String get accentGreen => 'Grøn';

  @override
  String get accentBlue => 'Blå';

  @override
  String get accentPurple => 'Lilla';

  @override
  String get accentOrange => 'Orange';

  @override
  String get priority => 'Prioritet';

  @override
  String get priorityNone => 'Ingen';

  @override
  String get priorityLow => 'Lav';

  @override
  String get priorityMedium => 'Mellem';

  @override
  String get priorityHigh => 'Høj';

  @override
  String get sortByPriority => 'Sortér efter prioritet';

  @override
  String get note => 'Note';

  @override
  String get searchIncludeNotes => 'Søg i noter';

  @override
  String get dragToReorder => 'Træk for at omarrangere';

  @override
  String get tags => 'Mærker';

  @override
  String get addTagsHint => 'Tilføj mærker adskilt af kommaer';

  @override
  String get noTagsYet => 'Ingen mærker endnu';

  @override
  String get notificationPermissionTitle =>
      'Slå på påmindelser for forfaldsdato';

  @override
  String get notificationPermissionMessage =>
      'Pandoo kan minde dig om, når tiden for et element med et klokkeslæt kommer. Påmindelser bliver på denne enhed.';

  @override
  String get notificationPermissionAction => 'Slå notifikationer til';

  @override
  String get agendaTitle => 'I dag og kommende';

  @override
  String get todayTab => 'I dag';

  @override
  String get upcomingTab => 'Kommende';

  @override
  String get nothingDueToday => 'Intet forfalder i dag';

  @override
  String get noUpcomingItems => 'Ingen kommende elementer';

  @override
  String get quickAddTitle => 'Hurtig tilføjelse';

  @override
  String get quickAddHint => 'Opgave, f.eks. i morgen 17:00';

  @override
  String get quickAddList => 'Liste';

  @override
  String get quickAddNoDate => 'Ingen dato';

  @override
  String get quickAddSave => 'Tilføj';

  @override
  String get customizeList => 'Tilpas liste';

  @override
  String get listIcon => 'Ikon';

  @override
  String get listColor => 'Farve';

  @override
  String get listDefault => 'Standard';

  @override
  String get save => 'Gem';

  @override
  String get addSubtask => 'Tilføj delopgave';

  @override
  String get completeSubtasksTitle => 'Fuldfør delopgaver?';

  @override
  String get completeSubtasksAll => 'Fuldfør delopgaver';

  @override
  String get completeOnlyItem => 'Kun dette element';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count delopgaver slettes også.',
      one: '1 delopgave slettes også.',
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
  String get repeat => 'Gentag';

  @override
  String get repeatEvery => 'Hver';

  @override
  String get repeatDaily => 'Dagligt';

  @override
  String get repeatWeekly => 'Ugentligt';

  @override
  String get repeatMonthly => 'Månedligt';

  @override
  String get repeatYearly => 'Årligt';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hver $count dage',
      one: 'Hver dag',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hver $count uger',
      one: 'Hver uge',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hver $count måneder',
      one: 'Hver måned',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hvert $count år',
      one: 'Hvert år',
    );
    return '$_temp0';
  }
}
