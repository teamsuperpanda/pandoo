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
      other: '$count elementi',
      one: '1 elemento',
      zero: 'Nessun elemento',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Impostazioni';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Cambia tema';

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
  String get nameCannotBeEmpty => 'Il nome non può essere vuoto';

  @override
  String get pin => 'Fissa';

  @override
  String get unpin => 'Rimuovi fissaggio';

  @override
  String get animateAddButton => 'Animazione';

  @override
  String get hapticFeedback => 'Riscontro aptico';

  @override
  String get searchItems => 'Cerca elementi...';

  @override
  String completedItemLabel(Object title) {
    return 'Completato: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Non completato: $title';
  }

  @override
  String get reorderList => 'Riordina lista';

  @override
  String get pinnedList => 'Lista fissata';

  @override
  String get moreOptions => 'Altre opzioni';

  @override
  String get pinnedBoundaryMessage =>
      'Le liste fissate restano in cima. Usa il menu per fissarle o rimuoverle.';

  @override
  String get about => 'Informazioni';

  @override
  String versionLabel(Object version) {
    return 'Versione $version';
  }

  @override
  String get builtBy => 'Realizzato da Team Super Panda';

  @override
  String get privacy => 'Privacy';

  @override
  String get privacyStatement =>
      'Pandoo archivia tutto sul tuo dispositivo. Non ci sono account, richieste di rete né telemetria. I tuoi dati non lasciano mai il dispositivo.';

  @override
  String get thirdPartyLicenses => 'Licenze di terze parti';

  @override
  String get sourceCode => 'Codice sorgente';

  @override
  String get license => 'Licenza';

  @override
  String get mitLicense => 'Licenza MIT';

  @override
  String get settingsErrorTitle => 'Impossibile salvare l\'impostazione';

  @override
  String get settingsErrorMessage => 'La modifica è stata annullata. Riprova.';

  @override
  String get undo => 'Annulla';

  @override
  String get itemDeleted => 'Elemento eliminato';

  @override
  String get completedItemsRemoved => 'Elementi completati rimossi';

  @override
  String get listDeleted => 'Lista eliminata';

  @override
  String get storageErrorTitle => 'Impossibile salvare';

  @override
  String get storageErrorMessage => 'Impossibile salvare la modifica. Riprova.';

  @override
  String get startupErrorTitle => 'Impossibile aprire l\'archivio locale';

  @override
  String get startupErrorMessage =>
      'I tuoi dati sono ancora su questo dispositivo. Riprova prima. Se continua a fallire, copia la diagnostica o ripristina i dati locali come ultima risorsa.';

  @override
  String get retry => 'Riprova';

  @override
  String get copyDiagnostics => 'Copia diagnostica';

  @override
  String get diagnosticsCopied => 'Diagnostica copiata';

  @override
  String get resetLocalData => 'Reimposta dati locali';

  @override
  String get resetConfirmTitle => 'Reimpostare i dati locali?';

  @override
  String get resetConfirmMessage =>
      'Questa operazione elimina tutte le liste e le impostazioni su questo dispositivo e non può essere annullata. Copia prima la diagnostica se vuoi assistenza per recuperare i dati.';

  @override
  String get nameTooLong => 'Il nome deve contenere al massimo 80 caratteri';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossibile leggere $count elementi',
      one: 'Impossibile leggere 1 elemento',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Impossibile leggere l\'intero file di dati';

  @override
  String get exportRawData => 'Esporta dati grezzi';

  @override
  String rawDataSaved(String path) {
    return 'Dati grezzi salvati in $path';
  }

  @override
  String get rawDataExportFailed =>
      'Impossibile salvare i dati grezzi. Riprova.';

  @override
  String get deepLinkNotFoundTitle => 'Impossibile aprire il link';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Nessuna lista chiamata \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Quell\'elemento non è più in \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Questo non è un link di Pandoo';

  @override
  String get backup => 'Copia di sicurezza';

  @override
  String get storageUsed => 'Spazio utilizzato';

  @override
  String get exportBackup => 'Esporta backup';

  @override
  String get backupSavedTitle => 'Backup salvato';

  @override
  String backupSavedMessage(Object path) {
    return 'Salvato in $path';
  }

  @override
  String get backupFailedMessage => 'Impossibile scrivere il backup. Riprova.';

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
  String get allArchivedTitle => 'Tutti gli elementi sono archiviati';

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
  String get onboardingTitle1 => 'Benvenuto in Pandoo';

  @override
  String get onboardingBody1 =>
      'Un\'app gratuita e privata per liste di attività. Nessun account e nessun cloud.';

  @override
  String get onboardingTitle2 => 'Le tue liste restano su questo dispositivo';

  @override
  String get onboardingBody2 =>
      'Tutto viene salvato localmente. Esporta un backup quando vuoi.';

  @override
  String get onboardingTitle3 => 'Trova le cose in fretta';

  @override
  String get onboardingBody3 =>
      'Organizza con liste ed etichette. Fissa una lista per tenerla in cima.';

  @override
  String get onboardingNext => 'Avanti';

  @override
  String get onboardingStart => 'Inizia';

  @override
  String get onboardingSample => 'Inizia con una lista di esempio';

  @override
  String get onboardingSkip => 'Salta';

  @override
  String get onboardingSwipeHint => 'Scorri per vedere di più';

  @override
  String get sampleListName => 'Spesa';

  @override
  String get sampleItemMilk => 'Latte';

  @override
  String get sampleItemEggs => 'Uova';

  @override
  String get sampleItemBread => 'Pane';

  @override
  String get sampleListAdded => 'Lista di esempio aggiunta';

  @override
  String get emptyHomeTitle => 'Ancora nessuna lista';

  @override
  String get emptyHomeBody => 'Crea una lista per iniziare.';

  @override
  String get emptyHomeCta => 'Crea una lista';

  @override
  String get emptyListTitle => 'Ancora niente qui';

  @override
  String get emptyListCta => 'Aggiungi un elemento';

  @override
  String get noResultsTitle => 'Nessun risultato';

  @override
  String noResultsMessage(Object query) {
    return 'Nessun elemento corrisponde a \"$query\"';
  }

  @override
  String get clearSearch => 'Cancella ricerca';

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
  String get widgetSectionTitle => 'Widget della schermata iniziale';

  @override
  String get widgetSourceLabel => 'Il widget mostra';

  @override
  String get widgetSourceHint =>
      'Il widget si aggiorna quando si apre Pandoo o cambiano le tue liste.';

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

  @override
  String get whatsNew => 'Novità';

  @override
  String get copyLink => 'Copia link';

  @override
  String get linkCopied => 'Link copiato';

  @override
  String get linkCopyFailed => 'Impossibile copiare il link';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
