// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Omdøb Liste';

  @override
  String get listName => 'Listenavn';

  @override
  String get cancel => 'Annuller';

  @override
  String get rename => 'Omdøb';

  @override
  String get delete => 'Slet';

  @override
  String get deleteList => 'Slet Liste';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Er du sikker på, at du vil slette \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Ryd Færdige Elementer';

  @override
  String get cleanConfirmation =>
      'Fjern alle færdige elementer fra denne liste?';

  @override
  String get clean => 'Ryd';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer',
      one: '1 element',
      zero: 'Igen elementer',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Indstillinger';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Skift tema';

  @override
  String get system => 'System';

  @override
  String get light => 'Lys';

  @override
  String get dark => 'Mørk';

  @override
  String get close => 'Luk';

  @override
  String get listExists => 'Listen Findes Allerede';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' findes allerede';
  }

  @override
  String get addNewList => 'Tilføj ny liste...';

  @override
  String get addNewItem => 'Tilføj nyt element...';

  @override
  String get language => 'Sprog';

  @override
  String get nameCannotBeEmpty => 'Navnet må ikke være tomt';

  @override
  String get pin => 'Fastgør';

  @override
  String get unpin => 'Løsn';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get hapticFeedback => 'Haptisk feedback';

  @override
  String get searchItems => 'Søg efter elementer...';

  @override
  String completedItemLabel(Object title) {
    return 'Fuldført: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Ikke fuldført: $title';
  }

  @override
  String get reorderList => 'Omarrangér liste';

  @override
  String get pinnedList => 'Fastgjort liste';

  @override
  String get moreOptions => 'Flere valgmuligheder';

  @override
  String get pinnedBoundaryMessage =>
      'Fastgjorte lister bliver øverst. Brug menuen til at fastgøre eller løsne.';

  @override
  String get about => 'Om';

  @override
  String versionLabel(Object version) {
    return 'Version $version';
  }

  @override
  String get builtBy => 'Bygget af Team Super Panda';

  @override
  String get privacy => 'Privatliv';

  @override
  String get privacyStatement =>
      'Pandoo gemmer alt på din enhed. Der er ingen konti, ingen netværksanmodninger og ingen telemetri. Dine data forlader aldrig enheden.';

  @override
  String get thirdPartyLicenses => 'Tredjepartslicenser';

  @override
  String get sourceCode => 'Kildekode';

  @override
  String get license => 'Licens';

  @override
  String get mitLicense => 'MIT-licens';

  @override
  String get settingsErrorTitle => 'Indstillingen kunne ikke gemmes';

  @override
  String get settingsErrorMessage =>
      'Ændringen blev rullet tilbage. Prøv igen.';

  @override
  String get undo => 'Fortryd';

  @override
  String get itemDeleted => 'Element slettet';

  @override
  String get completedItemsRemoved => 'Færdige elementer fjernet';

  @override
  String get listDeleted => 'Liste slettet';

  @override
  String get storageErrorTitle => 'Kunne ikke gemme';

  @override
  String get storageErrorMessage => 'Ændringen kunne ikke gemmes. Prøv igen.';

  @override
  String get startupErrorTitle => 'Lokal lagring kunne ikke åbnes';

  @override
  String get startupErrorMessage =>
      'Dine data ligger stadig på denne enhed. Prøv igen først. Hvis det bliver ved med at fejle, kan du kopiere diagnostikken eller nulstille lokale data som en sidste udvej.';

  @override
  String get retry => 'Prøv igen';

  @override
  String get copyDiagnostics => 'Kopiér diagnostik';

  @override
  String get diagnosticsCopied => 'Diagnostik kopieret';

  @override
  String get resetLocalData => 'Nulstil lokale data';

  @override
  String get resetConfirmTitle => 'Nulstil lokale data?';

  @override
  String get resetConfirmMessage =>
      'Dette sletter hver liste og indstilling på denne enhed og kan ikke fortrydes. Kopiér først diagnostikken, hvis du vil have hjælp til at gendanne dataene.';

  @override
  String get nameTooLong => 'Navnet må højst være på 80 tegn';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer kunne ikke læses',
      one: '1 element kunne ikke læses',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Hele datafilen kunne ikke læses';

  @override
  String get exportRawData => 'Eksportér rådata';

  @override
  String rawDataSaved(String path) {
    return 'Rådata gemt i $path';
  }

  @override
  String get rawDataExportFailed => 'Rådataene kunne ikke gemmes. Prøv igen.';

  @override
  String get deepLinkNotFoundTitle => 'Kunne ikke åbne link';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Ingen liste med navnet \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Det element findes ikke længere i \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Det er ikke et Pandoo-link';

  @override
  String get backup => 'Sikkerhedskopi';

  @override
  String get storageUsed => 'Anvendt lagerplads';

  @override
  String get exportBackup => 'Eksportér sikkerhedskopi';

  @override
  String get backupSavedTitle => 'Sikkerhedskopi gemt';

  @override
  String backupSavedMessage(Object path) {
    return 'Gemt i $path';
  }

  @override
  String get backupFailedMessage =>
      'Sikkerhedskopien kunne ikke skrives. Prøv igen.';

  @override
  String get importBackup => 'Importér sikkerhedskopi';

  @override
  String get importPreviewTitle => 'Importér sikkerhedskopi';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Denne sikkerhedskopi har $lists lister og $items elementer.\n$newLists lister er nye, og $replacedLists findes allerede.\n$newItems elementer er nye, og $replacedItems findes allerede.';
  }

  @override
  String get importReplaceHint =>
      'Erstatning sletter alle nuværende lister. Der gemmes først en sikkerhedskopi.';

  @override
  String get importMerge => 'Flet';

  @override
  String get importReplace => 'Erstat alle';

  @override
  String get importCompleteTitle => 'Import fuldført';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importerede $lists lister og $items elementer.';
  }

  @override
  String get importFailedTitle => 'Import mislykkedes';

  @override
  String get importFailedMessage =>
      'Sikkerhedskopien kunne ikke importeres. Dine lister er ikke ændret. Prøv igen.';

  @override
  String get importRestoreFailedMessage =>
      'Importen mislykkedes, og dine tidligere lister kunne ikke gendannes. Importér den sikkerhedskopi, som Pandoo gemte før denne import.';

  @override
  String get exportCalendar => 'Eksportér kalender';

  @override
  String get exportCsv => 'Eksporter CSV';

  @override
  String get csvFailedMessage => 'Filen kunne ikke skrives. Prøv igen.';

  @override
  String get csvShareFailedMessage => 'Filen kunne ikke deles. Prøv igen.';

  @override
  String get encryptExport => 'Kryptér backup';

  @override
  String get encryptExportWarning =>
      'Der er ingen måde at gendanne en mistet adgangsfrase. Hvis du glemmer den, kan backuppen ikke åbnes.';

  @override
  String get passphrase => 'Adgangsfrase';

  @override
  String get confirmPassphrase => 'Bekræft adgangsfrase';

  @override
  String get passphraseMismatch => 'Adgangsfraserne er ikke ens.';

  @override
  String get archive => 'Arkiv';

  @override
  String get archiveEmpty => 'Ingen arkiverede elementer';

  @override
  String get allArchivedTitle => 'Alle elementer er arkiverede';

  @override
  String get restore => 'Gendan';

  @override
  String get permanentDelete => 'Slet permanent';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Vil du slette \"$listTitle\" permanent? Dette kan ikke fortrydes.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed af $total fuldført';
  }

  @override
  String get onboardingTitle1 => 'Velkommen til Pandoo';

  @override
  String get onboardingBody1 =>
      'En gratis og privat app til opgavelister. Ingen konto og ingen sky.';

  @override
  String get onboardingTitle2 => 'Dine lister bliver på denne enhed';

  @override
  String get onboardingBody2 =>
      'Alt gemmes lokalt. Eksportér en sikkerhedskopi, når du vil.';

  @override
  String get onboardingTitle3 => 'Find ting hurtigt';

  @override
  String get onboardingBody3 =>
      'Organisér med lister og mærker. Fastgør en liste, så den bliver øverst.';

  @override
  String get onboardingNext => 'Næste';

  @override
  String get onboardingStart => 'Kom i gang';

  @override
  String get onboardingSample => 'Start med en eksempelliste';

  @override
  String get onboardingSkip => 'Spring over';

  @override
  String get onboardingSwipeHint => 'Stryg for at se mere';

  @override
  String get sampleListName => 'Dagligvarer';

  @override
  String get sampleItemMilk => 'Mælk';

  @override
  String get sampleItemEggs => 'Æg';

  @override
  String get sampleItemBread => 'Brød';

  @override
  String get sampleListAdded => 'Eksempelliste tilføjet';

  @override
  String get emptyHomeTitle => 'Ingen lister endnu';

  @override
  String get emptyHomeBody => 'Opret en liste for at komme i gang.';

  @override
  String get emptyHomeCta => 'Opret en liste';

  @override
  String get emptyListTitle => 'Ikke noget her endnu';

  @override
  String get emptyListCta => 'Tilføj et element';

  @override
  String get noResultsTitle => 'Ingen resultater';

  @override
  String noResultsMessage(Object query) {
    return 'Ingen elementer matcher \"$query\"';
  }

  @override
  String get clearSearch => 'Ryd søgning';

  @override
  String get dueDate => 'Forfaldsdato';

  @override
  String get dueTime => 'Forfaldstid';

  @override
  String get clearDueDate => 'Ryd forfaldsdato';

  @override
  String get sortByDueDate => 'Sortér efter forfaldsdato';

  @override
  String get showArchived => 'Vis arkiverede';

  @override
  String get accentGreen => 'Grøn';

  @override
  String get accentBlue => 'Blå';

  @override
  String get accentPurple => 'Lilla';

  @override
  String get accentOrange => 'Orange';

  @override
  String get priority => 'Prioritet';

  @override
  String get priorityNone => 'Ingen';

  @override
  String get priorityLow => 'Lav';

  @override
  String get priorityMedium => 'Mellem';

  @override
  String get priorityHigh => 'Høj';

  @override
  String get sortByPriority => 'Sortér efter prioritet';

  @override
  String get note => 'Note';

  @override
  String get searchIncludeNotes => 'Søg i noter';

  @override
  String get dragToReorder => 'Træk for at omarrangere';

  @override
  String get tags => 'Mærker';

  @override
  String get addTagsHint => 'Tilføj mærker adskilt af kommaer';

  @override
  String get noTagsYet => 'Ingen mærker endnu';

  @override
  String get notificationPermissionTitle =>
      'Slå på påmindelser for forfaldsdato';

  @override
  String get notificationPermissionMessage =>
      'Pandoo kan minde dig om, når tiden for et element med et klokkeslæt kommer. Påmindelser bliver på denne enhed.';

  @override
  String get notificationPermissionAction => 'Slå notifikationer til';

  @override
  String get agendaTitle => 'I dag og kommende';

  @override
  String get todayTab => 'I dag';

  @override
  String get upcomingTab => 'Kommende';

  @override
  String get nothingDueToday => 'Intet forfalder i dag';

  @override
  String get noUpcomingItems => 'Ingen kommende elementer';

  @override
  String get quickAddTitle => 'Hurtig tilføjelse';

  @override
  String get quickAddHint => 'Opgave, f.eks. i morgen 17:00';

  @override
  String get quickAddList => 'Liste';

  @override
  String get quickAddNoDate => 'Ingen dato';

  @override
  String get quickAddSave => 'Tilføj';

  @override
  String get customizeList => 'Tilpas liste';

  @override
  String get listIcon => 'Ikon';

  @override
  String get listColor => 'Farve';

  @override
  String get listDefault => 'Standard';

  @override
  String get save => 'Gem';

  @override
  String get addSubtask => 'Tilføj delopgave';

  @override
  String get completeSubtasksTitle => 'Fuldfør delopgaver?';

  @override
  String get completeSubtasksAll => 'Fuldfør delopgaver';

  @override
  String get completeOnlyItem => 'Kun dette element';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count delopgaver slettes også.',
      one: '1 delopgave slettes også.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Startskærms-widget';

  @override
  String get widgetSourceLabel => 'Widget viser';

  @override
  String get widgetSourceHint =>
      'Widgetten opdateres, når Pandoo åbnes, eller dine lister ændres.';

  @override
  String get repeat => 'Gentag';

  @override
  String get repeatEvery => 'Hver';

  @override
  String get repeatDaily => 'Dagligt';

  @override
  String get repeatWeekly => 'Ugentligt';

  @override
  String get repeatMonthly => 'Månedligt';

  @override
  String get repeatYearly => 'Årligt';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hver $count dage',
      one: 'Hver dag',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hver $count uger',
      one: 'Hver uge',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hver $count måneder',
      one: 'Hver måned',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hvert $count år',
      one: 'Hvert år',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Hvad er nyt';

  @override
  String get copyLink => 'Kopiér link';

  @override
  String get linkCopied => 'Link kopieret';

  @override
  String get linkCopyFailed => 'Kunne ikke kopiere linket';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
