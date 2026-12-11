// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Gi Nytt Navn til Liste';

  @override
  String get listName => 'Listenavn';

  @override
  String get cancel => 'Avbryt';

  @override
  String get rename => 'Gi Nytt Navn';

  @override
  String get delete => 'Slett';

  @override
  String get deleteList => 'Slett Liste';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Er du sikker på at du vil slette \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Fjern Fullførte Elementer';

  @override
  String get cleanConfirmation =>
      'Fjerne alle fullførte elementer fra denne listen?';

  @override
  String get clean => 'Fjern';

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
  String get settings => 'Innstillinger';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'System';

  @override
  String get light => 'Lys';

  @override
  String get dark => 'Mørk';

  @override
  String get close => 'Lukk';

  @override
  String get listExists => 'Listen Finnes Allerede';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' finnes allerede';
  }

  @override
  String get addNewList => 'Legg til ny liste...';

  @override
  String get addNewItem => 'Legg til nytt element...';

  @override
  String get language => 'Språk';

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
  String get importBackup => 'Importer sikkerhetskopi';

  @override
  String get importPreviewTitle => 'Importer sikkerhetskopi';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Denne sikkerhetskopien har $lists lister og $items elementer.\n$newLists lister er nye, og $replacedLists finnes allerede.\n$newItems elementer er nye, og $replacedItems finnes allerede.';
  }

  @override
  String get importReplaceHint =>
      'Erstatning sletter alle gjeldende lister. En sikkerhetskopi lagres først.';

  @override
  String get importMerge => 'Slå sammen';

  @override
  String get importReplace => 'Erstatt alle';

  @override
  String get importCompleteTitle => 'Import fullført';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importerte $lists lister og $items elementer.';
  }

  @override
  String get importFailedTitle => 'Importen mislyktes';

  @override
  String get importFailedMessage =>
      'Sikkerhetskopien kunne ikke importeres. Listene dine er ikke endret. Prøv igjen.';

  @override
  String get importRestoreFailedMessage =>
      'Importen mislyktes, og de tidligere listene kunne ikke gjenopprettes. Importer sikkerhetskopien Pandoo lagret før denne importen.';

  @override
  String get exportCalendar => 'Eksporter kalender';

  @override
  String get exportCsv => 'Eksporter CSV';

  @override
  String get csvFailedMessage => 'Filen kunne ikke skrives. Prøv igjen.';

  @override
  String get csvShareFailedMessage => 'Filen kunne ikke deles. Prøv igjen.';

  @override
  String get encryptExport => 'Krypter sikkerhetskopi';

  @override
  String get encryptExportWarning =>
      'Det er ingen måte å gjenopprette en tapt passfrase. Hvis du glemmer den, kan ikke sikkerhetskopien åpnes.';

  @override
  String get passphrase => 'Passfrase';

  @override
  String get confirmPassphrase => 'Bekreft passfrase';

  @override
  String get passphraseMismatch => 'Passfrasene er ikke like.';

  @override
  String get archive => 'Arkiv';

  @override
  String get archiveEmpty => 'Ingen arkiverte elementer';

  @override
  String get restore => 'Gjenopprett';

  @override
  String get permanentDelete => 'Slett permanent';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Vil du slette \"$listTitle\" permanent? Dette kan ikke angres.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed av $total fullført';
  }

  @override
  String get firstRunHeadline => 'Velkommen til Pandoo';

  @override
  String get firstRunBody =>
      'Listene dine blir på denne enheten. Opprett en nedenfor, og fest, gi nytt navn eller slett den deretter fra menyen.';

  @override
  String get firstRunCreateList => 'Opprett din første liste';

  @override
  String get firstRunSample => 'Start med en eksempelliste';

  @override
  String get sampleListName => 'Dagligvarer';

  @override
  String get sampleItemMilk => 'Melk';

  @override
  String get sampleItemEggs => 'Egg';

  @override
  String get sampleItemBread => 'Brød';

  @override
  String get firstRunSkip => 'Hopp over';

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
  String get dueDate => 'Forfallsdato';

  @override
  String get dueTime => 'Forfallstid';

  @override
  String get clearDueDate => 'Fjern forfallsdato';

  @override
  String get sortByDueDate => 'Sorter etter forfallsdato';

  @override
  String get showArchived => 'Vis arkiverte';

  @override
  String get accentGreen => 'Grønn';

  @override
  String get accentBlue => 'Blå';

  @override
  String get accentPurple => 'Lilla';

  @override
  String get accentOrange => 'Oransje';

  @override
  String get priority => 'Prioritet';

  @override
  String get priorityNone => 'Ingen';

  @override
  String get priorityLow => 'Lav';

  @override
  String get priorityMedium => 'Middels';

  @override
  String get priorityHigh => 'Høy';

  @override
  String get sortByPriority => 'Sorter etter prioritet';

  @override
  String get note => 'Notat';

  @override
  String get searchIncludeNotes => 'Søk i notater';

  @override
  String get dragToReorder => 'Dra for å endre rekkefølge';

  @override
  String get tags => 'Etiketter';

  @override
  String get addTagsHint => 'Legg til etiketter atskilt med komma';

  @override
  String get noTagsYet => 'Ingen etiketter ennå';

  @override
  String get notificationPermissionTitle =>
      'Slå på påminnelser for forfallsdato';

  @override
  String get notificationPermissionMessage =>
      'Pandoo kan minne deg på når tiden for et element med klokkeslett kommer. Påminnelser blir på denne enheten.';

  @override
  String get notificationPermissionAction => 'Slå på varsler';

  @override
  String get agendaTitle => 'I dag og kommende';

  @override
  String get todayTab => 'I dag';

  @override
  String get upcomingTab => 'Kommende';

  @override
  String get nothingDueToday => 'Ingenting forfaller i dag';

  @override
  String get noUpcomingItems => 'Ingen kommende elementer';

  @override
  String get quickAddTitle => 'Hurtigtillegg';

  @override
  String get quickAddHint => 'Oppgave, f.eks. i morgen 17:00';

  @override
  String get quickAddList => 'Liste';

  @override
  String get quickAddNoDate => 'Ingen dato';

  @override
  String get quickAddSave => 'Legg til';

  @override
  String get customizeList => 'Tilpass liste';

  @override
  String get listIcon => 'Ikon';

  @override
  String get listColor => 'Farge';

  @override
  String get listDefault => 'Standard';

  @override
  String get save => 'Lagre';

  @override
  String get addSubtask => 'Legg til deloppgave';

  @override
  String get completeSubtasksTitle => 'Fullfør deloppgaver?';

  @override
  String get completeSubtasksAll => 'Fullfør deloppgaver';

  @override
  String get completeOnlyItem => 'Bare dette elementet';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deloppgaver slettes også.',
      one: '1 deloppgave slettes også.',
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
  String get repeat => 'Gjenta';

  @override
  String get repeatEvery => 'Hver';

  @override
  String get repeatDaily => 'Daglig';

  @override
  String get repeatWeekly => 'Ukentlig';

  @override
  String get repeatMonthly => 'Månedlig';

  @override
  String get repeatYearly => 'Årlig';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hver $count. dag',
      one: 'Hver dag',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hver $count. uke',
      one: 'Hver uke',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hver $count. måned',
      one: 'Hver måned',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hvert $count. år',
      one: 'Hvert år',
    );
    return '$_temp0';
  }
}
