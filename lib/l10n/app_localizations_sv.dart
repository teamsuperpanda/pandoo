// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Byt Namn på Lista';

  @override
  String get listName => 'Listnamn';

  @override
  String get cancel => 'Avbryt';

  @override
  String get rename => 'Byt Namn';

  @override
  String get delete => 'Ta Bort';

  @override
  String get deleteList => 'Ta Bort Lista';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Är du säker på att du vill ta bort \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Rensa Färdiga Objekt';

  @override
  String get cleanConfirmation =>
      'Ta bort alla färdiga objekt från denna lista?';

  @override
  String get clean => 'Rensa';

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
  String get settings => 'Inställningar';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'System';

  @override
  String get light => 'Ljust';

  @override
  String get dark => 'Mörkt';

  @override
  String get close => 'Stäng';

  @override
  String get listExists => 'Listan Finns Redan';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' finns redan';
  }

  @override
  String get addNewList => 'Lägg till ny lista...';

  @override
  String get addNewItem => 'Lägg till nytt objekt...';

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
  String get importBackup => 'Importera säkerhetskopia';

  @override
  String get importPreviewTitle => 'Importera säkerhetskopia';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Den här säkerhetskopian har $lists listor och $items objekt.\n$newLists listor är nya och $replacedLists finns redan.\n$newItems objekt är nya och $replacedItems finns redan.';
  }

  @override
  String get importReplaceHint =>
      'Ersättning tar bort alla nuvarande listor. En säkerhetskopia sparas först.';

  @override
  String get importMerge => 'Slå samman';

  @override
  String get importReplace => 'Ersätt alla';

  @override
  String get importCompleteTitle => 'Import klar';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importerade $lists listor och $items objekt.';
  }

  @override
  String get importFailedTitle => 'Importen misslyckades';

  @override
  String get importFailedMessage =>
      'Säkerhetskopian kunde inte importeras. Dina listor ändrades inte. Försök igen.';

  @override
  String get importRestoreFailedMessage =>
      'Importen misslyckades och dina tidigare listor kunde inte återställas. Importera säkerhetskopian som Pandoo sparade före den här importen.';

  @override
  String get exportCalendar => 'Exportera kalender';

  @override
  String get exportCsv => 'Exportera CSV';

  @override
  String get csvFailedMessage => 'Filen kunde inte skrivas. Försök igen.';

  @override
  String get csvShareFailedMessage => 'Filen kunde inte delas. Försök igen.';

  @override
  String get encryptExport => 'Kryptera säkerhetskopia';

  @override
  String get encryptExportWarning =>
      'Det går inte att återställa en förlorad lösenordsfras. Om du glömmer den kan säkerhetskopian inte öppnas.';

  @override
  String get passphrase => 'Lösenordsfras';

  @override
  String get confirmPassphrase => 'Bekräfta lösenordsfras';

  @override
  String get passphraseMismatch => 'Lösenordsfraserna stämmer inte överens.';

  @override
  String get archive => 'Arkiv';

  @override
  String get archiveEmpty => 'Inga arkiverade objekt';

  @override
  String get restore => 'Återställ';

  @override
  String get permanentDelete => 'Ta bort permanent';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Ta bort \"$listTitle\" permanent? Detta kan inte ångras.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed av $total slutförda';
  }

  @override
  String get firstRunHeadline => 'Välkommen till Pandoo';

  @override
  String get firstRunBody =>
      'Dina listor stannar på den här enheten. Skapa en nedan och fäst, byt namn på eller ta bort den sedan från dess meny.';

  @override
  String get firstRunCreateList => 'Skapa din första lista';

  @override
  String get firstRunSample => 'Börja med en exempellista';

  @override
  String get sampleListName => 'Livsmedel';

  @override
  String get sampleItemMilk => 'Mjölk';

  @override
  String get sampleItemEggs => 'Ägg';

  @override
  String get sampleItemBread => 'Bröd';

  @override
  String get firstRunSkip => 'Hoppa över';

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
  String get noResultsTitle => 'Inga resultat';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Förfallodatum';

  @override
  String get dueTime => 'Förfallotid';

  @override
  String get clearDueDate => 'Rensa förfallodatum';

  @override
  String get sortByDueDate => 'Sortera efter förfallodatum';

  @override
  String get showArchived => 'Visa arkiverade';

  @override
  String get accentGreen => 'Grön';

  @override
  String get accentBlue => 'Blå';

  @override
  String get accentPurple => 'Lila';

  @override
  String get accentOrange => 'Orange';

  @override
  String get priority => 'Prioritet';

  @override
  String get priorityNone => 'Ingen';

  @override
  String get priorityLow => 'Låg';

  @override
  String get priorityMedium => 'Medel';

  @override
  String get priorityHigh => 'Hög';

  @override
  String get sortByPriority => 'Sortera efter prioritet';

  @override
  String get note => 'Anteckning';

  @override
  String get searchIncludeNotes => 'Sök i anteckningar';

  @override
  String get dragToReorder => 'Dra för att ändra ordning';

  @override
  String get tags => 'Taggar';

  @override
  String get addTagsHint => 'Lägg till taggar åtskilda av kommatecken';

  @override
  String get noTagsYet => 'Inga taggar ännu';

  @override
  String get notificationPermissionTitle =>
      'Slå på påminnelser för förfallodatum';

  @override
  String get notificationPermissionMessage =>
      'Pandoo kan påminna dig när tiden för ett objekt med klockslag är inne. Påminnelser stannar på den här enheten.';

  @override
  String get notificationPermissionAction => 'Slå på aviseringar';

  @override
  String get agendaTitle => 'Idag och kommande';

  @override
  String get todayTab => 'Idag';

  @override
  String get upcomingTab => 'Kommande';

  @override
  String get nothingDueToday => 'Inget för idag';

  @override
  String get noUpcomingItems => 'Inga kommande objekt';

  @override
  String get quickAddTitle => 'Snabbtillägg';

  @override
  String get quickAddHint => 'Uppgift, t.ex. i morgon 17:00';

  @override
  String get quickAddList => 'Lista';

  @override
  String get quickAddNoDate => 'Inget datum';

  @override
  String get quickAddSave => 'Lägg till';

  @override
  String get customizeList => 'Anpassa lista';

  @override
  String get listIcon => 'Ikon';

  @override
  String get listColor => 'Färg';

  @override
  String get listDefault => 'Standard';

  @override
  String get save => 'Spara';

  @override
  String get addSubtask => 'Lägg till deluppgift';

  @override
  String get completeSubtasksTitle => 'Slutför deluppgifter?';

  @override
  String get completeSubtasksAll => 'Slutför deluppgifter';

  @override
  String get completeOnlyItem => 'Endast det här objektet';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deluppgifter tas också bort.',
      one: '1 deluppgift tas också bort.',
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
  String get repeat => 'Upprepa';

  @override
  String get repeatEvery => 'Var';

  @override
  String get repeatDaily => 'Dagligen';

  @override
  String get repeatWeekly => 'Veckovis';

  @override
  String get repeatMonthly => 'Månadsvis';

  @override
  String get repeatYearly => 'Årligen';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Var $count dagar',
      one: 'Varje dag',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Var $count veckor',
      one: 'Varje vecka',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Var $count månader',
      one: 'Varje månad',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Var $count år',
      one: 'Varje år',
    );
    return '$_temp0';
  }
}
