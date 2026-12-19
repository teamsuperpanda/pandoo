// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Basque (`eu`).
class AppLocalizationsEu extends AppLocalizations {
  AppLocalizationsEu([String locale = 'eu']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Zerrenda Berrizendatu';

  @override
  String get listName => 'Zerrendaren Izena';

  @override
  String get cancel => 'Utzi';

  @override
  String get rename => 'Berrizendatu';

  @override
  String get delete => 'Ezabatu';

  @override
  String get deleteList => 'Zerrenda Ezabatu';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Ziur zaude \"$listTitle\" ezabatu nahi duzula?';
  }

  @override
  String get cleanCompleted => 'Osatutako Elementuak Garbitu';

  @override
  String get cleanConfirmation =>
      'Zerrenda honetatik osatutako elementu guztiak kendu?';

  @override
  String get clean => 'Garbitu';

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
  String get settings => 'Ezarpenak';

  @override
  String get theme => 'Gaia';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Argia';

  @override
  String get dark => 'Iluna';

  @override
  String get close => 'Itxi';

  @override
  String get listExists => 'Zerrenda Dagoeneko Existitzen Da';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' dagoeneko existitzen da';
  }

  @override
  String get addNewList => 'Zerrenda berria gehitu...';

  @override
  String get addNewItem => 'Elementu berria gehitu...';

  @override
  String get language => 'Hizkuntza';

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
  String get importBackup => 'Inportatu babeskopia';

  @override
  String get importPreviewTitle => 'Inportatu babeskopia';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Babeskopia honek $lists zerrenda eta $items elementu ditu.\n$newLists zerrenda berriak dira eta $replacedLists jada badaude.\n$newItems elementu berriak dira eta $replacedItems jada badaude.';
  }

  @override
  String get importReplaceHint =>
      'Ordezkatzeak uneko zerrenda guztiak ezabatzen ditu. Lehenengo babeskopia bat gordetzen da.';

  @override
  String get importMerge => 'Batu';

  @override
  String get importReplace => 'Ordeztu guztiak';

  @override
  String get importCompleteTitle => 'Inportazioa osatu da';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists zerrenda eta $items elementu inportatu dira.';
  }

  @override
  String get importFailedTitle => 'Inportazioak huts egin du';

  @override
  String get importFailedMessage =>
      'Ezin izan da segurtasun-kopia inportatu. Zure zerrendak ez dira aldatu. Saiatu berriro.';

  @override
  String get importRestoreFailedMessage =>
      'Inportazioak huts egin du eta ezin izan dira aurreko zerrendak berreskuratu. Inportatu Pandoo-k inportazio honen aurretik gordetako segurtasun-kopia.';

  @override
  String get exportCalendar => 'Esportatu egutegia';

  @override
  String get exportCsv => 'Esportatu CSV';

  @override
  String get csvFailedMessage =>
      'Ezin izan da fitxategia idatzi. Saiatu berriro.';

  @override
  String get csvShareFailedMessage =>
      'Ezin izan da fitxategia partekatu. Saiatu berriro.';

  @override
  String get encryptExport => 'Egin babeskopia zifratu';

  @override
  String get encryptExportWarning =>
      'Ez dago galdutako pasahitza berreskuratzeko modurik. Ahazten baduzu, babeskopia ezingo da ireki.';

  @override
  String get passphrase => 'Pasahitza';

  @override
  String get confirmPassphrase => 'Berretsi pasahitza';

  @override
  String get passphraseMismatch => 'Pasahitzak ez datoz bat.';

  @override
  String get archive => 'Artxiboa';

  @override
  String get archiveEmpty => 'Ez dago elementu artxibaturik';

  @override
  String get restore => 'Berreskuratu';

  @override
  String get permanentDelete => 'Ezabatu betirako';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" betirako ezabatu? Hau ezin da desegin.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed/$total osatuta';
  }

  @override
  String get firstRunHeadline => 'Ongi etorri Pandoo-ra';

  @override
  String get firstRunBody =>
      'Zure zerrendak gailu honetan geratzen dira. Sortu bat behean, eta gero itsatsi, aldatu izena edo ezabatu bere menutik.';

  @override
  String get firstRunCreateList => 'Sortu zure lehen zerrenda';

  @override
  String get firstRunSample => 'Hasi adibide-zerrenda batekin';

  @override
  String get sampleListName => 'Elikagaiak';

  @override
  String get sampleItemMilk => 'Esnea';

  @override
  String get sampleItemEggs => 'Arrautzak';

  @override
  String get sampleItemBread => 'Ogia';

  @override
  String get firstRunSkip => 'Saltatu';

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
  String get noResultsTitle => 'Emaitzarik ez';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Epemuga';

  @override
  String get dueTime => 'Epemugaren ordua';

  @override
  String get clearDueDate => 'Garbitu epemuga';

  @override
  String get sortByDueDate => 'Ordenatu epemugaren arabera';

  @override
  String get showArchived => 'Erakutsi artxibatuak';

  @override
  String get accentGreen => 'Berdea';

  @override
  String get accentBlue => 'Urdina';

  @override
  String get accentPurple => 'Morea';

  @override
  String get accentOrange => 'Laranja';

  @override
  String get priority => 'Lehentasuna';

  @override
  String get priorityNone => 'Bat ere ez';

  @override
  String get priorityLow => 'Baxua';

  @override
  String get priorityMedium => 'Ertaina';

  @override
  String get priorityHigh => 'Altua';

  @override
  String get sortByPriority => 'Ordenatu lehentasunaren arabera';

  @override
  String get note => 'Oharra';

  @override
  String get searchIncludeNotes => 'Bilatu oharretan';

  @override
  String get dragToReorder => 'Arrastatu berrantolatzeko';

  @override
  String get tags => 'Etiketak';

  @override
  String get addTagsHint => 'Gehitu etiketak komaz bereizita';

  @override
  String get noTagsYet => 'Oraindik ez dago etiketarik';

  @override
  String get notificationPermissionTitle =>
      'Aktibatu epemugarako gogorarazpenak';

  @override
  String get notificationPermissionMessage =>
      'Pandoo-k gogorarazi diezazuke ordua duen elementu bat iristen denean. Gogorarazpenak gailu honetan geratzen dira.';

  @override
  String get notificationPermissionAction => 'Aktibatu jakinarazpenak';

  @override
  String get agendaTitle => 'Gaur eta hurrengoak';

  @override
  String get todayTab => 'Gaur';

  @override
  String get upcomingTab => 'Hurrengoak';

  @override
  String get nothingDueToday => 'Ez dago ezer gaurko';

  @override
  String get noUpcomingItems => 'Ez dago hurrengo elementurik';

  @override
  String get quickAddTitle => 'Gehitu azkar';

  @override
  String get quickAddHint => 'Zeregina, adib. bihar 17:00';

  @override
  String get quickAddList => 'Zerrenda';

  @override
  String get quickAddNoDate => 'Datirik ez';

  @override
  String get quickAddSave => 'Gehitu';

  @override
  String get customizeList => 'Pertsonalizatu zerrenda';

  @override
  String get listIcon => 'Ikonoa';

  @override
  String get listColor => 'Kolorea';

  @override
  String get listDefault => 'Lehenetsia';

  @override
  String get save => 'Gorde';

  @override
  String get addSubtask => 'Gehitu azpiataza';

  @override
  String get completeSubtasksTitle => 'Azpiatazak osatu?';

  @override
  String get completeSubtasksAll => 'Osatu azpiatazak';

  @override
  String get completeOnlyItem => 'Elementu hau soilik';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count azpiataza ere ezabatuko dira.',
      one: '1 azpiataza ere ezabatuko da.',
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
  String get repeat => 'Errepikatu';

  @override
  String get repeatEvery => 'Bakoitz';

  @override
  String get repeatDaily => 'Eguneroko';

  @override
  String get repeatWeekly => 'Asteroko';

  @override
  String get repeatMonthly => 'Hileroko';

  @override
  String get repeatYearly => 'Urteroko';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count egunetik behin',
      one: 'Egun bakoitzean',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count astetik behin',
      one: 'Aste bakoitzean',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hilabetetik behin',
      one: 'Hilabete bakoitzean',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count urtetik behin',
      one: 'Urte bakoitzean',
    );
    return '$_temp0';
  }
}
