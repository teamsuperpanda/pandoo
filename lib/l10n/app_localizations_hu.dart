// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Lista Átnevezése';

  @override
  String get listName => 'Lista Neve';

  @override
  String get cancel => 'Mégse';

  @override
  String get rename => 'Átnevezés';

  @override
  String get delete => 'Törlés';

  @override
  String get deleteList => 'Lista Törlése';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Biztosan törölni szeretné a(z) \"$listTitle\"-t?';
  }

  @override
  String get cleanCompleted => 'Befejezett Elemek Törlése';

  @override
  String get cleanConfirmation =>
      'Törli az összes befejezett elemet ebből a listából?';

  @override
  String get clean => 'Törlés';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elem',
      one: '1 elem',
      zero: 'Nincsenek elemek',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Beállítások';

  @override
  String get theme => 'Téma';

  @override
  String get toggleTheme => 'Téma váltása';

  @override
  String get system => 'Rendszer';

  @override
  String get light => 'Világos';

  @override
  String get dark => 'Sötét';

  @override
  String get close => 'Bezárás';

  @override
  String get listExists => 'A Lista Már Létezik';

  @override
  String listExistsMessage(Object name) {
    return 'A(z) \'$name\' már létezik';
  }

  @override
  String get addNewList => 'Új lista hozzáadása...';

  @override
  String get addNewItem => 'Új elem hozzáadása...';

  @override
  String get language => 'Nyelv';

  @override
  String get nameCannotBeEmpty => 'A név nem lehet üres';

  @override
  String get pin => 'Rögzítés';

  @override
  String get unpin => 'Rögzítés feloldása';

  @override
  String get animateAddButton => 'Animáció';

  @override
  String get hapticFeedback => 'Haptikus visszajelzés';

  @override
  String get searchItems => 'Elemek keresése...';

  @override
  String completedItemLabel(Object title) {
    return 'Kész: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Nincs kész: $title';
  }

  @override
  String get reorderList => 'Lista átrendezése';

  @override
  String get pinnedList => 'Rögzített lista';

  @override
  String get moreOptions => 'További lehetőségek';

  @override
  String get pinnedBoundaryMessage =>
      'A rögzített listák felül maradnak. A rögzítéshez vagy feloldásához használd a menüt.';

  @override
  String get about => 'Névjegy';

  @override
  String versionLabel(Object version) {
    return 'Verzió $version';
  }

  @override
  String get builtBy => 'Készítette: Team Super Panda';

  @override
  String get privacy => 'Adatvédelem';

  @override
  String get privacyStatement =>
      'A Pandoo mindent az eszközén tárol. Nincsenek fiókok, hálózati kérések vagy telemetria. Az adatai soha nem hagyják el az eszközt.';

  @override
  String get thirdPartyLicenses => 'Harmadik féltől származó licencek';

  @override
  String get sourceCode => 'Forráskód';

  @override
  String get license => 'Licenc';

  @override
  String get mitLicense => 'MIT licenc';

  @override
  String get settingsErrorTitle => 'Nem sikerült menteni a beállítást';

  @override
  String get settingsErrorMessage =>
      'A módosítás visszavonásra került. Próbáld újra.';

  @override
  String get undo => 'Visszavonás';

  @override
  String get itemDeleted => 'Elem törölve';

  @override
  String get completedItemsRemoved => 'A befejezett elemek eltávolítva';

  @override
  String get listDeleted => 'Lista törölve';

  @override
  String get storageErrorTitle => 'Nem sikerült menteni';

  @override
  String get storageErrorMessage =>
      'A módosítást nem sikerült menteni. Próbáld újra.';

  @override
  String get startupErrorTitle => 'Nem sikerült megnyitni a helyi tárhelyet';

  @override
  String get startupErrorMessage =>
      'Az adatai még mindig ezen az eszközön vannak. Először próbáld újra. Ha az újrapróbálkozás folyamatosan sikertelen, másold a diagnosztikát vagy végső megoldásként állítsd vissza a helyi adatokat.';

  @override
  String get retry => 'Újrapróbálás';

  @override
  String get copyDiagnostics => 'Diagnosztika másolása';

  @override
  String get diagnosticsCopied => 'Diagnosztika másolva';

  @override
  String get resetLocalData => 'Helyi adatok visszaállítása';

  @override
  String get resetConfirmTitle => 'Visszaállítja a helyi adatokat?';

  @override
  String get resetConfirmMessage =>
      'Ez minden listát és beállítást töröl ezen az eszközön, és nem vonható vissza. Ha segítségre van szükséged az adatok helyreállításához, először másold a diagnosztikát.';

  @override
  String get nameTooLong => 'A név legfeljebb 80 karakter lehet';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elem nem olvasható',
      one: '1 elem nem olvasható',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'A teljes adatfájl nem olvasható';

  @override
  String get exportRawData => 'Nyers adatok exportálása';

  @override
  String rawDataSaved(String path) {
    return 'Nyers adatok mentve: $path';
  }

  @override
  String get rawDataExportFailed =>
      'Nem sikerült menteni a nyers adatokat. Próbáld újra.';

  @override
  String get deepLinkNotFoundTitle => 'Nem sikerült megnyitni a hivatkozást';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Nincs \"$name\" nevű lista';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Ez az elem már nincs a(z) \"$name\" listában';
  }

  @override
  String get deepLinkInvalid => 'Ez nem Pandoo-hivatkozás';

  @override
  String get backup => 'Biztonsági mentés';

  @override
  String get storageUsed => 'Használt tárhely';

  @override
  String get exportBackup => 'Biztonsági másolat exportálása';

  @override
  String get backupSavedTitle => 'Biztonsági másolat mentve';

  @override
  String backupSavedMessage(Object path) {
    return 'Mentve: $path';
  }

  @override
  String get backupFailedMessage =>
      'Nem sikerült írni a biztonsági másolatot. Próbáld újra.';

  @override
  String get importBackup => 'Biztonsági másolat importálása';

  @override
  String get importPreviewTitle => 'Biztonsági másolat importálása';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Ez a biztonsági másolat $lists listát és $items elemet tartalmaz.\n$newLists lista új, és $replacedLists már létezik.\n$newItems elem új, és $replacedItems már létezik.';
  }

  @override
  String get importReplaceHint =>
      'A csere törli az összes jelenlegi listát. Előbb biztonsági másolat készül.';

  @override
  String get importMerge => 'Összefésülés';

  @override
  String get importReplace => 'Összes cseréje';

  @override
  String get importCompleteTitle => 'Importálás kész';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists lista és $items elem importálva.';
  }

  @override
  String get importFailedTitle => 'Az importálás sikertelen';

  @override
  String get importFailedMessage =>
      'Nem sikerült importálni a biztonsági mentést. A listáid nem változtak. Próbáld újra.';

  @override
  String get importRestoreFailedMessage =>
      'Az importálás sikertelen volt, és a korábbi listákat nem sikerült visszaállítani. Importáld a Pandoo által az importálás előtt mentett biztonsági mentést.';

  @override
  String get exportCalendar => 'Naptár exportálása';

  @override
  String get exportCsv => 'CSV exportálása';

  @override
  String get csvFailedMessage => 'A fájl nem írható. Próbálja újra.';

  @override
  String get csvShareFailedMessage => 'A fájl nem osztható meg. Próbálja újra.';

  @override
  String get encryptExport => 'Biztonsági mentés titkosítása';

  @override
  String get encryptExportWarning =>
      'Az elveszett jelmondatot nem lehet visszaállítani. Ha elfelejti, a biztonsági mentés nem nyitható meg.';

  @override
  String get passphrase => 'Jelmondat';

  @override
  String get confirmPassphrase => 'Jelmondat megerősítése';

  @override
  String get passphraseMismatch => 'A jelmondatok nem egyeznek.';

  @override
  String get archive => 'Archívum';

  @override
  String get archiveEmpty => 'Nincsenek archivált elemek';

  @override
  String get allArchivedTitle => 'Minden elem archiválva van';

  @override
  String get restore => 'Visszaállítás';

  @override
  String get permanentDelete => 'Végleges törlés';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Véglegesen törli a következőt: \"$listTitle\"? Ez nem vonható vissza.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed/$total kész';
  }

  @override
  String get onboardingTitle1 => 'Üdvözöljük a Pandoo-ban';

  @override
  String get onboardingBody1 =>
      'Ingyenes és privát feladatlistás alkalmazás. Fiók és felhő nélkül.';

  @override
  String get onboardingTitle2 => 'A listái ezen az eszközön maradnak';

  @override
  String get onboardingBody2 =>
      'Minden helyben tárolódik. Exportálj biztonsági mentést, amikor csak szeretnél.';

  @override
  String get onboardingTitle3 => 'Találd meg gyorsan a dolgokat';

  @override
  String get onboardingBody3 =>
      'Szervezd listákkal és címkékkel. Rögzíts egy listát, hogy felül maradjon.';

  @override
  String get onboardingNext => 'Következő';

  @override
  String get onboardingStart => 'Kezdés';

  @override
  String get onboardingSample => 'Kezdés mintalistával';

  @override
  String get onboardingSkip => 'Kihagyás';

  @override
  String get onboardingSwipeHint => 'Csúsztass a továbbiakhoz';

  @override
  String get sampleListName => 'Élelmiszer';

  @override
  String get sampleItemMilk => 'Tej';

  @override
  String get sampleItemEggs => 'Tojás';

  @override
  String get sampleItemBread => 'Kenyér';

  @override
  String get sampleListAdded => 'Mintalista hozzáadva';

  @override
  String get emptyHomeTitle => 'Még nincsenek listák';

  @override
  String get emptyHomeBody => 'Kezdéshez hozz létre egy listát.';

  @override
  String get emptyHomeCta => 'Lista létrehozása';

  @override
  String get emptyListTitle => 'Itt még nincs semmi';

  @override
  String get emptyListCta => 'Elem hozzáadása';

  @override
  String get noResultsTitle => 'Nincs találat';

  @override
  String noResultsMessage(Object query) {
    return 'Egyetlen elem sem felel meg a(z) \"$query\" keresésnek';
  }

  @override
  String get clearSearch => 'Keresés törlése';

  @override
  String get dueDate => 'Határidő';

  @override
  String get dueTime => 'Határidő időpontja';

  @override
  String get clearDueDate => 'Határidő törlése';

  @override
  String get sortByDueDate => 'Rendezés határidő szerint';

  @override
  String get showArchived => 'Az archiváltak megjelenítése';

  @override
  String get accentGreen => 'Zöld';

  @override
  String get accentBlue => 'Kék';

  @override
  String get accentPurple => 'Lila';

  @override
  String get accentOrange => 'Narancssárga';

  @override
  String get priority => 'Prioritás';

  @override
  String get priorityNone => 'Nincs';

  @override
  String get priorityLow => 'Alacsony';

  @override
  String get priorityMedium => 'Közepes';

  @override
  String get priorityHigh => 'Magas';

  @override
  String get sortByPriority => 'Rendezés prioritás szerint';

  @override
  String get note => 'Jegyzet';

  @override
  String get searchIncludeNotes => 'Keresés a jegyzetekben';

  @override
  String get dragToReorder => 'Húzza az átrendezéshez';

  @override
  String get tags => 'Címkék';

  @override
  String get addTagsHint => 'Címkék hozzáadása vesszővel elválasztva';

  @override
  String get noTagsYet => 'Még nincsenek címkék';

  @override
  String get notificationPermissionTitle =>
      'Határidő-emlékeztetők bekapcsolása';

  @override
  String get notificationPermissionMessage =>
      'A Pandoo emlékeztethet, amikor egy időponttal rendelkező elem ideje elérkezik. Az emlékeztetők ezen az eszközön maradnak.';

  @override
  String get notificationPermissionAction => 'Értesítések bekapcsolása';

  @override
  String get agendaTitle => 'Ma és közelgő';

  @override
  String get todayTab => 'Ma';

  @override
  String get upcomingTab => 'Közelgő';

  @override
  String get nothingDueToday => 'Mára nincs teendő';

  @override
  String get noUpcomingItems => 'Nincsenek közelgő elemek';

  @override
  String get quickAddTitle => 'Gyors hozzáadás';

  @override
  String get quickAddHint => 'Feladat, pl. holnap 17:00';

  @override
  String get quickAddList => 'Lista';

  @override
  String get quickAddNoDate => 'Nincs dátum';

  @override
  String get quickAddSave => 'Hozzáadás';

  @override
  String get customizeList => 'Lista testreszabása';

  @override
  String get listIcon => 'Ikon';

  @override
  String get listColor => 'Szín';

  @override
  String get listDefault => 'Alapértelmezett';

  @override
  String get save => 'Mentés';

  @override
  String get addSubtask => 'Részfeladat hozzáadása';

  @override
  String get completeSubtasksTitle => 'Részfeladatok befejezése?';

  @override
  String get completeSubtasksAll => 'Részfeladatok befejezése';

  @override
  String get completeOnlyItem => 'Csak ez az elem';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count részfeladat is törlődik.',
      one: '1 részfeladat is törlődik.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Főképernyő-widget';

  @override
  String get widgetSourceLabel => 'A widget ezt mutatja';

  @override
  String get widgetSourceHint =>
      'A widget akkor frissül, amikor a Pandoo megnyílik vagy a listái változnak.';

  @override
  String get repeat => 'Ismétlés';

  @override
  String get repeatEvery => 'Minden';

  @override
  String get repeatDaily => 'Naponta';

  @override
  String get repeatWeekly => 'Hetente';

  @override
  String get repeatMonthly => 'Havonta';

  @override
  String get repeatYearly => 'Évente';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Minden $count nap',
      one: 'Minden nap',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Minden $count hét',
      one: 'Minden héten',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Minden $count hónap',
      one: 'Minden hónapban',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Minden $count év',
      one: 'Minden évben',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Újdonságok';

  @override
  String get copyLink => 'Hivatkozás másolása';

  @override
  String get linkCopied => 'Hivatkozás másolva';

  @override
  String get linkCopyFailed => 'Nem sikerült másolni a hivatkozást';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
