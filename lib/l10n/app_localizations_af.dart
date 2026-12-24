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
      zero: 'Geen items',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Instellings';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Wissel tema';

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
  String get nameCannotBeEmpty => 'Naam kan nie leeg wees nie';

  @override
  String get pin => 'Vaspen';

  @override
  String get unpin => 'Losmaak';

  @override
  String get animateAddButton => 'Animasie';

  @override
  String get hapticFeedback => 'Haptiese terugvoer';

  @override
  String get searchItems => 'Soek items...';

  @override
  String completedItemLabel(Object title) {
    return 'Voltooi: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Nie voltooi nie: $title';
  }

  @override
  String get reorderList => 'Herrangskik lys';

  @override
  String get pinnedList => 'Vasgepende lys';

  @override
  String get moreOptions => 'Meer opsies';

  @override
  String get pinnedBoundaryMessage =>
      'Vasgepende lyste bly bo. Gebruik die kieslys om vas te pen of los te maak.';

  @override
  String get about => 'Aangaande';

  @override
  String versionLabel(Object version) {
    return 'Weergawe $version';
  }

  @override
  String get builtBy => 'Gebou deur Team Super Panda';

  @override
  String get privacy => 'Privaatheid';

  @override
  String get privacyStatement =>
      'Pandoo stoor alles op jou toestel. Daar is geen rekeninge, geen netwerkversoeke en geen telemetrie nie. Jou data verlaat nooit die toestel nie.';

  @override
  String get thirdPartyLicenses => 'Derde-party-lisensies';

  @override
  String get sourceCode => 'Bronkode';

  @override
  String get license => 'Lisensie';

  @override
  String get mitLicense => 'MIT-lisensie';

  @override
  String get settingsErrorTitle => 'Kon nie instelling stoor nie';

  @override
  String get settingsErrorMessage =>
      'Die verandering is teruggedraai. Probeer weer.';

  @override
  String get undo => 'Maak ongedaan';

  @override
  String get itemDeleted => 'Item uitgevee';

  @override
  String get completedItemsRemoved => 'Voltooide items verwyder';

  @override
  String get listDeleted => 'Lys uitgevee';

  @override
  String get storageErrorTitle => 'Kon nie stoor nie';

  @override
  String get storageErrorMessage =>
      'Die verandering kon nie gestoor word nie. Probeer weer.';

  @override
  String get startupErrorTitle => 'Kon nie plaaslike berging oopmaak nie';

  @override
  String get startupErrorMessage =>
      'Jou data is steeds op hierdie toestel. Probeer eers weer. As dit aanhou misluk, kopieer die diagnostiek of stel plaaslike data as laaste uitweg terug.';

  @override
  String get retry => 'Probeer weer';

  @override
  String get copyDiagnostics => 'Kopieer diagnostiek';

  @override
  String get diagnosticsCopied => 'Diagnostiek gekopieer';

  @override
  String get resetLocalData => 'Stel plaaslike data terug';

  @override
  String get resetConfirmTitle => 'Plaaslike data terugstel?';

  @override
  String get resetConfirmMessage =>
      'Dit vee elke lys en instelling op hierdie toestel uit en kan nie ongedaan gemaak word nie. Kopieer eers die diagnostiek as jy hulp wil met die herstel van die data.';

  @override
  String get nameTooLong => 'Naam moet 80 karakters of minder wees';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items kon nie gelees word nie',
      one: '1 item kon nie gelees word nie',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Die hele datalêer kon nie gelees word nie';

  @override
  String get exportRawData => 'Voer rou data uit';

  @override
  String rawDataSaved(String path) {
    return 'Rou data gestoor in $path';
  }

  @override
  String get rawDataExportFailed =>
      'Kon nie die rou data stoor nie. Probeer weer.';

  @override
  String get deepLinkNotFoundTitle => 'Kon nie skakel oopmaak nie';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Geen lys met die naam \"$name\" nie';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Daardie item is nie meer in \"$name\" nie';
  }

  @override
  String get deepLinkInvalid => 'Dit is nie \'n Pandoo-skakel nie';

  @override
  String get backup => 'Rugsteun';

  @override
  String get storageUsed => 'Gebruikte berging';

  @override
  String get exportBackup => 'Voer rugsteun uit';

  @override
  String get backupSavedTitle => 'Rugsteun gestoor';

  @override
  String backupSavedMessage(Object path) {
    return 'Gestoor in $path';
  }

  @override
  String get backupFailedMessage =>
      'Die rugsteun kon nie geskryf word nie. Probeer weer.';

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
  String get allArchivedTitle => 'Alle items geargiveer';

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
  String get onboardingTitle1 => 'Welkom by Pandoo';

  @override
  String get onboardingBody1 =>
      '\'n Gratis, privaat taaklystoepassing. Geen rekening en geen wolk nie.';

  @override
  String get onboardingTitle2 => 'Jou lyste bly op hierdie toestel';

  @override
  String get onboardingBody2 =>
      'Alles word plaaslik gestoor. Voer \'n rugsteun uit wanneer jy wil.';

  @override
  String get onboardingTitle3 => 'Vind dinge vinnig';

  @override
  String get onboardingBody3 =>
      'Organiseer met lyste en etikette. Vaspen \'n lys om dit bo te hou.';

  @override
  String get onboardingNext => 'Volgende';

  @override
  String get onboardingStart => 'Kom aan die gang';

  @override
  String get onboardingSample => 'Begin met \'n voorbeeldlys';

  @override
  String get onboardingSkip => 'Slaan oor';

  @override
  String get onboardingSwipeHint => 'Swiep om meer te sien';

  @override
  String get sampleListName => 'Kruideniersware';

  @override
  String get sampleItemMilk => 'Melk';

  @override
  String get sampleItemEggs => 'Eiers';

  @override
  String get sampleItemBread => 'Brood';

  @override
  String get sampleListAdded => 'Voorbeeldlys bygevoeg';

  @override
  String get emptyHomeTitle => 'Nog geen lyste nie';

  @override
  String get emptyHomeBody => 'Skep \'n lys om te begin.';

  @override
  String get emptyHomeCta => 'Skep \'n lys';

  @override
  String get emptyListTitle => 'Nog niks hier nie';

  @override
  String get emptyListCta => 'Voeg \'n item by';

  @override
  String get noResultsTitle => 'Geen resultate';

  @override
  String noResultsMessage(Object query) {
    return 'Geen items stem ooreen met \"$query\" nie';
  }

  @override
  String get clearSearch => 'Vee soektog uit';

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
  String get widgetSectionTitle => 'Tuisblad-widget';

  @override
  String get widgetSourceLabel => 'Widget wys';

  @override
  String get widgetSourceHint =>
      'Die widget word opgedateer wanneer Pandoo oopmaak of jou lyste verander.';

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

  @override
  String get whatsNew => 'Wat\'s nuut';

  @override
  String get copyLink => 'Kopieer skakel';

  @override
  String get linkCopied => 'Skakel gekopieer';

  @override
  String get linkCopyFailed => 'Kon nie die skakel kopieer nie';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
