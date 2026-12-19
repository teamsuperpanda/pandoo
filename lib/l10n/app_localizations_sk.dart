// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Premenovať Zoznam';

  @override
  String get listName => 'Názov Zoznamu';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get rename => 'Premenovať';

  @override
  String get delete => 'Vymazať';

  @override
  String get deleteList => 'Vymazať Zoznam';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Naozaj chcete vymazať \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Vyčistiť Dokončené Položky';

  @override
  String get cleanConfirmation =>
      'Odstrániť všetky dokončené položky z tohto zoznamu?';

  @override
  String get clean => 'Vyčistiť';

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
  String get settings => 'Nastavenia';

  @override
  String get theme => 'Téma';

  @override
  String get system => 'Systém';

  @override
  String get light => 'Svetlá';

  @override
  String get dark => 'Tmavá';

  @override
  String get close => 'Zavrieť';

  @override
  String get listExists => 'Zoznam Už Existuje';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' už existuje';
  }

  @override
  String get addNewList => 'Pridať nový zoznam...';

  @override
  String get addNewItem => 'Pridať novú položku...';

  @override
  String get language => 'Jazyk';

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
  String get importBackup => 'Importovať zálohu';

  @override
  String get importPreviewTitle => 'Importovať zálohu';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Táto záloha obsahuje $lists zoznamov a $items položiek.\n$newLists zoznamov je nových a $replacedLists už existuje.\n$newItems položiek je nových a $replacedItems už existuje.';
  }

  @override
  String get importReplaceHint =>
      'Nahradenie vymaže všetky aktuálne zoznamy. Najprv sa uloží záloha.';

  @override
  String get importMerge => 'Zlúčiť';

  @override
  String get importReplace => 'Nahradiť všetko';

  @override
  String get importCompleteTitle => 'Import dokončený';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importovaných $lists zoznamov a $items položiek.';
  }

  @override
  String get importFailedTitle => 'Import zlyhal';

  @override
  String get importFailedMessage =>
      'Zálohu sa nepodarilo importovať. Vaše zoznamy neboli zmenené. Skúste to znova.';

  @override
  String get importRestoreFailedMessage =>
      'Import zlyhal a predchádzajúce zoznamy nebolo možné obnoviť. Importujte zálohu, ktorú Pandoo uložil pred týmto importom.';

  @override
  String get exportCalendar => 'Exportovať kalendár';

  @override
  String get exportCsv => 'Exportovať CSV';

  @override
  String get csvFailedMessage =>
      'Súbor sa nepodarilo zapísať. Skúste to znova.';

  @override
  String get csvShareFailedMessage =>
      'Súbor sa nepodarilo zdieľať. Skúste to znova.';

  @override
  String get encryptExport => 'Šifrovať zálohu';

  @override
  String get encryptExportWarning =>
      'Stratenú prístupovú frázu nie je možné obnoviť. Ak ju zabudnete, zálohu nebude možné otvoriť.';

  @override
  String get passphrase => 'Prístupová fráza';

  @override
  String get confirmPassphrase => 'Potvrdiť prístupovú frázu';

  @override
  String get passphraseMismatch => 'Prístupové frázy sa nezhodujú.';

  @override
  String get archive => 'Archív';

  @override
  String get archiveEmpty => 'Žiadne archivované položky';

  @override
  String get restore => 'Obnoviť';

  @override
  String get permanentDelete => 'Trvalo odstrániť';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Odstrániť \"$listTitle\" natrvalo? Túto akciu nie je možné vrátiť.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Dokončených $completed z $total';
  }

  @override
  String get firstRunHeadline => 'Vitajte v Pandoo';

  @override
  String get firstRunBody =>
      'Vaše zoznamy zostávajú v tomto zariadení. Vytvorte jeden nižšie a potom ho pripnite, premenujte alebo vymažte z jeho ponuky.';

  @override
  String get firstRunCreateList => 'Vytvoriť prvý zoznam';

  @override
  String get firstRunSample => 'Začať s ukážkovým zoznamom';

  @override
  String get sampleListName => 'Potraviny';

  @override
  String get sampleItemMilk => 'Mlieko';

  @override
  String get sampleItemEggs => 'Vajcia';

  @override
  String get sampleItemBread => 'Chlieb';

  @override
  String get firstRunSkip => 'Preskočiť';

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
  String get noResultsTitle => 'Žiadne výsledky';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Termín';

  @override
  String get dueTime => 'Čas termínu';

  @override
  String get clearDueDate => 'Vymazať termín';

  @override
  String get sortByDueDate => 'Zoradiť podľa termínu';

  @override
  String get showArchived => 'Zobraziť archivované';

  @override
  String get accentGreen => 'Zelená';

  @override
  String get accentBlue => 'Modrá';

  @override
  String get accentPurple => 'Fialová';

  @override
  String get accentOrange => 'Oranžová';

  @override
  String get priority => 'Priorita';

  @override
  String get priorityNone => 'Žiadna';

  @override
  String get priorityLow => 'Nízka';

  @override
  String get priorityMedium => 'Stredná';

  @override
  String get priorityHigh => 'Vysoká';

  @override
  String get sortByPriority => 'Zoradiť podľa priority';

  @override
  String get note => 'Poznámka';

  @override
  String get searchIncludeNotes => 'Hľadať v poznámkach';

  @override
  String get dragToReorder => 'Potiahnutím zmeníte poradie';

  @override
  String get tags => 'Štítky';

  @override
  String get addTagsHint => 'Pridajte štítky oddelené čiarkami';

  @override
  String get noTagsYet => 'Zatiaľ žiadne štítky';

  @override
  String get notificationPermissionTitle => 'Zapnúť pripomienky termínov';

  @override
  String get notificationPermissionMessage =>
      'Pandoo vám môže pripomenúť, keď nastane čas položky s časom. Pripomienky zostávajú v tomto zariadení.';

  @override
  String get notificationPermissionAction => 'Zapnúť oznámenia';

  @override
  String get agendaTitle => 'Dnes a nadchádzajúce';

  @override
  String get todayTab => 'Dnes';

  @override
  String get upcomingTab => 'Nadchádzajúce';

  @override
  String get nothingDueToday => 'Dnes nič nie je';

  @override
  String get noUpcomingItems => 'Žiadne nadchádzajúce položky';

  @override
  String get quickAddTitle => 'Rýchle pridanie';

  @override
  String get quickAddHint => 'Úloha, napr. zajtra 17:00';

  @override
  String get quickAddList => 'Zoznam';

  @override
  String get quickAddNoDate => 'Bez dátumu';

  @override
  String get quickAddSave => 'Pridať';

  @override
  String get customizeList => 'Prispôsobiť zoznam';

  @override
  String get listIcon => 'Ikona';

  @override
  String get listColor => 'Farba';

  @override
  String get listDefault => 'Predvolené';

  @override
  String get save => 'Uložiť';

  @override
  String get addSubtask => 'Pridať podúlohu';

  @override
  String get completeSubtasksTitle => 'Dokončiť podúlohy?';

  @override
  String get completeSubtasksAll => 'Dokončiť podúlohy';

  @override
  String get completeOnlyItem => 'Iba táto položka';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podúloh bude tiež odstránených.',
      one: '1 podúloha bude tiež odstránená.',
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
  String get repeat => 'Opakovať';

  @override
  String get repeatEvery => 'Každé';

  @override
  String get repeatDaily => 'Denne';

  @override
  String get repeatWeekly => 'Týždenne';

  @override
  String get repeatMonthly => 'Mesačne';

  @override
  String get repeatYearly => 'Ročne';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count dní',
      few: 'Každé $count dni',
      one: 'Každý deň',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count týždňov',
      few: 'Každé $count týždne',
      one: 'Každý týždeň',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count mesiacov',
      few: 'Každé $count mesiace',
      one: 'Každý mesiac',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count rokov',
      few: 'Každé $count roky',
      one: 'Každý rok',
    );
    return '$_temp0';
  }
}
