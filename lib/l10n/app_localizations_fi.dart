// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Nimeä Lista Uudelleen';

  @override
  String get listName => 'Listan Nimi';

  @override
  String get cancel => 'Peruuta';

  @override
  String get rename => 'Nimeä Uudelleen';

  @override
  String get delete => 'Poista';

  @override
  String get deleteList => 'Poista Lista';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Haluatko varmasti poistaa \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Tyhjennä Valmiit Kohteet';

  @override
  String get cleanConfirmation =>
      'Poistetaanko kaikki valmiit kohteet tästä listasta?';

  @override
  String get clean => 'Tyhjennä';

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
  String get settings => 'Asetukset';

  @override
  String get theme => 'Teema';

  @override
  String get system => 'Järjestelmä';

  @override
  String get light => 'Vaalea';

  @override
  String get dark => 'Tumma';

  @override
  String get close => 'Sulje';

  @override
  String get listExists => 'Lista On Jo Olemassa';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' on jo olemassa';
  }

  @override
  String get addNewList => 'Lisää uusi lista...';

  @override
  String get addNewItem => 'Lisää uusi kohde...';

  @override
  String get language => 'Kieli';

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
  String get importBackup => 'Tuo varmuuskopio';

  @override
  String get importPreviewTitle => 'Tuo varmuuskopio';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Tässä varmuuskopiossa on $lists listaa ja $items kohdetta.\n$newLists listaa on uusia ja $replacedLists on jo olemassa.\n$newItems kohdetta on uusia ja $replacedItems on jo olemassa.';
  }

  @override
  String get importReplaceHint =>
      'Korvaaminen poistaa kaikki nykyiset listat. Ensin tallennetaan varmuuskopio.';

  @override
  String get importMerge => 'Yhdistä';

  @override
  String get importReplace => 'Korvaa kaikki';

  @override
  String get importCompleteTitle => 'Tuonti valmis';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Tuotiin $lists listaa ja $items kohdetta.';
  }

  @override
  String get importFailedTitle => 'Tuonti epäonnistui';

  @override
  String get importFailedMessage =>
      'Varmuuskopiota ei voitu tuoda. Luettelojasi ei muutettu. Yritä uudelleen.';

  @override
  String get importRestoreFailedMessage =>
      'Tuonti epäonnistui, eikä aiempia luetteloita voitu palauttaa. Tuo varmuuskopio, jonka Pandoo tallensi ennen tätä tuontia.';

  @override
  String get exportCalendar => 'Vie kalenteri';

  @override
  String get exportCsv => 'Vie CSV';

  @override
  String get csvFailedMessage =>
      'Tiedostoa ei voitu kirjoittaa. Yritä uudelleen.';

  @override
  String get csvShareFailedMessage =>
      'Tiedoston jakaminen ei onnistunut. Yritä uudelleen.';

  @override
  String get encryptExport => 'Salaa varmuuskopio';

  @override
  String get encryptExportWarning =>
      'Kadonnutta salasanaa ei voi palauttaa. Jos unohdat sen, varmuuskopiota ei voi avata.';

  @override
  String get passphrase => 'Salasana';

  @override
  String get confirmPassphrase => 'Vahvista salasana';

  @override
  String get passphraseMismatch => 'Salasanat eivät täsmää.';

  @override
  String get archive => 'Arkisto';

  @override
  String get archiveEmpty => 'Ei arkistoituja kohteita';

  @override
  String get restore => 'Palauta';

  @override
  String get permanentDelete => 'Poista pysyvästi';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Poistetaanko \"$listTitle\" pysyvästi? Tätä ei voi kumota.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed/$total valmiina';
  }

  @override
  String get firstRunHeadline => 'Tervetuloa Pandooseen';

  @override
  String get firstRunBody =>
      'Listasi pysyvät tässä laitteessa. Luo lista alla ja kiinnitä, nimeä uudelleen tai poista se sen valikosta.';

  @override
  String get firstRunCreateList => 'Luo ensimmäinen listasi';

  @override
  String get firstRunSample => 'Aloita esimerkkilistalla';

  @override
  String get sampleListName => 'Ruokaostokset';

  @override
  String get sampleItemMilk => 'Maito';

  @override
  String get sampleItemEggs => 'Munat';

  @override
  String get sampleItemBread => 'Leipä';

  @override
  String get firstRunSkip => 'Ohita';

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
  String get noResultsTitle => 'Ei tuloksia';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Eräpäivä';

  @override
  String get dueTime => 'Eräpäivän kellonaika';

  @override
  String get clearDueDate => 'Poista eräpäivä';

  @override
  String get sortByDueDate => 'Lajittele eräpäivän mukaan';

  @override
  String get showArchived => 'Näytä arkistoidut';

  @override
  String get accentGreen => 'Vihreä';

  @override
  String get accentBlue => 'Sininen';

  @override
  String get accentPurple => 'Violetti';

  @override
  String get accentOrange => 'Oranssi';

  @override
  String get priority => 'Prioriteetti';

  @override
  String get priorityNone => 'Ei mitään';

  @override
  String get priorityLow => 'Matala';

  @override
  String get priorityMedium => 'Keskitaso';

  @override
  String get priorityHigh => 'Korkea';

  @override
  String get sortByPriority => 'Järjestä prioriteetin mukaan';

  @override
  String get note => 'Muistiinpano';

  @override
  String get searchIncludeNotes => 'Hae muistiinpanoista';

  @override
  String get dragToReorder => 'Järjestä uudelleen vetämällä';

  @override
  String get tags => 'Tunnisteet';

  @override
  String get addTagsHint => 'Lisää tunnisteet pilkuilla eroteltuina';

  @override
  String get noTagsYet => 'Ei vielä tunnisteita';

  @override
  String get notificationPermissionTitle => 'Ota eräpäivämuistutukset käyttöön';

  @override
  String get notificationPermissionMessage =>
      'Pandoo voi muistuttaa, kun kellonajan sisältävän kohteen aika koittaa. Muistutukset pysyvät tällä laitteella.';

  @override
  String get notificationPermissionAction => 'Ota ilmoitukset käyttöön';

  @override
  String get agendaTitle => 'Tänään ja tulevat';

  @override
  String get todayTab => 'Tänään';

  @override
  String get upcomingTab => 'Tulevat';

  @override
  String get nothingDueToday => 'Ei mitään tänään';

  @override
  String get noUpcomingItems => 'Ei tulevia kohteita';

  @override
  String get quickAddTitle => 'Pikalisäys';

  @override
  String get quickAddHint => 'Tehtävä, esim. huomenna klo 17';

  @override
  String get quickAddList => 'Lista';

  @override
  String get quickAddNoDate => 'Ei päivämäärää';

  @override
  String get quickAddSave => 'Lisää';

  @override
  String get customizeList => 'Mukauta luetteloa';

  @override
  String get listIcon => 'Kuvake';

  @override
  String get listColor => 'Väri';

  @override
  String get listDefault => 'Oletus';

  @override
  String get save => 'Tallenna';

  @override
  String get addSubtask => 'Lisää alitehtävä';

  @override
  String get completeSubtasksTitle => 'Merkitäänkö alitehtävät valmiiksi?';

  @override
  String get completeSubtasksAll => 'Merkitse alitehtävät valmiiksi';

  @override
  String get completeOnlyItem => 'Vain tämä kohde';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Myös $count alitehtävää poistetaan.',
      one: 'Myös 1 alitehtävä poistetaan.',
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
  String get repeat => 'Toista';

  @override
  String get repeatEvery => 'Joka';

  @override
  String get repeatDaily => 'Päivittäin';

  @override
  String get repeatWeekly => 'Viikoittain';

  @override
  String get repeatMonthly => 'Kuukausittain';

  @override
  String get repeatYearly => 'Vuosittain';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Joka $count päivä',
      one: 'Joka päivä',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Joka $count viikko',
      one: 'Joka viikko',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Joka $count kuukausi',
      one: 'Joka kuukausi',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Joka $count vuosi',
      one: 'Joka vuosi',
    );
    return '$_temp0';
  }
}
