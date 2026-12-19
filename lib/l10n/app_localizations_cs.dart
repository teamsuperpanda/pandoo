// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Přejmenovat Seznam';

  @override
  String get listName => 'Název Seznamu';

  @override
  String get cancel => 'Zrušit';

  @override
  String get rename => 'Přejmenovat';

  @override
  String get delete => 'Smazat';

  @override
  String get deleteList => 'Smazat Seznam';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Opravdu chcete smazat \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Vyčistit Dokončené Položky';

  @override
  String get cleanConfirmation =>
      'Odstranit všechny dokončené položky z tohoto seznamu?';

  @override
  String get clean => 'Vyčistit';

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
  String get settings => 'Nastavení';

  @override
  String get theme => 'Motiv';

  @override
  String get system => 'Systém';

  @override
  String get light => 'Světlý';

  @override
  String get dark => 'Tmavý';

  @override
  String get close => 'Zavřít';

  @override
  String get listExists => 'Seznam Již Existuje';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' již existuje';
  }

  @override
  String get addNewList => 'Přidat nový seznam...';

  @override
  String get addNewItem => 'Přidat novou položku...';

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
  String get importBackup => 'Importovat zálohu';

  @override
  String get importPreviewTitle => 'Importovat zálohu';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Tato záloha obsahuje $lists seznamů a $items položek.\n$newLists seznamů je nových a $replacedLists už existuje.\n$newItems položek je nových a $replacedItems už existuje.';
  }

  @override
  String get importReplaceHint =>
      'Nahrazení smaže všechny současné seznamy. Nejprve se uloží záloha.';

  @override
  String get importMerge => 'Sloučit';

  @override
  String get importReplace => 'Nahradit vše';

  @override
  String get importCompleteTitle => 'Import dokončen';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importováno $lists seznamů a $items položek.';
  }

  @override
  String get importFailedTitle => 'Import se nezdařil';

  @override
  String get importFailedMessage =>
      'Zálohu se nepodařilo importovat. Vaše seznamy nebyly změněny. Zkuste to znovu.';

  @override
  String get importRestoreFailedMessage =>
      'Import se nezdařil a předchozí seznamy nešlo obnovit. Importujte zálohu, kterou Pandoo uložil před tímto importem.';

  @override
  String get exportCalendar => 'Exportovat kalendář';

  @override
  String get exportCsv => 'Exportovat CSV';

  @override
  String get csvFailedMessage =>
      'Soubor se nepodařilo zapsat. Zkuste to znovu.';

  @override
  String get csvShareFailedMessage =>
      'Soubor se nepodařilo sdílet. Zkuste to znovu.';

  @override
  String get encryptExport => 'Šifrovat zálohu';

  @override
  String get encryptExportWarning =>
      'Ztracenou přístupovou frázi nelze nijak obnovit. Pokud ji zapomenete, zálohu nebude možné otevřít.';

  @override
  String get passphrase => 'Přístupová fráze';

  @override
  String get confirmPassphrase => 'Potvrdit přístupovou frázi';

  @override
  String get passphraseMismatch => 'Přístupové fráze se neshodují.';

  @override
  String get archive => 'Archiv';

  @override
  String get archiveEmpty => 'Žádné archivované položky';

  @override
  String get restore => 'Obnovit';

  @override
  String get permanentDelete => 'Trvale smazat';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Smazat \"$listTitle\" trvale? Tuto akci nelze vrátit zpět.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Dokončeno $completed z $total';
  }

  @override
  String get firstRunHeadline => 'Vítejte v Pandoo';

  @override
  String get firstRunBody =>
      'Vaše seznamy zůstávají v tomto zařízení. Vytvořte jeden níže a poté jej připněte, přejmenujte nebo smažte z jeho nabídky.';

  @override
  String get firstRunCreateList => 'Vytvořit první seznam';

  @override
  String get firstRunSample => 'Začít s ukázkovým seznamem';

  @override
  String get sampleListName => 'Potraviny';

  @override
  String get sampleItemMilk => 'Mléko';

  @override
  String get sampleItemEggs => 'Vejce';

  @override
  String get sampleItemBread => 'Chléb';

  @override
  String get firstRunSkip => 'Přeskočit';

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
  String get noResultsTitle => 'Žádné výsledky';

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
  String get clearDueDate => 'Vymazat termín';

  @override
  String get sortByDueDate => 'Seřadit podle termínu';

  @override
  String get showArchived => 'Zobrazit archivované';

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
  String get priorityNone => 'Žádná';

  @override
  String get priorityLow => 'Nízká';

  @override
  String get priorityMedium => 'Střední';

  @override
  String get priorityHigh => 'Vysoká';

  @override
  String get sortByPriority => 'Seřadit podle priority';

  @override
  String get note => 'Poznámka';

  @override
  String get searchIncludeNotes => 'Hledat v poznámkách';

  @override
  String get dragToReorder => 'Přetažením změníte pořadí';

  @override
  String get tags => 'Štítky';

  @override
  String get addTagsHint => 'Přidejte štítky oddělené čárkami';

  @override
  String get noTagsYet => 'Zatím žádné štítky';

  @override
  String get notificationPermissionTitle => 'Zapnout připomínky termínů';

  @override
  String get notificationPermissionMessage =>
      'Pandoo vám může připomenout, až nastane čas položky s termínem. Připomínky zůstávají v tomto zařízení.';

  @override
  String get notificationPermissionAction => 'Zapnout oznámení';

  @override
  String get agendaTitle => 'Dnes a nadcházející';

  @override
  String get todayTab => 'Dnes';

  @override
  String get upcomingTab => 'Nadcházející';

  @override
  String get nothingDueToday => 'Dnes nic není splatné';

  @override
  String get noUpcomingItems => 'Žádné nadcházející položky';

  @override
  String get quickAddTitle => 'Rychlé přidání';

  @override
  String get quickAddHint => 'Úkol, např. zítra 17:00';

  @override
  String get quickAddList => 'Seznam';

  @override
  String get quickAddNoDate => 'Bez data';

  @override
  String get quickAddSave => 'Přidat';

  @override
  String get customizeList => 'Přizpůsobit seznam';

  @override
  String get listIcon => 'Ikona';

  @override
  String get listColor => 'Barva';

  @override
  String get listDefault => 'Výchozí';

  @override
  String get save => 'Uložit';

  @override
  String get addSubtask => 'Přidat podúkol';

  @override
  String get completeSubtasksTitle => 'Dokončit podúkoly?';

  @override
  String get completeSubtasksAll => 'Dokončit podúkoly';

  @override
  String get completeOnlyItem => 'Pouze tato položka';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podúkolů bude také smazáno.',
      one: '1 podúkol bude také smazán.',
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
  String get repeat => 'Opakování';

  @override
  String get repeatEvery => 'Každý';

  @override
  String get repeatDaily => 'Denně';

  @override
  String get repeatWeekly => 'Týdně';

  @override
  String get repeatMonthly => 'Měsíčně';

  @override
  String get repeatYearly => 'Ročně';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count dní',
      one: 'Každý den',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count týdnů',
      one: 'Každý týden',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count měsíců',
      one: 'Každý měsíc',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count let',
      one: 'Každý rok',
    );
    return '$_temp0';
  }
}
