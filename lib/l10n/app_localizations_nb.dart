// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Gi Nytt Navn til Liste';

  @override
  String get listName => 'Listenavn';

  @override
  String get cancel => 'Avbryt';

  @override
  String get rename => 'Gi Nytt Navn';

  @override
  String get delete => 'Slett';

  @override
  String get deleteList => 'Slett Liste';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Er du sikker på at du vil slette \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Fjern Fullførte Elementer';

  @override
  String get cleanConfirmation =>
      'Fjerne alle fullførte elementer fra denne listen?';

  @override
  String get clean => 'Fjern';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer',
      one: '1 element',
      zero: 'Ingen elementer',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Innstillinger';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Bytt tema';

  @override
  String get system => 'System';

  @override
  String get light => 'Lys';

  @override
  String get dark => 'Mørk';

  @override
  String get close => 'Lukk';

  @override
  String get listExists => 'Listen Finnes Allerede';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' finnes allerede';
  }

  @override
  String get addNewList => 'Legg til ny liste...';

  @override
  String get addNewItem => 'Legg til nytt element...';

  @override
  String get language => 'Språk';

  @override
  String get nameCannotBeEmpty => 'Navnet kan ikke være tomt';

  @override
  String get pin => 'Fest';

  @override
  String get unpin => 'Løsne';

  @override
  String get animateAddButton => 'Animasjon';

  @override
  String get hapticFeedback => 'Haptisk tilbakemelding';

  @override
  String get searchItems => 'Søk etter elementer...';

  @override
  String completedItemLabel(Object title) {
    return 'Fullført: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Ikke fullført: $title';
  }

  @override
  String get reorderList => 'Endre rekkefølge på liste';

  @override
  String get pinnedList => 'Festet liste';

  @override
  String get moreOptions => 'Flere alternativer';

  @override
  String get pinnedBoundaryMessage =>
      'Festede lister blir værende øverst. Bruk menyen for å feste eller løsne.';

  @override
  String get about => 'Om';

  @override
  String versionLabel(Object version) {
    return 'Versjon $version';
  }

  @override
  String get builtBy => 'Laget av Team Super Panda';

  @override
  String get privacy => 'Personvern';

  @override
  String get privacyStatement =>
      'Pandoo lagrer alt på enheten din. Det finnes ingen kontoer, ingen nettverksforespørsler og ingen telemetri. Dataene dine forlater aldri enheten.';

  @override
  String get thirdPartyLicenses => 'Tredjepartslicenser';

  @override
  String get sourceCode => 'Kildekode';

  @override
  String get license => 'Lisens';

  @override
  String get mitLicense => 'MIT-lisens';

  @override
  String get settingsErrorTitle => 'Kunne ikke lagre innstillingen';

  @override
  String get settingsErrorMessage => 'Endringen ble tilbakestilt. Prøv igjen.';

  @override
  String get undo => 'Angre';

  @override
  String get itemDeleted => 'Element slettet';

  @override
  String get completedItemsRemoved => 'Fullførte elementer fjernet';

  @override
  String get listDeleted => 'Liste slettet';

  @override
  String get storageErrorTitle => 'Kunne ikke lagre';

  @override
  String get storageErrorMessage => 'Endringen kunne ikke lagres. Prøv igjen.';

  @override
  String get startupErrorTitle => 'Kunne ikke åpne lokal lagring';

  @override
  String get startupErrorMessage =>
      'Dataene dine ligger fortsatt på denne enheten. Prøv igjen først. Hvis det fortsetter å mislykkes, kan du kopiere diagnostikken eller tilbakestille lokale data som en siste utvei.';

  @override
  String get retry => 'Prøv igjen';

  @override
  String get copyDiagnostics => 'Kopier diagnostikk';

  @override
  String get diagnosticsCopied => 'Diagnostikk kopiert';

  @override
  String get resetLocalData => 'Tilbakestill lokale data';

  @override
  String get resetConfirmTitle => 'Tilbakestille lokale data?';

  @override
  String get resetConfirmMessage =>
      'Dette sletter hver liste og innstilling på denne enheten og kan ikke angres. Kopier diagnostikken først hvis du vil ha hjelp til å gjenopprette dataene.';

  @override
  String get nameTooLong => 'Navnet kan ha maksimalt 80 tegn';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer kunne ikke leses',
      one: '1 element kunne ikke leses',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Hele datafilen kunne ikke leses';

  @override
  String get exportRawData => 'Eksporter rådata';

  @override
  String rawDataSaved(String path) {
    return 'Rådata lagret i $path';
  }

  @override
  String get rawDataExportFailed => 'Rådataene kunne ikke lagres. Prøv igjen.';

  @override
  String get deepLinkNotFoundTitle => 'Kunne ikke åpne lenke';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Ingen liste med navnet \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Dette elementet finnes ikke lenger i \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Det er ikke en Pandoo-lenke';

  @override
  String get backup => 'Sikkerhetskopi';

  @override
  String get storageUsed => 'Brukt lagring';

  @override
  String get exportBackup => 'Eksporter sikkerhetskopi';

  @override
  String get backupSavedTitle => 'Sikkerhetskopi lagret';

  @override
  String backupSavedMessage(Object path) {
    return 'Lagret i $path';
  }

  @override
  String get backupFailedMessage =>
      'Sikkerhetskopien kunne ikke skrives. Prøv igjen.';

  @override
  String get importBackup => 'Importer sikkerhetskopi';

  @override
  String get importPreviewTitle => 'Importer sikkerhetskopi';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Denne sikkerhetskopien har $lists lister og $items elementer.\n$newLists lister er nye, og $replacedLists finnes allerede.\n$newItems elementer er nye, og $replacedItems finnes allerede.';
  }

  @override
  String get importReplaceHint =>
      'Erstatning sletter alle gjeldende lister. En sikkerhetskopi lagres først.';

  @override
  String get importMerge => 'Slå sammen';

  @override
  String get importReplace => 'Erstatt alle';

  @override
  String get importCompleteTitle => 'Import fullført';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importerte $lists lister og $items elementer.';
  }

  @override
  String get importFailedTitle => 'Importen mislyktes';

  @override
  String get importFailedMessage =>
      'Sikkerhetskopien kunne ikke importeres. Listene dine er ikke endret. Prøv igjen.';

  @override
  String get importRestoreFailedMessage =>
      'Importen mislyktes, og de tidligere listene kunne ikke gjenopprettes. Importer sikkerhetskopien Pandoo lagret før denne importen.';

  @override
  String get exportCalendar => 'Eksporter kalender';

  @override
  String get exportCsv => 'Eksporter CSV';

  @override
  String get csvFailedMessage => 'Filen kunne ikke skrives. Prøv igjen.';

  @override
  String get csvShareFailedMessage => 'Filen kunne ikke deles. Prøv igjen.';

  @override
  String get encryptExport => 'Krypter sikkerhetskopi';

  @override
  String get encryptExportWarning =>
      'Det er ingen måte å gjenopprette en tapt passfrase. Hvis du glemmer den, kan ikke sikkerhetskopien åpnes.';

  @override
  String get passphrase => 'Passfrase';

  @override
  String get confirmPassphrase => 'Bekreft passfrase';

  @override
  String get passphraseMismatch => 'Passfrasene er ikke like.';

  @override
  String get archive => 'Arkiv';

  @override
  String get archiveEmpty => 'Ingen arkiverte elementer';

  @override
  String get allArchivedTitle => 'Alle elementer er arkiverte';

  @override
  String get restore => 'Gjenopprett';

  @override
  String get permanentDelete => 'Slett permanent';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Vil du slette \"$listTitle\" permanent? Dette kan ikke angres.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed av $total fullført';
  }

  @override
  String get onboardingTitle1 => 'Velkommen til Pandoo';

  @override
  String get onboardingBody1 =>
      'En gratis og privat app for oppgavelister. Ingen konto og ingen sky.';

  @override
  String get onboardingTitle2 => 'Listene dine blir på denne enheten';

  @override
  String get onboardingBody2 =>
      'Alt lagres lokalt. Eksporter en sikkerhetskopi når du vil.';

  @override
  String get onboardingTitle3 => 'Finn ting raskt';

  @override
  String get onboardingBody3 =>
      'Organiser med lister og etiketter. Fest en liste slik at den blir øverst.';

  @override
  String get onboardingNext => 'Neste';

  @override
  String get onboardingStart => 'Kom i gang';

  @override
  String get onboardingSample => 'Start med en eksempelliste';

  @override
  String get onboardingSkip => 'Hopp over';

  @override
  String get onboardingSwipeHint => 'Sveip for å se mer';

  @override
  String get sampleListName => 'Dagligvarer';

  @override
  String get sampleItemMilk => 'Melk';

  @override
  String get sampleItemEggs => 'Egg';

  @override
  String get sampleItemBread => 'Brød';

  @override
  String get sampleListAdded => 'Eksempelliste lagt til';

  @override
  String get emptyHomeTitle => 'Ingen lister ennå';

  @override
  String get emptyHomeBody => 'Opprett en liste for å komme i gang.';

  @override
  String get emptyHomeCta => 'Opprett en liste';

  @override
  String get emptyListTitle => 'Ingenting her ennå';

  @override
  String get emptyListCta => 'Legg til et element';

  @override
  String get noResultsTitle => 'Ingen resultater';

  @override
  String noResultsMessage(Object query) {
    return 'Ingen elementer samsvarer med \"$query\"';
  }

  @override
  String get clearSearch => 'Tøm søket';

  @override
  String get dueDate => 'Forfallsdato';

  @override
  String get dueTime => 'Forfallstid';

  @override
  String get clearDueDate => 'Fjern forfallsdato';

  @override
  String get sortByDueDate => 'Sorter etter forfallsdato';

  @override
  String get showArchived => 'Vis arkiverte';

  @override
  String get accentGreen => 'Grønn';

  @override
  String get accentBlue => 'Blå';

  @override
  String get accentPurple => 'Lilla';

  @override
  String get accentOrange => 'Oransje';

  @override
  String get priority => 'Prioritet';

  @override
  String get priorityNone => 'Ingen';

  @override
  String get priorityLow => 'Lav';

  @override
  String get priorityMedium => 'Middels';

  @override
  String get priorityHigh => 'Høy';

  @override
  String get sortByPriority => 'Sorter etter prioritet';

  @override
  String get note => 'Notat';

  @override
  String get searchIncludeNotes => 'Søk i notater';

  @override
  String get dragToReorder => 'Dra for å endre rekkefølge';

  @override
  String get tags => 'Etiketter';

  @override
  String get addTagsHint => 'Legg til etiketter atskilt med komma';

  @override
  String get noTagsYet => 'Ingen etiketter ennå';

  @override
  String get notificationPermissionTitle =>
      'Slå på påminnelser for forfallsdato';

  @override
  String get notificationPermissionMessage =>
      'Pandoo kan minne deg på når tiden for et element med klokkeslett kommer. Påminnelser blir på denne enheten.';

  @override
  String get notificationPermissionAction => 'Slå på varsler';

  @override
  String get agendaTitle => 'I dag og kommende';

  @override
  String get todayTab => 'I dag';

  @override
  String get upcomingTab => 'Kommende';

  @override
  String get nothingDueToday => 'Ingenting forfaller i dag';

  @override
  String get noUpcomingItems => 'Ingen kommende elementer';

  @override
  String get quickAddTitle => 'Hurtigtillegg';

  @override
  String get quickAddHint => 'Oppgave, f.eks. i morgen 17:00';

  @override
  String get quickAddList => 'Liste';

  @override
  String get quickAddNoDate => 'Ingen dato';

  @override
  String get quickAddSave => 'Legg til';

  @override
  String get customizeList => 'Tilpass liste';

  @override
  String get listIcon => 'Ikon';

  @override
  String get listColor => 'Farge';

  @override
  String get listDefault => 'Standard';

  @override
  String get save => 'Lagre';

  @override
  String get addSubtask => 'Legg til deloppgave';

  @override
  String get completeSubtasksTitle => 'Fullfør deloppgaver?';

  @override
  String get completeSubtasksAll => 'Fullfør deloppgaver';

  @override
  String get completeOnlyItem => 'Bare dette elementet';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deloppgaver slettes også.',
      one: '1 deloppgave slettes også.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Startskjerm-widget';

  @override
  String get widgetSourceLabel => 'Widgeten viser';

  @override
  String get widgetSourceHint =>
      'Widgeten oppdateres når Pandoo åpnes eller listene dine endres.';

  @override
  String get repeat => 'Gjenta';

  @override
  String get repeatEvery => 'Hver';

  @override
  String get repeatDaily => 'Daglig';

  @override
  String get repeatWeekly => 'Ukentlig';

  @override
  String get repeatMonthly => 'Månedlig';

  @override
  String get repeatYearly => 'Årlig';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hver $count. dag',
      one: 'Hver dag',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hver $count. uke',
      one: 'Hver uke',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hver $count. måned',
      one: 'Hver måned',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hvert $count. år',
      one: 'Hvert år',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Hva er nytt';

  @override
  String get copyLink => 'Kopier lenke';

  @override
  String get linkCopied => 'Lenke kopiert';

  @override
  String get linkCopyFailed => 'Kunne ikke kopiere lenken';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
