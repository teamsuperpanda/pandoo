// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Preimenuj Listu';

  @override
  String get listName => 'Naziv Liste';

  @override
  String get cancel => 'Odustani';

  @override
  String get rename => 'Preimenuj';

  @override
  String get delete => 'Izbriši';

  @override
  String get deleteList => 'Izbriši Listu';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Jeste li sigurni da želite izbrisati \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Očisti Završene Stavke';

  @override
  String get cleanConfirmation => 'Ukloniti sve završene stavke s ove liste?';

  @override
  String get clean => 'Očisti';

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
  String get settings => 'Postavke';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'Sustav';

  @override
  String get light => 'Svijetla';

  @override
  String get dark => 'Tamna';

  @override
  String get close => 'Zatvori';

  @override
  String get listExists => 'Lista Već Postoji';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' već postoji';
  }

  @override
  String get addNewList => 'Dodaj novu listu...';

  @override
  String get addNewItem => 'Dodaj novu stavku...';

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
  String get importBackup => 'Uvezi sigurnosnu kopiju';

  @override
  String get importPreviewTitle => 'Uvezi sigurnosnu kopiju';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Ova sigurnosna kopija ima $lists popisa i $items stavki.\n$newLists popisa je novo, a $replacedLists već postoji.\n$newItems stavki je novo, a $replacedItems već postoji.';
  }

  @override
  String get importReplaceHint =>
      'Zamjena briše sve trenutne popise. Najprije se sprema sigurnosna kopija.';

  @override
  String get importMerge => 'Spoji';

  @override
  String get importReplace => 'Zamijeni sve';

  @override
  String get importCompleteTitle => 'Uvoz dovršen';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Uvezeno $lists popisa i $items stavki.';
  }

  @override
  String get importFailedTitle => 'Uvoz nije uspio';

  @override
  String get importFailedMessage =>
      'Sigurnosnu kopiju nije bilo moguće uvesti. Tvoji popisi nisu promijenjeni. Pokušaj ponovno.';

  @override
  String get importRestoreFailedMessage =>
      'Uvoz nije uspio i prethodne popise nije bilo moguće vratiti. Uvezi sigurnosnu kopiju koju je Pandoo spremio prije ovog uvoza.';

  @override
  String get exportCalendar => 'Izvezi kalendar';

  @override
  String get exportCsv => 'Izvezi CSV';

  @override
  String get csvFailedMessage =>
      'Datoteku nije moguće zapisati. Pokušajte ponovno.';

  @override
  String get csvShareFailedMessage =>
      'Datoteku nije moguće podijeliti. Pokušajte ponovno.';

  @override
  String get encryptExport => 'Šifriraj sigurnosnu kopiju';

  @override
  String get encryptExportWarning =>
      'Izgubljenu pristupnu frazu nije moguće obnoviti. Ako je zaboravite, kopiju neće biti moguće otvoriti.';

  @override
  String get passphrase => 'Pristupna fraza';

  @override
  String get confirmPassphrase => 'Potvrdi pristupnu frazu';

  @override
  String get passphraseMismatch => 'Pristupne fraze se ne podudaraju.';

  @override
  String get archive => 'Arhiva';

  @override
  String get archiveEmpty => 'Nema arhiviranih stavki';

  @override
  String get restore => 'Vrati';

  @override
  String get permanentDelete => 'Trajno izbriši';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Trajno izbrisati \"$listTitle\"? To se ne može poništiti.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Dovršeno $completed od $total';
  }

  @override
  String get firstRunHeadline => 'Dobro došli u Pandoo';

  @override
  String get firstRunBody =>
      'Vaši popisi ostaju na ovom uređaju. Izradite jedan u nastavku, a zatim ga prikvačite, preimenujte ili izbrišite iz njegova izbornika.';

  @override
  String get firstRunCreateList => 'Izradi svoj prvi popis';

  @override
  String get firstRunSample => 'Započni s primjerom popisa';

  @override
  String get sampleListName => 'Namirnice';

  @override
  String get sampleItemMilk => 'Mlijeko';

  @override
  String get sampleItemEggs => 'Jaja';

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
  String get noResultsTitle => 'Nema rezultata';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Rok dospijeća';

  @override
  String get dueTime => 'Vrijeme dospijeća';

  @override
  String get clearDueDate => 'Očisti rok dospijeća';

  @override
  String get sortByDueDate => 'Sortiraj po roku dospijeća';

  @override
  String get showArchived => 'Prikaži arhivirane';

  @override
  String get accentGreen => 'Zelena';

  @override
  String get accentBlue => 'Plava';

  @override
  String get accentPurple => 'Ljubičasta';

  @override
  String get accentOrange => 'Narančasta';

  @override
  String get priority => 'Prioritet';

  @override
  String get priorityNone => 'Bez prioriteta';

  @override
  String get priorityLow => 'Nizak';

  @override
  String get priorityMedium => 'Srednji';

  @override
  String get priorityHigh => 'Visok';

  @override
  String get sortByPriority => 'Sortiraj po prioritetu';

  @override
  String get note => 'Bilješka';

  @override
  String get searchIncludeNotes => 'Pretraži bilješke';

  @override
  String get dragToReorder => 'Povucite za promjenu redoslijeda';

  @override
  String get tags => 'Oznake';

  @override
  String get addTagsHint => 'Dodajte oznake odvojene zarezima';

  @override
  String get noTagsYet => 'Još nema oznaka';

  @override
  String get notificationPermissionTitle => 'Uključi podsjetnike za rokove';

  @override
  String get notificationPermissionMessage =>
      'Pandoo vas može podsjetiti kada dođe vrijeme stavke s vremenom. Podsjetnici ostaju na ovom uređaju.';

  @override
  String get notificationPermissionAction => 'Uključi obavijesti';

  @override
  String get agendaTitle => 'Danas i nadolazeće';

  @override
  String get todayTab => 'Danas';

  @override
  String get upcomingTab => 'Nadolazeće';

  @override
  String get nothingDueToday => 'Danas ništa nije dospjelo';

  @override
  String get noUpcomingItems => 'Nema nadolazećih stavki';

  @override
  String get quickAddTitle => 'Brzo dodavanje';

  @override
  String get quickAddHint => 'Zadatak, npr. sutra 17:00';

  @override
  String get quickAddList => 'Popis';

  @override
  String get quickAddNoDate => 'Bez datuma';

  @override
  String get quickAddSave => 'Dodaj';

  @override
  String get customizeList => 'Prilagodi popis';

  @override
  String get listIcon => 'Ikona';

  @override
  String get listColor => 'Boja';

  @override
  String get listDefault => 'Zadano';

  @override
  String get save => 'Spremi';

  @override
  String get addSubtask => 'Dodaj podzadatak';

  @override
  String get completeSubtasksTitle => 'Dovršiti podzadatke?';

  @override
  String get completeSubtasksAll => 'Dovrši podzadatke';

  @override
  String get completeOnlyItem => 'Samo ova stavka';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podzadataka bit će također izbrisano.',
      one: '1 podzadatak bit će također izbrisan.',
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
  String get repeat => 'Ponavljanje';

  @override
  String get repeatEvery => 'Svakih';

  @override
  String get repeatDaily => 'Dnevno';

  @override
  String get repeatWeekly => 'Tjedno';

  @override
  String get repeatMonthly => 'Mjesečno';

  @override
  String get repeatYearly => 'Godišnje';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count dana',
      one: 'Svaki dan',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count tjedana',
      one: 'Svaki tjedan',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count mjeseci',
      one: 'Svaki mjesec',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count godina',
      one: 'Svaku godinu',
    );
    return '$_temp0';
  }
}
