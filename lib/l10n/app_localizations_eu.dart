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
      other: '$count elementu',
      one: '1 elementu',
      zero: 'Ez dago elementurik',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Ezarpenak';

  @override
  String get theme => 'Gaia';

  @override
  String get toggleTheme => 'Aldatu gaia';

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
  String get nameCannotBeEmpty => 'Izena ezin da hutsik egon';

  @override
  String get pin => 'Finkatu';

  @override
  String get unpin => 'Kendu finkapena';

  @override
  String get animateAddButton => 'Animazioa';

  @override
  String get hapticFeedback => 'Erantzun haptikoa';

  @override
  String get searchItems => 'Bilatu elementuak...';

  @override
  String completedItemLabel(Object title) {
    return 'Osatuta: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Osatu gabe: $title';
  }

  @override
  String get reorderList => 'Berrantolatu zerrenda';

  @override
  String get pinnedList => 'Finkatutako zerrenda';

  @override
  String get moreOptions => 'Aukera gehiago';

  @override
  String get pinnedBoundaryMessage =>
      'Finkatutako zerrendak goian geratzen dira. Erabili menua finkatzeko edo finkapena kentzeko.';

  @override
  String get about => 'Honi buruz';

  @override
  String versionLabel(Object version) {
    return 'Bertsioa $version';
  }

  @override
  String get builtBy => 'Team Super Panda taldeak egina';

  @override
  String get privacy => 'Pribatutasuna';

  @override
  String get privacyStatement =>
      'Pandoo-k dena zure gailuan gordetzen du. Ez dago konturik, sareko eskaririk ez telemetriarik. Zure datuak ez dira inoiz gailutik ateratzen.';

  @override
  String get thirdPartyLicenses => 'Hirugarrenen lizentziak';

  @override
  String get sourceCode => 'Iturburu-kodea';

  @override
  String get license => 'Lizentzia';

  @override
  String get mitLicense => 'MIT lizentzia';

  @override
  String get settingsErrorTitle => 'Ezin izan da ezarpena gorde';

  @override
  String get settingsErrorMessage => 'Aldaketa desegin da. Saiatu berriro.';

  @override
  String get undo => 'Desegin';

  @override
  String get itemDeleted => 'Elementua ezabatu da';

  @override
  String get completedItemsRemoved => 'Osatutako elementuak kendu dira';

  @override
  String get listDeleted => 'Zerrenda ezabatu da';

  @override
  String get storageErrorTitle => 'Ezin izan da gorde';

  @override
  String get storageErrorMessage =>
      'Aldaketa ezin izan da gorde. Saiatu berriro.';

  @override
  String get startupErrorTitle => 'Ezin izan da tokiko biltegia ireki';

  @override
  String get startupErrorMessage =>
      'Zure datuak oraindik gailu honetan daude. Saiatu berriro lehenik. Berriro saiatzen jarraitzen badu huts egiten, kopiatu diagnostikoa edo berrezarri tokiko datuak azken baliabide gisa.';

  @override
  String get retry => 'Saiatu berriro';

  @override
  String get copyDiagnostics => 'Kopiatu diagnostikoa';

  @override
  String get diagnosticsCopied => 'Diagnostikoa kopiatu da';

  @override
  String get resetLocalData => 'Berrezarri tokiko datuak';

  @override
  String get resetConfirmTitle => 'Berrezarri tokiko datuak?';

  @override
  String get resetConfirmMessage =>
      'Honek gailu honetako zerrenda eta ezarpen guztiak ezabatzen ditu eta ezin da desegin. Kopiatu diagnostikoa lehenik datuak berreskuratzeko laguntza nahi baduzu.';

  @override
  String get nameTooLong => 'Izenak 80 karaktere edo gutxiago izan behar ditu';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu ezin izan dira irakurri',
      one: '1 elementu ezin izan da irakurri',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Datu-fitxategi osoa ezin izan da irakurri';

  @override
  String get exportRawData => 'Esportatu datu gordinak';

  @override
  String rawDataSaved(String path) {
    return 'Datu gordinak hona gorde dira: $path';
  }

  @override
  String get rawDataExportFailed =>
      'Ezin izan dira datu gordinak gorde. Saiatu berriro.';

  @override
  String get deepLinkNotFoundTitle => 'Ezin izan da esteka ireki';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Ez dago \"$name\" izeneko zerrendarik';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Elementu hori ez dago jada \"$name\" zerrendan';
  }

  @override
  String get deepLinkInvalid => 'Hori ez da Pandoo esteka';

  @override
  String get backup => 'Segurtasun-kopia';

  @override
  String get storageUsed => 'Erabilitako biltegiratzea';

  @override
  String get exportBackup => 'Esportatu babeskopia';

  @override
  String get backupSavedTitle => 'Babeskopia gorde da';

  @override
  String backupSavedMessage(Object path) {
    return 'Hona gorde da: $path';
  }

  @override
  String get backupFailedMessage =>
      'Ezin izan da babeskopia idatzi. Saiatu berriro.';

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
  String get allArchivedTitle => 'Elementu guztiak artxibatu dira';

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
  String get onboardingTitle1 => 'Ongi etorri Pandoo-ra';

  @override
  String get onboardingBody1 =>
      'Doako eta pribatuko zeregin-zerrenden aplikazioa. Konturik eta hodeirik gabe.';

  @override
  String get onboardingTitle2 => 'Zure zerrendak gailu honetan geratzen dira';

  @override
  String get onboardingBody2 =>
      'Dena bertan gordetzen da. Esportatu segurtasun-kopia nahi duzunean.';

  @override
  String get onboardingTitle3 => 'Aurkitu gauzak azkar';

  @override
  String get onboardingBody3 =>
      'Antolatu zerrenda eta etiketekin. Finkatu zerrenda bat goian geratzeko.';

  @override
  String get onboardingNext => 'Hurrengoa';

  @override
  String get onboardingStart => 'Hasi';

  @override
  String get onboardingSample => 'Hasi adibide-zerrenda batekin';

  @override
  String get onboardingSkip => 'Saltatu';

  @override
  String get onboardingSwipeHint => 'Irristatu gehiago ikusteko';

  @override
  String get sampleListName => 'Elikagaiak';

  @override
  String get sampleItemMilk => 'Esnea';

  @override
  String get sampleItemEggs => 'Arrautzak';

  @override
  String get sampleItemBread => 'Ogia';

  @override
  String get sampleListAdded => 'Adibide-zerrenda gehituta';

  @override
  String get emptyHomeTitle => 'Oraindik ez dago zerrendarik';

  @override
  String get emptyHomeBody => 'Sortu zerrenda bat hasteko.';

  @override
  String get emptyHomeCta => 'Sortu zerrenda';

  @override
  String get emptyListTitle => 'Oraindik ez dago ezer hemen';

  @override
  String get emptyListCta => 'Gehitu elementu bat';

  @override
  String get noResultsTitle => 'Emaitzarik ez';

  @override
  String noResultsMessage(Object query) {
    return 'Ez dago \"$query\" bilaketarekin bat egiten duen elementurik';
  }

  @override
  String get clearSearch => 'Garbitu bilaketa';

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
  String get widgetSectionTitle => 'Hasierako pantailako widgeta';

  @override
  String get widgetSourceLabel => 'Widgetak hau erakusten du';

  @override
  String get widgetSourceHint =>
      'Widgeta Pandoo irekitzen denean edo zure zerrendak aldatzen direnean eguneratzen da.';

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

  @override
  String get whatsNew => 'Berrikuntzak';

  @override
  String get copyLink => 'Kopiatu esteka';

  @override
  String get linkCopied => 'Esteka kopiatu da';

  @override
  String get linkCopyFailed => 'Ezin izan da esteka kopiatu';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
