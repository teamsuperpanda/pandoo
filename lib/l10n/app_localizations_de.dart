// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Liste Umbenennen';

  @override
  String get listName => 'Listenname';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get rename => 'Umbenennen';

  @override
  String get delete => 'Löschen';

  @override
  String get deleteList => 'Liste Löschen';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Sind Sie sicher, dass Sie \"$listTitle\" löschen möchten?';
  }

  @override
  String get cleanCompleted => 'Erledigte Einträge Entfernen';

  @override
  String get cleanConfirmation =>
      'Alle erledigten Einträge aus dieser Liste entfernen?';

  @override
  String get clean => 'Entfernen';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
      zero: 'Keine Einträge',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Einstellungen';

  @override
  String get theme => 'Design';

  @override
  String get toggleTheme => 'Design wechseln';

  @override
  String get system => 'System';

  @override
  String get light => 'Hell';

  @override
  String get dark => 'Dunkel';

  @override
  String get close => 'Schließen';

  @override
  String get listExists => 'Liste Existiert Bereits';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' existiert bereits';
  }

  @override
  String get addNewList => 'Neue Liste hinzufügen...';

  @override
  String get addNewItem => 'Neuen Eintrag hinzufügen...';

  @override
  String get language => 'Sprache';

  @override
  String get nameCannotBeEmpty => 'Der Name darf nicht leer sein';

  @override
  String get pin => 'Anheften';

  @override
  String get unpin => 'Anheftung aufheben';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get hapticFeedback => 'Haptisches Feedback';

  @override
  String get searchItems => 'Einträge suchen...';

  @override
  String completedItemLabel(Object title) {
    return 'Erledigt: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Nicht erledigt: $title';
  }

  @override
  String get reorderList => 'Liste neu anordnen';

  @override
  String get pinnedList => 'Angeheftete Liste';

  @override
  String get moreOptions => 'Weitere Optionen';

  @override
  String get pinnedBoundaryMessage =>
      'Angeheftete Listen bleiben oben. Verwende das Menü, um anzuheften oder die Anheftung aufzuheben.';

  @override
  String get about => 'Über';

  @override
  String versionLabel(Object version) {
    return 'Version $version';
  }

  @override
  String get builtBy => 'Erstellt von Team Super Panda';

  @override
  String get privacy => 'Datenschutz';

  @override
  String get privacyStatement =>
      'Pandoo speichert alles auf deinem Gerät. Es gibt keine Konten, keine Netzwerkanfragen und keine Telemetrie. Deine Daten verlassen das Gerät nie.';

  @override
  String get thirdPartyLicenses => 'Drittanbieter-Lizenzen';

  @override
  String get sourceCode => 'Quellcode';

  @override
  String get license => 'Lizenz';

  @override
  String get mitLicense => 'MIT-Lizenz';

  @override
  String get settingsErrorTitle =>
      'Einstellung konnte nicht gespeichert werden';

  @override
  String get settingsErrorMessage =>
      'Die Änderung wurde zurückgesetzt. Versuche es erneut.';

  @override
  String get undo => 'Rückgängig';

  @override
  String get itemDeleted => 'Eintrag gelöscht';

  @override
  String get completedItemsRemoved => 'Erledigte Einträge entfernt';

  @override
  String get listDeleted => 'Liste gelöscht';

  @override
  String get storageErrorTitle => 'Konnte nicht gespeichert werden';

  @override
  String get storageErrorMessage =>
      'Die Änderung konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get startupErrorTitle =>
      'Lokaler Speicher konnte nicht geöffnet werden';

  @override
  String get startupErrorMessage =>
      'Deine Daten sind noch auf diesem Gerät. Versuche es zuerst erneut. Wenn es weiterhin fehlschlägt, kopiere die Diagnose oder setze die lokalen Daten als letzten Ausweg zurück.';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get copyDiagnostics => 'Diagnose kopieren';

  @override
  String get diagnosticsCopied => 'Diagnose kopiert';

  @override
  String get resetLocalData => 'Lokale Daten zurücksetzen';

  @override
  String get resetConfirmTitle => 'Lokale Daten zurücksetzen?';

  @override
  String get resetConfirmMessage =>
      'Dies löscht jede Liste und jede Einstellung auf diesem Gerät und kann nicht rückgängig gemacht werden. Kopiere zuerst die Diagnose, wenn du Hilfe bei der Wiederherstellung der Daten möchtest.';

  @override
  String get nameTooLong => 'Der Name darf höchstens 80 Zeichen lang sein';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge konnten nicht gelesen werden',
      one: '1 Eintrag konnte nicht gelesen werden',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox =>
      'Die gesamte Datendatei konnte nicht gelesen werden';

  @override
  String get exportRawData => 'Rohdaten exportieren';

  @override
  String rawDataSaved(String path) {
    return 'Rohdaten gespeichert in $path';
  }

  @override
  String get rawDataExportFailed =>
      'Die Rohdaten konnten nicht gespeichert werden. Versuche es erneut.';

  @override
  String get deepLinkNotFoundTitle => 'Link konnte nicht geöffnet werden';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Keine Liste namens \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Dieser Eintrag ist nicht mehr in \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Das ist kein Pandoo-Link';

  @override
  String get backup => 'Sicherung';

  @override
  String get storageUsed => 'Belegter Speicher';

  @override
  String get exportBackup => 'Sicherung exportieren';

  @override
  String get backupSavedTitle => 'Sicherung gespeichert';

  @override
  String backupSavedMessage(Object path) {
    return 'Gespeichert in $path';
  }

  @override
  String get backupFailedMessage =>
      'Die Sicherung konnte nicht geschrieben werden. Versuche es erneut.';

  @override
  String get importBackup => 'Sicherung importieren';

  @override
  String get importPreviewTitle => 'Sicherung importieren';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Diese Sicherung enthält $lists Listen und $items Einträge.\n$newLists Listen sind neu und $replacedLists existieren bereits.\n$newItems Einträge sind neu und $replacedItems existieren bereits.';
  }

  @override
  String get importReplaceHint =>
      'Ersetzen löscht alle aktuellen Listen. Zuerst wird eine Sicherung gespeichert.';

  @override
  String get importMerge => 'Zusammenführen';

  @override
  String get importReplace => 'Alle ersetzen';

  @override
  String get importCompleteTitle => 'Import abgeschlossen';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists Listen und $items Einträge importiert.';
  }

  @override
  String get importFailedTitle => 'Import fehlgeschlagen';

  @override
  String get importFailedMessage =>
      'Das Backup konnte nicht importiert werden. Deine Listen wurden nicht geändert. Versuche es erneut.';

  @override
  String get importRestoreFailedMessage =>
      'Der Import ist fehlgeschlagen und deine bisherigen Listen konnten nicht wiederhergestellt werden. Importiere das Backup, das Pandoo vor diesem Import gespeichert hat.';

  @override
  String get exportCalendar => 'Kalender exportieren';

  @override
  String get exportCsv => 'CSV exportieren';

  @override
  String get csvFailedMessage =>
      'Die Datei konnte nicht geschrieben werden. Versuche es erneut.';

  @override
  String get csvShareFailedMessage =>
      'Die Datei konnte nicht geteilt werden. Versuche es erneut.';

  @override
  String get encryptExport => 'Backup verschlüsseln';

  @override
  String get encryptExportWarning =>
      'Eine verlorene Passphrase kann nicht wiederhergestellt werden. Wenn Sie sie vergessen, lässt sich das Backup nicht öffnen.';

  @override
  String get passphrase => 'Passphrase';

  @override
  String get confirmPassphrase => 'Passphrase bestätigen';

  @override
  String get passphraseMismatch => 'Die Passphrasen stimmen nicht überein.';

  @override
  String get archive => 'Archiv';

  @override
  String get archiveEmpty => 'Keine archivierten Einträge';

  @override
  String get allArchivedTitle => 'Alle Einträge sind archiviert';

  @override
  String get restore => 'Wiederherstellen';

  @override
  String get permanentDelete => 'Endgültig löschen';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" endgültig löschen? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed von $total erledigt';
  }

  @override
  String get onboardingTitle1 => 'Willkommen bei Pandoo';

  @override
  String get onboardingBody1 =>
      'Eine kostenlose, private Aufgabenlisten-App. Kein Konto und keine Cloud.';

  @override
  String get onboardingTitle2 => 'Deine Listen bleiben auf diesem Gerät';

  @override
  String get onboardingBody2 =>
      'Alles wird lokal gespeichert. Exportiere jederzeit eine Sicherung.';

  @override
  String get onboardingTitle3 => 'Dinge schnell finden';

  @override
  String get onboardingBody3 =>
      'Organisiere mit Listen und Tags. Hefte eine Liste an, damit sie oben bleibt.';

  @override
  String get onboardingNext => 'Weiter';

  @override
  String get onboardingStart => 'Loslegen';

  @override
  String get onboardingSample => 'Mit einer Beispielliste beginnen';

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String get onboardingSwipeHint => 'Wischen für mehr';

  @override
  String get sampleListName => 'Lebensmittel';

  @override
  String get sampleItemMilk => 'Milch';

  @override
  String get sampleItemEggs => 'Eier';

  @override
  String get sampleItemBread => 'Brot';

  @override
  String get sampleListAdded => 'Beispielliste hinzugefügt';

  @override
  String get emptyHomeTitle => 'Noch keine Listen';

  @override
  String get emptyHomeBody => 'Erstelle eine Liste, um loszulegen.';

  @override
  String get emptyHomeCta => 'Liste erstellen';

  @override
  String get emptyListTitle => 'Hier ist noch nichts';

  @override
  String get emptyListCta => 'Eintrag hinzufügen';

  @override
  String get noResultsTitle => 'Keine Ergebnisse';

  @override
  String noResultsMessage(Object query) {
    return 'Keine Einträge passen zu \"$query\"';
  }

  @override
  String get clearSearch => 'Suche löschen';

  @override
  String get dueDate => 'Fälligkeitsdatum';

  @override
  String get dueTime => 'Fälligkeitszeit';

  @override
  String get clearDueDate => 'Fälligkeitsdatum entfernen';

  @override
  String get sortByDueDate => 'Nach Fälligkeitsdatum sortieren';

  @override
  String get showArchived => 'Archivierte anzeigen';

  @override
  String get accentGreen => 'Grün';

  @override
  String get accentBlue => 'Blau';

  @override
  String get accentPurple => 'Lila';

  @override
  String get accentOrange => 'Orange';

  @override
  String get priority => 'Priorität';

  @override
  String get priorityNone => 'Keine';

  @override
  String get priorityLow => 'Niedrig';

  @override
  String get priorityMedium => 'Mittel';

  @override
  String get priorityHigh => 'Hoch';

  @override
  String get sortByPriority => 'Nach Priorität sortieren';

  @override
  String get note => 'Notiz';

  @override
  String get searchIncludeNotes => 'In Notizen suchen';

  @override
  String get dragToReorder => 'Zum Neuanordnen ziehen';

  @override
  String get tags => 'Tags';

  @override
  String get addTagsHint => 'Tags durch Kommas getrennt hinzufügen';

  @override
  String get noTagsYet => 'Noch keine Tags';

  @override
  String get notificationPermissionTitle =>
      'Erinnerungen für Fälligkeitstermine einschalten';

  @override
  String get notificationPermissionMessage =>
      'Pandoo kann dich erinnern, wenn ein Element mit Uhrzeit fällig wird. Erinnerungen bleiben auf diesem Gerät.';

  @override
  String get notificationPermissionAction => 'Benachrichtigungen einschalten';

  @override
  String get agendaTitle => 'Heute und demnächst';

  @override
  String get todayTab => 'Heute';

  @override
  String get upcomingTab => 'Demnächst';

  @override
  String get nothingDueToday => 'Heute nichts fällig';

  @override
  String get noUpcomingItems => 'Keine anstehenden Einträge';

  @override
  String get quickAddTitle => 'Schnell hinzufügen';

  @override
  String get quickAddHint => 'Aufgabe, z. B. morgen 17:00';

  @override
  String get quickAddList => 'Liste';

  @override
  String get quickAddNoDate => 'Kein Datum';

  @override
  String get quickAddSave => 'Hinzufügen';

  @override
  String get customizeList => 'Liste anpassen';

  @override
  String get listIcon => 'Symbol';

  @override
  String get listColor => 'Farbe';

  @override
  String get listDefault => 'Standard';

  @override
  String get save => 'Speichern';

  @override
  String get addSubtask => 'Unteraufgabe hinzufügen';

  @override
  String get completeSubtasksTitle => 'Unteraufgaben abschließen?';

  @override
  String get completeSubtasksAll => 'Unteraufgaben abschließen';

  @override
  String get completeOnlyItem => 'Nur dieses Element';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Unteraufgaben werden ebenfalls gelöscht.',
      one: '1 Unteraufgabe wird ebenfalls gelöscht.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Homescreen-Widget';

  @override
  String get widgetSourceLabel => 'Widget zeigt';

  @override
  String get widgetSourceHint =>
      'Das Widget wird aktualisiert, wenn Pandoo geöffnet wird oder sich deine Listen ändern.';

  @override
  String get repeat => 'Wiederholen';

  @override
  String get repeatEvery => 'Alle';

  @override
  String get repeatDaily => 'Täglich';

  @override
  String get repeatWeekly => 'Wöchentlich';

  @override
  String get repeatMonthly => 'Monatlich';

  @override
  String get repeatYearly => 'Jährlich';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Tage',
      one: 'Jeden Tag',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Wochen',
      one: 'Jede Woche',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Monate',
      one: 'Jeden Monat',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Jahre',
      one: 'Jedes Jahr',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Neuigkeiten';

  @override
  String get copyLink => 'Link kopieren';

  @override
  String get linkCopied => 'Link kopiert';

  @override
  String get linkCopyFailed => 'Link konnte nicht kopiert werden';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
