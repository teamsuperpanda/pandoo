// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Preimenuj Seznam';

  @override
  String get listName => 'Ime Seznama';

  @override
  String get cancel => 'Prekliči';

  @override
  String get rename => 'Preimenuj';

  @override
  String get delete => 'Izbriši';

  @override
  String get deleteList => 'Izbriši Seznam';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Ali ste prepričani, da želite izbrisati \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Počisti Končane Elemente';

  @override
  String get cleanConfirmation =>
      'Odstrani vse končane elemente s tega seznama?';

  @override
  String get clean => 'Počisti';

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
  String get settings => 'Nastavitve';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'Sistem';

  @override
  String get light => 'Svetla';

  @override
  String get dark => 'Temna';

  @override
  String get close => 'Zapri';

  @override
  String get listExists => 'Seznam Že Obstaja';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' že obstaja';
  }

  @override
  String get addNewList => 'Dodaj nov seznam...';

  @override
  String get addNewItem => 'Dodaj nov element...';

  @override
  String get language => 'Jezik';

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
  String get importBackup => 'Uvozi varnostno kopijo';

  @override
  String get importPreviewTitle => 'Uvozi varnostno kopijo';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Ta varnostna kopija ima $lists seznamov in $items elementov.\n$newLists seznamov je novih in $replacedLists že obstaja.\n$newItems elementov je novih in $replacedItems že obstaja.';
  }

  @override
  String get importReplaceHint =>
      'Zamenjava izbriše vse trenutne sezname. Najprej se shrani varnostna kopija.';

  @override
  String get importMerge => 'Združi';

  @override
  String get importReplace => 'Zamenjaj vse';

  @override
  String get importCompleteTitle => 'Uvoz končan';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Uvoženih $lists seznamov in $items elementov.';
  }

  @override
  String get importFailedTitle => 'Uvoz ni uspel';

  @override
  String get importFailedMessage =>
      'Varnostne kopije ni bilo mogoče uvoziti. Tvoji seznami niso bili spremenjeni. Poskusi znova.';

  @override
  String get importRestoreFailedMessage =>
      'Uvoz ni uspel in prejšnjih seznamov ni bilo mogoče obnoviti. Uvozi varnostno kopijo, ki jo je Pandoo shranil pred tem uvozom.';

  @override
  String get exportCalendar => 'Izvozi koledar';

  @override
  String get exportCsv => 'Izvozi CSV';

  @override
  String get csvFailedMessage =>
      'Datoteke ni bilo mogoče zapisati. Poskusite znova.';

  @override
  String get csvShareFailedMessage =>
      'Datoteke ni bilo mogoče deliti. Poskusite znova.';

  @override
  String get encryptExport => 'Šifriraj varnostno kopijo';

  @override
  String get encryptExportWarning =>
      'Izgubljenega gesla ni mogoče obnoviti. Če ga pozabite, varnostne kopije ne bo mogoče odpreti.';

  @override
  String get passphrase => 'Geslo';

  @override
  String get confirmPassphrase => 'Potrdi geslo';

  @override
  String get passphraseMismatch => 'Gesli se ne ujemata.';

  @override
  String get archive => 'Arhiv';

  @override
  String get archiveEmpty => 'Ni arhiviranih elementov';

  @override
  String get restore => 'Obnovi';

  @override
  String get permanentDelete => 'Trajno izbriši';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Trajno izbrisati \"$listTitle\"? Tega ni mogoče razveljaviti.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Opravljenih $completed od $total';
  }

  @override
  String get firstRunHeadline => 'Dobrodošli v Pandoo';

  @override
  String get firstRunBody =>
      'Vaši seznami ostanejo v tej napravi. Ustvarite enega spodaj in ga nato pripnite, preimenujte ali izbrišite v njegovem meniju.';

  @override
  String get firstRunCreateList => 'Ustvari prvi seznam';

  @override
  String get firstRunSample => 'Začni s primerom seznama';

  @override
  String get sampleListName => 'Živila';

  @override
  String get sampleItemMilk => 'Mleko';

  @override
  String get sampleItemEggs => 'Jajca';

  @override
  String get sampleItemBread => 'Kruh';

  @override
  String get firstRunSkip => 'Preskoči';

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
  String get noResultsTitle => 'Ni rezultatov';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Rok zapadlosti';

  @override
  String get dueTime => 'Čas zapadlosti';

  @override
  String get clearDueDate => 'Počisti rok zapadlosti';

  @override
  String get sortByDueDate => 'Razvrsti po roku zapadlosti';

  @override
  String get showArchived => 'Prikaži arhivirane';

  @override
  String get accentGreen => 'Zelena';

  @override
  String get accentBlue => 'Modra';

  @override
  String get accentPurple => 'Vijolična';

  @override
  String get accentOrange => 'Oranžna';

  @override
  String get priority => 'Prioriteta';

  @override
  String get priorityNone => 'Brez';

  @override
  String get priorityLow => 'Nizka';

  @override
  String get priorityMedium => 'Srednja';

  @override
  String get priorityHigh => 'Visoka';

  @override
  String get sortByPriority => 'Razvrsti po prioriteti';

  @override
  String get note => 'Opomba';

  @override
  String get searchIncludeNotes => 'Išči po opombah';

  @override
  String get dragToReorder => 'Povlecite za preureditev';

  @override
  String get tags => 'Oznake';

  @override
  String get addTagsHint => 'Dodajte oznake, ločene z vejicami';

  @override
  String get noTagsYet => 'Ni še oznak';

  @override
  String get notificationPermissionTitle => 'Vklopi opomnike za roke';

  @override
  String get notificationPermissionMessage =>
      'Pandoo vas lahko opomni, ko nastopi čas elementa z uro. Opomniki ostanejo v tej napravi.';

  @override
  String get notificationPermissionAction => 'Vklopi obvestila';

  @override
  String get agendaTitle => 'Danes in prihajajoče';

  @override
  String get todayTab => 'Danes';

  @override
  String get upcomingTab => 'Prihajajoče';

  @override
  String get nothingDueToday => 'Danes ni ničesar';

  @override
  String get noUpcomingItems => 'Ni prihajajočih elementov';

  @override
  String get quickAddTitle => 'Hitro dodajanje';

  @override
  String get quickAddHint => 'Opravilo, npr. jutri 17:00';

  @override
  String get quickAddList => 'Seznam';

  @override
  String get quickAddNoDate => 'Brez datuma';

  @override
  String get quickAddSave => 'Dodaj';

  @override
  String get customizeList => 'Prilagodi seznam';

  @override
  String get listIcon => 'Ikona';

  @override
  String get listColor => 'Barva';

  @override
  String get listDefault => 'Privzeto';

  @override
  String get save => 'Shrani';

  @override
  String get addSubtask => 'Dodaj podopravilo';

  @override
  String get completeSubtasksTitle => 'Dokončati podopravila?';

  @override
  String get completeSubtasksAll => 'Dokončaj podopravila';

  @override
  String get completeOnlyItem => 'Samo ta element';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podopravil bo prav tako izbrisanih.',
      one: '1 podopravilo bo prav tako izbrisano.',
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
  String get repeat => 'Ponovi';

  @override
  String get repeatEvery => 'Vsakih';

  @override
  String get repeatDaily => 'Dnevno';

  @override
  String get repeatWeekly => 'Tedensko';

  @override
  String get repeatMonthly => 'Mesečno';

  @override
  String get repeatYearly => 'Letno';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vsakih $count dni',
      few: 'Vsake $count dni',
      two: 'Vsaka $count dneva',
      one: 'Vsak dan',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vsakih $count tednov',
      few: 'Vsake $count tedne',
      two: 'Vsaka $count tedna',
      one: 'Vsak teden',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vsakih $count mesecev',
      few: 'Vsake $count mesece',
      two: 'Vsaka $count meseca',
      one: 'Vsak mesec',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vsakih $count let',
      few: 'Vsaka $count leta',
      two: 'Vsaki $count leti',
      one: 'Vsako leto',
    );
    return '$_temp0';
  }
}
