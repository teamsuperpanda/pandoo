// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Rinomina Lista';

  @override
  String get listName => 'Nome Lista';

  @override
  String get cancel => 'Annulla';

  @override
  String get rename => 'Rinomina';

  @override
  String get delete => 'Elimina';

  @override
  String get deleteList => 'Elimina Lista';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Sei sicuro di voler eliminare \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Pulisci Elementi Completati';

  @override
  String get cleanConfirmation =>
      'Rimuovere tutti gli elementi completati da questa lista?';

  @override
  String get clean => 'Pulisci';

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
  String get settings => 'Impostazioni';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Chiaro';

  @override
  String get dark => 'Scuro';

  @override
  String get close => 'Chiudi';

  @override
  String get listExists => 'La Lista Esiste Già';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' esiste già';
  }

  @override
  String get addNewList => 'Aggiungi nuova lista...';

  @override
  String get addNewItem => 'Aggiungi nuovo elemento...';

  @override
  String get language => 'Lingua';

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
  String get importBackup => 'Importa backup';

  @override
  String get importPreviewTitle => 'Importa backup';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Questo backup ha $lists liste e $items elementi.\n$newLists liste sono nuove e $replacedLists esistono già.\n$newItems elementi sono nuovi e $replacedItems esistono già.';
  }

  @override
  String get importReplaceHint =>
      'Sostituisci elimina tutte le liste attuali. Prima viene salvato un backup.';

  @override
  String get importMerge => 'Unisci';

  @override
  String get importReplace => 'Sostituisci tutto';

  @override
  String get importCompleteTitle => 'Importazione completata';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importate $lists liste e $items elementi.';
  }

  @override
  String get importFailedTitle => 'Importazione non riuscita';

  @override
  String get importFailedMessage =>
      'Impossibile importare il backup. Le tue liste non sono state modificate. Riprova.';

  @override
  String get importRestoreFailedMessage =>
      'L\'importazione non è riuscita e non è stato possibile ripristinare le liste precedenti. Importa il backup salvato da Pandoo prima di questa importazione.';

  @override
  String get exportCalendar => 'Esporta calendario';

  @override
  String get exportCsv => 'Esporta CSV';

  @override
  String get csvFailedMessage => 'Impossibile scrivere il file. Riprova.';

  @override
  String get csvShareFailedMessage =>
      'Impossibile condividere il file. Riprova.';

  @override
  String get encryptExport => 'Cifra backup';

  @override
  String get encryptExportWarning =>
      'Non è possibile recuperare una passphrase smarrita. Se la dimentichi, il backup non potrà essere aperto.';

  @override
  String get passphrase => 'Passphrase';

  @override
  String get confirmPassphrase => 'Conferma passphrase';

  @override
  String get passphraseMismatch => 'Le passphrase non corrispondono.';

  @override
  String get archive => 'Archivio';

  @override
  String get archiveEmpty => 'Nessun elemento archiviato';

  @override
  String get restore => 'Ripristina';

  @override
  String get permanentDelete => 'Elimina definitivamente';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Eliminare definitivamente \"$listTitle\"? L\'operazione non può essere annullata.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed di $total completati';
  }

  @override
  String get firstRunHeadline => 'Benvenuto in Pandoo';

  @override
  String get firstRunBody =>
      'Le tue liste restano su questo dispositivo. Creane una qui sotto, poi fissala, rinominala o eliminala dal suo menu.';

  @override
  String get firstRunCreateList => 'Crea la tua prima lista';

  @override
  String get firstRunSample => 'Inizia con una lista di esempio';

  @override
  String get sampleListName => 'Spesa';

  @override
  String get sampleItemMilk => 'Latte';

  @override
  String get sampleItemEggs => 'Uova';

  @override
  String get sampleItemBread => 'Pane';

  @override
  String get firstRunSkip => 'Salta';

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
  String get noResultsTitle => 'Nessun risultato';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Data di scadenza';

  @override
  String get dueTime => 'Ora di scadenza';

  @override
  String get clearDueDate => 'Cancella data di scadenza';

  @override
  String get sortByDueDate => 'Ordina per data di scadenza';

  @override
  String get showArchived => 'Mostra gli archiviati';

  @override
  String get accentGreen => 'Verde';

  @override
  String get accentBlue => 'Blu';

  @override
  String get accentPurple => 'Viola';

  @override
  String get accentOrange => 'Arancione';

  @override
  String get priority => 'Priorità';

  @override
  String get priorityNone => 'Nessuna';

  @override
  String get priorityLow => 'Bassa';

  @override
  String get priorityMedium => 'Media';

  @override
  String get priorityHigh => 'Alta';

  @override
  String get sortByPriority => 'Ordina per priorità';

  @override
  String get note => 'Nota';

  @override
  String get searchIncludeNotes => 'Cerca nelle note';

  @override
  String get dragToReorder => 'Trascina per riordinare';

  @override
  String get tags => 'Etichette';

  @override
  String get addTagsHint => 'Aggiungi etichette separate da virgole';

  @override
  String get noTagsYet => 'Ancora nessuna etichetta';

  @override
  String get notificationPermissionTitle =>
      'Attiva i promemoria per le scadenze';

  @override
  String get notificationPermissionMessage =>
      'Pandoo può ricordarti quando arriva l\'ora di un elemento con un orario. I promemoria restano su questo dispositivo.';

  @override
  String get notificationPermissionAction => 'Attiva le notifiche';

  @override
  String get agendaTitle => 'Oggi e prossimi';

  @override
  String get todayTab => 'Oggi';

  @override
  String get upcomingTab => 'Prossimi';

  @override
  String get nothingDueToday => 'Niente in scadenza oggi';

  @override
  String get noUpcomingItems => 'Nessun elemento prossimo';

  @override
  String get quickAddTitle => 'Aggiunta rapida';

  @override
  String get quickAddHint => 'Attività, ad es. domani 17:00';

  @override
  String get quickAddList => 'Lista';

  @override
  String get quickAddNoDate => 'Nessuna data';

  @override
  String get quickAddSave => 'Aggiungi';

  @override
  String get customizeList => 'Personalizza elenco';

  @override
  String get listIcon => 'Icona';

  @override
  String get listColor => 'Colore';

  @override
  String get listDefault => 'Predefinito';

  @override
  String get save => 'Salva';

  @override
  String get addSubtask => 'Aggiungi sottoattività';

  @override
  String get completeSubtasksTitle => 'Completare le sottoattività?';

  @override
  String get completeSubtasksAll => 'Completa le sottoattività';

  @override
  String get completeOnlyItem => 'Solo questo elemento';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sottoattività verranno eliminate anch\'esse.',
      one: '1 sottoattività verrà eliminata anch\'essa.',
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
  String get repeat => 'Ripeti';

  @override
  String get repeatEvery => 'Ogni';

  @override
  String get repeatDaily => 'Giornaliero';

  @override
  String get repeatWeekly => 'Settimanale';

  @override
  String get repeatMonthly => 'Mensile';

  @override
  String get repeatYearly => 'Annuale';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count giorni',
      one: 'Ogni giorno',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count settimane',
      one: 'Ogni settimana',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count mesi',
      one: 'Ogni mese',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count anni',
      one: 'Ogni anno',
    );
    return '$_temp0';
  }
}
