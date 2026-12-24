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
      other: '$count objekt',
      one: '1 objekt',
      zero: 'Inga objekt',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Inställningar';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Växla tema';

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
  String get nameCannotBeEmpty => 'Namnet får inte vara tomt';

  @override
  String get pin => 'Fäst';

  @override
  String get unpin => 'Lossa';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get hapticFeedback => 'Haptisk återkoppling';

  @override
  String get searchItems => 'Sök efter objekt...';

  @override
  String completedItemLabel(Object title) {
    return 'Slutfört: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Inte slutfört: $title';
  }

  @override
  String get reorderList => 'Ändra ordning på lista';

  @override
  String get pinnedList => 'Fäst lista';

  @override
  String get moreOptions => 'Fler alternativ';

  @override
  String get pinnedBoundaryMessage =>
      'Fästa listor ligger kvar högst upp. Använd menyn för att fästa eller ta loss.';

  @override
  String get about => 'Om';

  @override
  String versionLabel(Object version) {
    return 'Version $version';
  }

  @override
  String get builtBy => 'Byggd av Team Super Panda';

  @override
  String get privacy => 'Integritet';

  @override
  String get privacyStatement =>
      'Pandoo lagrar allt på din enhet. Det finns inga konton, inga nätverksförfrågningar och ingen telemetri. Dina data lämnar aldrig enheten.';

  @override
  String get thirdPartyLicenses => 'Tredjepartslicenser';

  @override
  String get sourceCode => 'Källkod';

  @override
  String get license => 'Licens';

  @override
  String get mitLicense => 'MIT-licens';

  @override
  String get settingsErrorTitle => 'Kunde inte spara inställningen';

  @override
  String get settingsErrorMessage => 'Ändringen återställdes. Försök igen.';

  @override
  String get undo => 'Ångra';

  @override
  String get itemDeleted => 'Objekt borttaget';

  @override
  String get completedItemsRemoved => 'Färdiga objekt borttagna';

  @override
  String get listDeleted => 'Lista borttagen';

  @override
  String get storageErrorTitle => 'Kunde inte spara';

  @override
  String get storageErrorMessage => 'Ändringen kunde inte sparas. Försök igen.';

  @override
  String get startupErrorTitle => 'Kunde inte öppna lokal lagring';

  @override
  String get startupErrorMessage =>
      'Dina data finns fortfarande på den här enheten. Försök igen först. Om det fortsätter att misslyckas kan du kopiera diagnostiken eller återställa lokala data som en sista utväg.';

  @override
  String get retry => 'Försök igen';

  @override
  String get copyDiagnostics => 'Kopiera diagnostik';

  @override
  String get diagnosticsCopied => 'Diagnostik kopierad';

  @override
  String get resetLocalData => 'Återställ lokala data';

  @override
  String get resetConfirmTitle => 'Återställa lokala data?';

  @override
  String get resetConfirmMessage =>
      'Detta tar bort varje lista och inställning på den här enheten och kan inte ångras. Kopiera diagnostiken först om du vill ha hjälp med att återställa data.';

  @override
  String get nameTooLong => 'Namnet får vara högst 80 tecken';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objekt kunde inte läsas',
      one: '1 objekt kunde inte läsas',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Hela datafilen kunde inte läsas';

  @override
  String get exportRawData => 'Exportera rådata';

  @override
  String rawDataSaved(String path) {
    return 'Rådata sparad i $path';
  }

  @override
  String get rawDataExportFailed => 'Rådata kunde inte sparas. Försök igen.';

  @override
  String get deepLinkNotFoundTitle => 'Kunde inte öppna länk';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Ingen lista med namnet \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Det objektet finns inte längre i \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Det är inte en Pandoo-länk';

  @override
  String get backup => 'Säkerhetskopia';

  @override
  String get storageUsed => 'Använt lagringsutrymme';

  @override
  String get exportBackup => 'Exportera säkerhetskopia';

  @override
  String get backupSavedTitle => 'Säkerhetskopia sparad';

  @override
  String backupSavedMessage(Object path) {
    return 'Sparad i $path';
  }

  @override
  String get backupFailedMessage =>
      'Säkerhetskopian kunde inte skrivas. Försök igen.';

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
  String get allArchivedTitle => 'Alla objekt är arkiverade';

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
  String get onboardingTitle1 => 'Välkommen till Pandoo';

  @override
  String get onboardingBody1 =>
      'En gratis och privat app för uppgiftslistor. Inget konto och ingen molntjänst.';

  @override
  String get onboardingTitle2 => 'Dina listor stannar på den här enheten';

  @override
  String get onboardingBody2 =>
      'Allt sparas lokalt. Exportera en säkerhetskopia när du vill.';

  @override
  String get onboardingTitle3 => 'Hitta saker snabbt';

  @override
  String get onboardingBody3 =>
      'Organisera med listor och taggar. Fäst en lista så att den stannar överst.';

  @override
  String get onboardingNext => 'Nästa';

  @override
  String get onboardingStart => 'Kom igång';

  @override
  String get onboardingSample => 'Börja med en exempellista';

  @override
  String get onboardingSkip => 'Hoppa över';

  @override
  String get onboardingSwipeHint => 'Svep för att se mer';

  @override
  String get sampleListName => 'Livsmedel';

  @override
  String get sampleItemMilk => 'Mjölk';

  @override
  String get sampleItemEggs => 'Ägg';

  @override
  String get sampleItemBread => 'Bröd';

  @override
  String get sampleListAdded => 'Exempellista tillagd';

  @override
  String get emptyHomeTitle => 'Inga listor ännu';

  @override
  String get emptyHomeBody => 'Skapa en lista för att komma igång.';

  @override
  String get emptyHomeCta => 'Skapa en lista';

  @override
  String get emptyListTitle => 'Inget här ännu';

  @override
  String get emptyListCta => 'Lägg till ett objekt';

  @override
  String get noResultsTitle => 'Inga resultat';

  @override
  String noResultsMessage(Object query) {
    return 'Inga objekt matchar \"$query\"';
  }

  @override
  String get clearSearch => 'Rensa sökningen';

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
  String get widgetSectionTitle => 'Widget på hemskärmen';

  @override
  String get widgetSourceLabel => 'Widget visar';

  @override
  String get widgetSourceHint =>
      'Widgeten uppdateras när Pandoo öppnas eller dina listor ändras.';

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

  @override
  String get whatsNew => 'Nyheter';

  @override
  String get copyLink => 'Kopiera länk';

  @override
  String get linkCopied => 'Länk kopierad';

  @override
  String get linkCopyFailed => 'Kunde inte kopiera länken';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
