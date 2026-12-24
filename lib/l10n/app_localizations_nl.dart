// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Lijst Hernoemen';

  @override
  String get listName => 'Lijstnaam';

  @override
  String get cancel => 'Annuleren';

  @override
  String get rename => 'Hernoemen';

  @override
  String get delete => 'Verwijderen';

  @override
  String get deleteList => 'Lijst Verwijderen';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Weet je zeker dat je \"$listTitle\" wilt verwijderen?';
  }

  @override
  String get cleanCompleted => 'Voltooide Items Opschonen';

  @override
  String get cleanConfirmation =>
      'Alle voltooide items uit deze lijst verwijderen?';

  @override
  String get clean => 'Opschonen';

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
  String get settings => 'Instellingen';

  @override
  String get theme => 'Thema';

  @override
  String get toggleTheme => 'Thema wisselen';

  @override
  String get system => 'Systeem';

  @override
  String get light => 'Licht';

  @override
  String get dark => 'Donker';

  @override
  String get close => 'Sluiten';

  @override
  String get listExists => 'Lijst Bestaat Al';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' bestaat al';
  }

  @override
  String get addNewList => 'Nieuwe lijst toevoegen...';

  @override
  String get addNewItem => 'Nieuw item toevoegen...';

  @override
  String get language => 'Taal';

  @override
  String get nameCannotBeEmpty => 'Naam mag niet leeg zijn';

  @override
  String get pin => 'Vastzetten';

  @override
  String get unpin => 'Losmaken';

  @override
  String get animateAddButton => 'Animatie';

  @override
  String get hapticFeedback => 'Haptische feedback';

  @override
  String get searchItems => 'Items zoeken...';

  @override
  String completedItemLabel(Object title) {
    return 'Voltooid: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Niet voltooid: $title';
  }

  @override
  String get reorderList => 'Lijst herordenen';

  @override
  String get pinnedList => 'Vastgezette lijst';

  @override
  String get moreOptions => 'Meer opties';

  @override
  String get pinnedBoundaryMessage =>
      'Vastgezette lijsten blijven bovenaan. Gebruik het menu om vast te zetten of los te maken.';

  @override
  String get about => 'Over';

  @override
  String versionLabel(Object version) {
    return 'Versie $version';
  }

  @override
  String get builtBy => 'Gemaakt door Team Super Panda';

  @override
  String get privacy => 'Privacy';

  @override
  String get privacyStatement =>
      'Pandoo slaat alles op je apparaat op. Er zijn geen accounts, geen netwerkverzoeken en geen telemetrie. Je gegevens verlaten het apparaat nooit.';

  @override
  String get thirdPartyLicenses => 'Licenties van derden';

  @override
  String get sourceCode => 'Broncode';

  @override
  String get license => 'Licentie';

  @override
  String get mitLicense => 'MIT-licentie';

  @override
  String get settingsErrorTitle => 'Instelling kon niet worden opgeslagen';

  @override
  String get settingsErrorMessage =>
      'De wijziging is teruggedraaid. Probeer het opnieuw.';

  @override
  String get undo => 'Ongedaan maken';

  @override
  String get itemDeleted => 'Item verwijderd';

  @override
  String get completedItemsRemoved => 'Voltooide items verwijderd';

  @override
  String get listDeleted => 'Lijst verwijderd';

  @override
  String get storageErrorTitle => 'Opslaan mislukt';

  @override
  String get storageErrorMessage =>
      'De wijziging kon niet worden opgeslagen. Probeer het opnieuw.';

  @override
  String get startupErrorTitle => 'Lokale opslag kon niet worden geopend';

  @override
  String get startupErrorMessage =>
      'Je gegevens staan nog op dit apparaat. Probeer het eerst opnieuw. Als het blijft mislukken, kopieer de diagnostiek of reset de lokale gegevens als laatste redmiddel.';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get copyDiagnostics => 'Diagnostiek kopiëren';

  @override
  String get diagnosticsCopied => 'Diagnostiek gekopieerd';

  @override
  String get resetLocalData => 'Lokale gegevens resetten';

  @override
  String get resetConfirmTitle => 'Lokale gegevens resetten?';

  @override
  String get resetConfirmMessage =>
      'Dit verwijdert elke lijst en instelling op dit apparaat en kan niet ongedaan worden gemaakt. Kopieer eerst de diagnostiek als je hulp wilt bij het herstellen van de gegevens.';

  @override
  String get nameTooLong => 'Naam mag maximaal 80 tekens bevatten';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items konden niet worden gelezen',
      one: '1 item kon niet worden gelezen',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox =>
      'Het hele gegevensbestand kon niet worden gelezen';

  @override
  String get exportRawData => 'Ruwe gegevens exporteren';

  @override
  String rawDataSaved(String path) {
    return 'Ruwe gegevens opgeslagen in $path';
  }

  @override
  String get rawDataExportFailed =>
      'De ruwe gegevens konden niet worden opgeslagen. Probeer het opnieuw.';

  @override
  String get deepLinkNotFoundTitle => 'Kon link niet openen';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Geen lijst met de naam \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Dat item staat niet meer in \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Dat is geen Pandoo-link';

  @override
  String get backup => 'Back-up';

  @override
  String get storageUsed => 'Gebruikte opslag';

  @override
  String get exportBackup => 'Back-up exporteren';

  @override
  String get backupSavedTitle => 'Back-up opgeslagen';

  @override
  String backupSavedMessage(Object path) {
    return 'Opgeslagen in $path';
  }

  @override
  String get backupFailedMessage =>
      'De back-up kon niet worden geschreven. Probeer het opnieuw.';

  @override
  String get importBackup => 'Back-up importeren';

  @override
  String get importPreviewTitle => 'Back-up importeren';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Deze back-up heeft $lists lijsten en $items items.\n$newLists lijsten zijn nieuw en $replacedLists bestaan al.\n$newItems items zijn nieuw en $replacedItems bestaan al.';
  }

  @override
  String get importReplaceHint =>
      'Vervangen verwijdert alle huidige lijsten. Eerst wordt een back-up opgeslagen.';

  @override
  String get importMerge => 'Samenvoegen';

  @override
  String get importReplace => 'Alles vervangen';

  @override
  String get importCompleteTitle => 'Import voltooid';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists lijsten en $items items geïmporteerd.';
  }

  @override
  String get importFailedTitle => 'Import mislukt';

  @override
  String get importFailedMessage =>
      'De back-up kon niet worden geïmporteerd. Je lijsten zijn niet gewijzigd. Probeer het opnieuw.';

  @override
  String get importRestoreFailedMessage =>
      'De import is mislukt en je eerdere lijsten konden niet worden hersteld. Importeer de back-up die Pandoo vóór deze import heeft opgeslagen.';

  @override
  String get exportCalendar => 'Agenda exporteren';

  @override
  String get exportCsv => 'CSV exporteren';

  @override
  String get csvFailedMessage =>
      'Het bestand kon niet worden geschreven. Probeer het opnieuw.';

  @override
  String get csvShareFailedMessage =>
      'Het bestand kon niet worden gedeeld. Probeer het opnieuw.';

  @override
  String get encryptExport => 'Back-up versleutelen';

  @override
  String get encryptExportWarning =>
      'Een verloren wachtwoordzin kan niet worden hersteld. Als je die vergeet, kan de back-up niet worden geopend.';

  @override
  String get passphrase => 'Wachtwoordzin';

  @override
  String get confirmPassphrase => 'Wachtwoordzin bevestigen';

  @override
  String get passphraseMismatch => 'De wachtwoordzinnen komen niet overeen.';

  @override
  String get archive => 'Archief';

  @override
  String get archiveEmpty => 'Geen gearchiveerde items';

  @override
  String get allArchivedTitle => 'Alle items zijn gearchiveerd';

  @override
  String get restore => 'Herstellen';

  @override
  String get permanentDelete => 'Permanent verwijderen';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" permanent verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed van $total voltooid';
  }

  @override
  String get onboardingTitle1 => 'Welkom bij Pandoo';

  @override
  String get onboardingBody1 =>
      'Een gratis en privé-app voor takenlijsten. Geen account en geen cloud.';

  @override
  String get onboardingTitle2 => 'Je lijsten blijven op dit apparaat';

  @override
  String get onboardingBody2 =>
      'Alles wordt lokaal opgeslagen. Exporteer een back-up wanneer je wilt.';

  @override
  String get onboardingTitle3 => 'Vind dingen snel';

  @override
  String get onboardingBody3 =>
      'Organiseer met lijsten en labels. Zet een lijst vast zodat hij bovenaan blijft.';

  @override
  String get onboardingNext => 'Volgende';

  @override
  String get onboardingStart => 'Aan de slag';

  @override
  String get onboardingSample => 'Begin met een voorbeeldlijst';

  @override
  String get onboardingSkip => 'Overslaan';

  @override
  String get onboardingSwipeHint => 'Veeg voor meer';

  @override
  String get sampleListName => 'Boodschappen';

  @override
  String get sampleItemMilk => 'Melk';

  @override
  String get sampleItemEggs => 'Eieren';

  @override
  String get sampleItemBread => 'Brood';

  @override
  String get sampleListAdded => 'Voorbeeldlijst toegevoegd';

  @override
  String get emptyHomeTitle => 'Nog geen lijsten';

  @override
  String get emptyHomeBody => 'Maak een lijst om te beginnen.';

  @override
  String get emptyHomeCta => 'Lijst maken';

  @override
  String get emptyListTitle => 'Nog niets hier';

  @override
  String get emptyListCta => 'Item toevoegen';

  @override
  String get noResultsTitle => 'Geen resultaten';

  @override
  String noResultsMessage(Object query) {
    return 'Geen items komen overeen met \"$query\"';
  }

  @override
  String get clearSearch => 'Zoekopdracht wissen';

  @override
  String get dueDate => 'Vervaldatum';

  @override
  String get dueTime => 'Vervaltijd';

  @override
  String get clearDueDate => 'Vervaldatum wissen';

  @override
  String get sortByDueDate => 'Sorteren op vervaldatum';

  @override
  String get showArchived => 'Gearchiveerde tonen';

  @override
  String get accentGreen => 'Groen';

  @override
  String get accentBlue => 'Blauw';

  @override
  String get accentPurple => 'Paars';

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
  String get sortByPriority => 'Sorteren op prioriteit';

  @override
  String get note => 'Notitie';

  @override
  String get searchIncludeNotes => 'Zoeken in notities';

  @override
  String get dragToReorder => 'Sleep om te herordenen';

  @override
  String get tags => 'Labels';

  @override
  String get addTagsHint => 'Voeg labels toe, gescheiden door komma\'s';

  @override
  String get noTagsYet => 'Nog geen labels';

  @override
  String get notificationPermissionTitle =>
      'Herinneringen voor vervaldatums inschakelen';

  @override
  String get notificationPermissionMessage =>
      'Pandoo kan je eraan herinneren wanneer een item met een tijd aan de beurt is. Herinneringen blijven op dit apparaat.';

  @override
  String get notificationPermissionAction => 'Meldingen inschakelen';

  @override
  String get agendaTitle => 'Vandaag en binnenkort';

  @override
  String get todayTab => 'Vandaag';

  @override
  String get upcomingTab => 'Binnenkort';

  @override
  String get nothingDueToday => 'Niets voor vandaag';

  @override
  String get noUpcomingItems => 'Geen komende items';

  @override
  String get quickAddTitle => 'Snel toevoegen';

  @override
  String get quickAddHint => 'Taak, bijv. morgen 17:00';

  @override
  String get quickAddList => 'Lijst';

  @override
  String get quickAddNoDate => 'Geen datum';

  @override
  String get quickAddSave => 'Toevoegen';

  @override
  String get customizeList => 'Lijst aanpassen';

  @override
  String get listIcon => 'Pictogram';

  @override
  String get listColor => 'Kleur';

  @override
  String get listDefault => 'Standaard';

  @override
  String get save => 'Opslaan';

  @override
  String get addSubtask => 'Subtaak toevoegen';

  @override
  String get completeSubtasksTitle => 'Subtaken voltooien?';

  @override
  String get completeSubtasksAll => 'Subtaken voltooien';

  @override
  String get completeOnlyItem => 'Alleen dit item';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtaken worden ook verwijderd.',
      one: '1 subtaak wordt ook verwijderd.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Widget op het startscherm';

  @override
  String get widgetSourceLabel => 'Widget toont';

  @override
  String get widgetSourceHint =>
      'De widget wordt bijgewerkt wanneer Pandoo wordt geopend of je lijsten veranderen.';

  @override
  String get repeat => 'Herhalen';

  @override
  String get repeatEvery => 'Elke';

  @override
  String get repeatDaily => 'Dagelijks';

  @override
  String get repeatWeekly => 'Wekelijks';

  @override
  String get repeatMonthly => 'Maandelijks';

  @override
  String get repeatYearly => 'Jaarlijks';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elke $count dagen',
      one: 'Elke dag',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elke $count weken',
      one: 'Elke week',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elke $count maanden',
      one: 'Elke maand',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elke $count jaar',
      one: 'Elk jaar',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Wat is er nieuw';

  @override
  String get copyLink => 'Link kopiëren';

  @override
  String get linkCopied => 'Link gekopieerd';

  @override
  String get linkCopyFailed => 'Kon link niet kopiëren';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
