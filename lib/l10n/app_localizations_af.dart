// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Afrikaans (`af`).
class AppLocalizationsAf extends AppLocalizations {
  AppLocalizationsAf([String locale = 'af']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Hernoem Lys';

  @override
  String get listName => 'Lysnaam';

  @override
  String get cancel => 'Kanselleer';

  @override
  String get rename => 'Hernoem';

  @override
  String get delete => 'Verwyder';

  @override
  String get deleteList => 'Verwyder Lys';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Is jy seker jy wil \"$listTitle\" verwyder?';
  }

  @override
  String get cleanCompleted => 'Verwyder Voltooide Items';

  @override
  String get cleanConfirmation =>
      'Verwyder alle voltooide items van hierdie lys?';

  @override
  String get clean => 'Verwyder';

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
  String get settings => 'Instellings';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'Stelsel';

  @override
  String get light => 'Lig';

  @override
  String get dark => 'Donker';

  @override
  String get close => 'Sluit';

  @override
  String get listExists => 'Lys Bestaan Reeds';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' bestaan reeds';
  }

  @override
  String get addNewList => 'Voeg nuwe lys by...';

  @override
  String get addNewItem => 'Voeg nuwe item by...';

  @override
  String get language => 'Taal';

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
  String get importBackup => 'Voer rugsteun in';

  @override
  String get importPreviewTitle => 'Voer rugsteun in';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Hierdie rugsteun het $lists lyste en $items items.\n$newLists lyste is nuut en $replacedLists bestaan reeds.\n$newItems items is nuut en $replacedItems bestaan reeds.';
  }

  @override
  String get importReplaceHint =>
      'Vervang verwyder elke huidige lys. \'n Rugsteun word eers gestoor.';

  @override
  String get importMerge => 'Saamvoeg';

  @override
  String get importReplace => 'Vervang alles';

  @override
  String get importCompleteTitle => 'Invoer voltooi';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Het $lists lyste en $items items ingevoer.';
  }

  @override
  String get importFailedTitle => 'Invoer het misluk';

  @override
  String get importFailedMessage =>
      'Die rugsteunkopie kon nie ingevoer word nie. Jou lyste is nie verander nie. Probeer weer.';

  @override
  String get importRestoreFailedMessage =>
      'Die invoer het misluk en jou vorige lyste kon nie herstel word nie. Voer die rugsteunkopie in wat Pandoo voor hierdie invoer gestoor het.';

  @override
  String get exportCalendar => 'Voer kalender uit';

  @override
  String get exportCsv => 'Voer CSV uit';

  @override
  String get csvFailedMessage =>
      'Die lêer kon nie geskryf word nie. Probeer weer.';

  @override
  String get csvShareFailedMessage =>
      'Die lêer kon nie gedeel word nie. Probeer weer.';

  @override
  String get encryptExport => 'Versleutel rugsteun';

  @override
  String get encryptExportWarning =>
      'Daar is geen manier om \'n verlore wagfrase te herstel nie. As jy dit vergeet, kan die rugsteun nie oopgemaak word nie.';

  @override
  String get passphrase => 'Wagfrase';

  @override
  String get confirmPassphrase => 'Bevestig wagfrase';

  @override
  String get passphraseMismatch => 'Wagfrases stem nie ooreen nie.';

  @override
  String get archive => 'Argief';

  @override
  String get archiveEmpty => 'Geen geargiveerde items nie';

  @override
  String get restore => 'Herstel';

  @override
  String get permanentDelete => 'Verwyder permanent';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Wil jy \"$listTitle\" permanent verwyder? Dit kan nie ongedaan gemaak word nie.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed van $total voltooi';
  }

  @override
  String get firstRunHeadline => 'Welkom by Pandoo';

  @override
  String get firstRunBody =>
      'Jou lyste bly op hierdie toestel. Skep een hieronder en pen, hernoem of verwyder dit dan uit die kieslys.';

  @override
  String get firstRunCreateList => 'Skep jou eerste lys';

  @override
  String get firstRunSample => 'Begin met \'n voorbeeldlys';

  @override
  String get sampleListName => 'Kruideniersware';

  @override
  String get sampleItemMilk => 'Melk';

  @override
  String get sampleItemEggs => 'Eiers';

  @override
  String get sampleItemBread => 'Brood';

  @override
  String get firstRunSkip => 'Slaan oor';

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
  String get noResultsTitle => 'Geen resultate';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Sperdatum';

  @override
  String get dueTime => 'Spertyd';

  @override
  String get clearDueDate => 'Vee sperdatum uit';

  @override
  String get sortByDueDate => 'Sorteer volgens sperdatum';

  @override
  String get showArchived => 'Wys geargiveerde';

  @override
  String get accentGreen => 'Groen';

  @override
  String get accentBlue => 'Blou';

  @override
  String get accentPurple => 'Pers';

  @override
  String get accentOrange => 'Oranje';

  @override
  String get priority => 'Prioriteit';

  @override
  String get priorityNone => 'Geen';

  @override
  String get priorityLow => 'Laag';

  @override
  String get priorityMedium => 'Gemiddeld';

  @override
  String get priorityHigh => 'Hoog';

  @override
  String get sortByPriority => 'Sorteer volgens prioriteit';

  @override
  String get note => 'Nota';

  @override
  String get searchIncludeNotes => 'Soek in notas';

  @override
  String get dragToReorder => 'Sleep om te herrangskik';

  @override
  String get tags => 'Etikette';

  @override
  String get addTagsHint => 'Voeg etikette by, geskei deur kommas';

  @override
  String get noTagsYet => 'Nog geen etikette nie';

  @override
  String get notificationPermissionTitle =>
      'Skakel herinneringe vir sperdatums aan';

  @override
  String get notificationPermissionMessage =>
      'Pandoo kan jou herinner wanneer \'n item met \'n spertyd op die sperdatum is. Herinneringe bly op hierdie toestel.';

  @override
  String get notificationPermissionAction => 'Skakel kennisgewings aan';

  @override
  String get agendaTitle => 'Vandag en binnekort';

  @override
  String get todayTab => 'Vandag';

  @override
  String get upcomingTab => 'Binnekort';

  @override
  String get nothingDueToday => 'Niks wat vandag gedoen moet word nie';

  @override
  String get noUpcomingItems => 'Geen komende items nie';

  @override
  String get quickAddTitle => 'Vinnig byvoeg';

  @override
  String get quickAddHint => 'Taak, bv. môre 17:00';

  @override
  String get quickAddList => 'Lys';

  @override
  String get quickAddNoDate => 'Geen datum';

  @override
  String get quickAddSave => 'Voeg by';

  @override
  String get customizeList => 'Pas lys aan';

  @override
  String get listIcon => 'Ikoon';

  @override
  String get listColor => 'Kleur';

  @override
  String get listDefault => 'Verstek';

  @override
  String get save => 'Stoor';

  @override
  String get addSubtask => 'Voeg subtaak by';

  @override
  String get completeSubtasksTitle => 'Voltooi subtake?';

  @override
  String get completeSubtasksAll => 'Voltooi subtake';

  @override
  String get completeOnlyItem => 'Slegs hierdie item';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtake sal ook uitgevee word.',
      one: '1 subtaak sal ook uitgevee word.',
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
  String get repeat => 'Herhaal';

  @override
  String get repeatEvery => 'Elke';

  @override
  String get repeatDaily => 'Daagliks';

  @override
  String get repeatWeekly => 'Weekliks';

  @override
  String get repeatMonthly => 'Maandeliks';

  @override
  String get repeatYearly => 'Jaarliks';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elke $count dae',
      one: 'Elke dag',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elke $count weke',
      one: 'Elke week',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elke $count maande',
      one: 'Elke maand',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elke $count jare',
      one: 'Elke jaar',
    );
    return '$_temp0';
  }
}
