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
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Einstellungen';

  @override
  String get theme => 'Design';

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
  String get firstRunHeadline => 'Willkommen bei Pandoo';

  @override
  String get firstRunBody =>
      'Deine Listen bleiben auf diesem Gerät. Erstelle unten eine Liste und hefte sie dann an, benenne sie um oder lösche sie über ihr Menü.';

  @override
  String get firstRunCreateList => 'Erste Liste erstellen';

  @override
  String get firstRunSample => 'Mit einer Beispielliste beginnen';

  @override
  String get sampleListName => 'Lebensmittel';

  @override
  String get sampleItemMilk => 'Milch';

  @override
  String get sampleItemEggs => 'Eier';

  @override
  String get sampleItemBread => 'Brot';

  @override
  String get firstRunSkip => 'Überspringen';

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
  String get noResultsTitle => 'Keine Ergebnisse';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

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
  String get widgetSectionTitle => 'Home-screen widget';

  @override
  String get widgetSourceLabel => 'Widget shows';

  @override
  String get widgetSourceHint =>
      'The widget updates when Pandoo opens or your lists change.';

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
}
