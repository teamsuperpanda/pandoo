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
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Beállítások';

  @override
  String get theme => 'Téma';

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
  String get firstRunHeadline => 'Üdvözöljük a Pandoo-ban';

  @override
  String get firstRunBody =>
      'A listái ezen az eszközön maradnak. Hozzon létre egyet lent, majd rögzítse, nevezze át vagy törölje a menüjéből.';

  @override
  String get firstRunCreateList => 'Első lista létrehozása';

  @override
  String get firstRunSample => 'Kezdés mintalistával';

  @override
  String get sampleListName => 'Élelmiszer';

  @override
  String get sampleItemMilk => 'Tej';

  @override
  String get sampleItemEggs => 'Tojás';

  @override
  String get sampleItemBread => 'Kenyér';

  @override
  String get firstRunSkip => 'Kihagyás';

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
  String get noResultsTitle => 'Nincs találat';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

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
  String get widgetSectionTitle => 'Home-screen widget';

  @override
  String get widgetSourceLabel => 'Widget shows';

  @override
  String get widgetSourceHint =>
      'The widget updates when Pandoo opens or your lists change.';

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
}
