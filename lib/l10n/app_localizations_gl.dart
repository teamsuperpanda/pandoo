// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Galician (`gl`).
class AppLocalizationsGl extends AppLocalizations {
  AppLocalizationsGl([String locale = 'gl']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Renomear Lista';

  @override
  String get listName => 'Nome da Lista';

  @override
  String get cancel => 'Cancelar';

  @override
  String get rename => 'Renomear';

  @override
  String get delete => 'Eliminar';

  @override
  String get deleteList => 'Eliminar Lista';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Estás seguro de que queres eliminar \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Limpar Elementos Completados';

  @override
  String get cleanConfirmation =>
      'Eliminar todos os elementos completados desta lista?';

  @override
  String get clean => 'Limpar';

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
  String get settings => 'Configuración';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Escuro';

  @override
  String get close => 'Pechar';

  @override
  String get listExists => 'A Lista Xa Existe';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' xa existe';
  }

  @override
  String get addNewList => 'Engadir nova lista...';

  @override
  String get addNewItem => 'Engadir novo elemento...';

  @override
  String get language => 'Idioma';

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
  String get importBackup => 'Importar copia de seguridade';

  @override
  String get importPreviewTitle => 'Importar copia de seguridade';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Esta copia de seguridade ten $lists listas e $items elementos.\n$newLists listas son novas e $replacedLists xa existen.\n$newItems elementos son novos e $replacedItems xa existen.';
  }

  @override
  String get importReplaceHint =>
      'Substituír elimina todas as listas actuais. Primeiro gárdase unha copia de seguridade.';

  @override
  String get importMerge => 'Combinar';

  @override
  String get importReplace => 'Substituír todo';

  @override
  String get importCompleteTitle => 'Importación completada';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importáronse $lists listas e $items elementos.';
  }

  @override
  String get importFailedTitle => 'Produciuse un erro na importación';

  @override
  String get importFailedMessage =>
      'Non se puido importar a copia de seguridade. As túas listas non cambiaron. Téntao de novo.';

  @override
  String get importRestoreFailedMessage =>
      'A importación fallou e non se puideron restaurar as listas anteriores. Importa a copia de seguridade que Pandoo gardou antes desta importación.';

  @override
  String get exportCalendar => 'Exportar o calendario';

  @override
  String get exportCsv => 'Exportar CSV';

  @override
  String get csvFailedMessage =>
      'Non se puido escribir o ficheiro. Téntao de novo.';

  @override
  String get csvShareFailedMessage =>
      'Non se puido compartir o ficheiro. Téntao de novo.';

  @override
  String get encryptExport => 'Cifrar a copia de seguridade';

  @override
  String get encryptExportWarning =>
      'Non hai forma de recuperar un contrasinal perdido. Se o esqueceres, non se poderá abrir a copia de seguridade.';

  @override
  String get passphrase => 'Contrasinal';

  @override
  String get confirmPassphrase => 'Confirma o contrasinal';

  @override
  String get passphraseMismatch => 'Os contrasinais non coinciden.';

  @override
  String get archive => 'Arquivo';

  @override
  String get archiveEmpty => 'Non hai elementos arquivados';

  @override
  String get restore => 'Restaurar';

  @override
  String get permanentDelete => 'Eliminar permanentemente';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '¿Eliminar \"$listTitle\" permanentemente? Isto non se pode desfacer.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed de $total completados';
  }

  @override
  String get firstRunHeadline => 'Benvido a Pandoo';

  @override
  String get firstRunBody =>
      'As túas listas quedan neste dispositivo. Crea unha abaixo e despois fixa, renomea ou elimina desde o seu menú.';

  @override
  String get firstRunCreateList => 'Crear a túa primeira lista';

  @override
  String get firstRunSample => 'Comezar cunha lista de exemplo';

  @override
  String get sampleListName => 'Compra';

  @override
  String get sampleItemMilk => 'Leite';

  @override
  String get sampleItemEggs => 'Ovos';

  @override
  String get sampleItemBread => 'Pan';

  @override
  String get firstRunSkip => 'Omitir';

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
  String get noResultsTitle => 'Sen resultados';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Data de vencemento';

  @override
  String get dueTime => 'Hora de vencemento';

  @override
  String get clearDueDate => 'Borrar a data de vencemento';

  @override
  String get sortByDueDate => 'Ordenar por data de vencemento';

  @override
  String get showArchived => 'Amosar os arquivados';

  @override
  String get accentGreen => 'Verde';

  @override
  String get accentBlue => 'Azul';

  @override
  String get accentPurple => 'Morado';

  @override
  String get accentOrange => 'Laranxa';

  @override
  String get priority => 'Prioridade';

  @override
  String get priorityNone => 'Ningunha';

  @override
  String get priorityLow => 'Baixa';

  @override
  String get priorityMedium => 'Media';

  @override
  String get priorityHigh => 'Alta';

  @override
  String get sortByPriority => 'Ordenar por prioridade';

  @override
  String get note => 'Nota';

  @override
  String get searchIncludeNotes => 'Buscar nas notas';

  @override
  String get dragToReorder => 'Arrastra para reordenar';

  @override
  String get tags => 'Etiquetas';

  @override
  String get addTagsHint => 'Engade etiquetas separadas por comas';

  @override
  String get noTagsYet => 'Aínda non hai etiquetas';

  @override
  String get notificationPermissionTitle =>
      'Activar os recordatorios de vencemento';

  @override
  String get notificationPermissionMessage =>
      'Pandoo pode recordarche cando chega a hora dun elemento con hora de vencemento. Os recordatorios quedan neste dispositivo.';

  @override
  String get notificationPermissionAction => 'Activar as notificacións';

  @override
  String get agendaTitle => 'Hoxe e próximos';

  @override
  String get todayTab => 'Hoxe';

  @override
  String get upcomingTab => 'Próximos';

  @override
  String get nothingDueToday => 'Nada para hoxe';

  @override
  String get noUpcomingItems => 'Non hai elementos próximos';

  @override
  String get quickAddTitle => 'Engadir rápido';

  @override
  String get quickAddHint => 'Tarefa, p. ex. mañá ás 17:00';

  @override
  String get quickAddList => 'Lista';

  @override
  String get quickAddNoDate => 'Sen data';

  @override
  String get quickAddSave => 'Engadir';

  @override
  String get customizeList => 'Personalizar lista';

  @override
  String get listIcon => 'Icona';

  @override
  String get listColor => 'Cor';

  @override
  String get listDefault => 'Predeterminado';

  @override
  String get save => 'Gardar';

  @override
  String get addSubtask => 'Engadir subtarefa';

  @override
  String get completeSubtasksTitle => 'Completar as subtarefas?';

  @override
  String get completeSubtasksAll => 'Completar as subtarefas';

  @override
  String get completeOnlyItem => 'Só este elemento';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtarefas tamén se eliminarán.',
      one: '1 subtarefa tamén se eliminará.',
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
  String get repeat => 'Repetir';

  @override
  String get repeatEvery => 'Cada';

  @override
  String get repeatDaily => 'Diario';

  @override
  String get repeatWeekly => 'Semanal';

  @override
  String get repeatMonthly => 'Mensual';

  @override
  String get repeatYearly => 'Anual';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count días',
      one: 'Cada día',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count semanas',
      one: 'Cada semana',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count meses',
      one: 'Cada mes',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count anos',
      one: 'Cada ano',
    );
    return '$_temp0';
  }
}
