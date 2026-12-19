// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Renombrar lista';

  @override
  String get listName => 'Nombre de la lista';

  @override
  String get cancel => 'Cancelar';

  @override
  String get rename => 'Renombrar';

  @override
  String get delete => 'Eliminar';

  @override
  String get deleteList => 'Eliminar lista';

  @override
  String deleteConfirmation(Object listTitle) {
    return '¿Estás seguro de que quieres eliminar \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Limpiar elementos completados';

  @override
  String get cleanConfirmation =>
      '¿Eliminar todos los elementos completados de esta lista?';

  @override
  String get clean => 'Limpiar';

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
  String get settings => 'Ajustes';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get close => 'Cerrar';

  @override
  String get listExists => 'La lista ya existe';

  @override
  String listExistsMessage(Object name) {
    return '\"$name\" ya existe';
  }

  @override
  String get addNewList => 'Agregar nueva lista...';

  @override
  String get addNewItem => 'Agregar nuevo elemento...';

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
  String get importBackup => 'Importar copia de seguridad';

  @override
  String get importPreviewTitle => 'Importar copia de seguridad';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Esta copia de seguridad tiene $lists listas y $items elementos.\n$newLists listas son nuevas y $replacedLists ya existen.\n$newItems elementos son nuevos y $replacedItems ya existen.';
  }

  @override
  String get importReplaceHint =>
      'Reemplazar elimina todas las listas actuales. Primero se guarda una copia de seguridad.';

  @override
  String get importMerge => 'Combinar';

  @override
  String get importReplace => 'Reemplazar todo';

  @override
  String get importCompleteTitle => 'Importación completada';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Se importaron $lists listas y $items elementos.';
  }

  @override
  String get importFailedTitle => 'Error al importar';

  @override
  String get importFailedMessage =>
      'No se pudo importar la copia de seguridad. Tus listas no se han modificado. Inténtalo de nuevo.';

  @override
  String get importRestoreFailedMessage =>
      'La importación falló y no se pudieron restaurar tus listas anteriores. Importa la copia de seguridad que Pandoo guardó antes de esta importación.';

  @override
  String get exportCalendar => 'Exportar calendario';

  @override
  String get exportCsv => 'Exportar CSV';

  @override
  String get csvFailedMessage =>
      'No se pudo escribir el archivo. Inténtalo de nuevo.';

  @override
  String get csvShareFailedMessage =>
      'No se pudo compartir el archivo. Inténtalo de nuevo.';

  @override
  String get encryptExport => 'Cifrar copia de seguridad';

  @override
  String get encryptExportWarning =>
      'No hay forma de recuperar una contraseña perdida. Si la olvidas, no se podrá abrir la copia de seguridad.';

  @override
  String get passphrase => 'Contraseña';

  @override
  String get confirmPassphrase => 'Confirmar contraseña';

  @override
  String get passphraseMismatch => 'Las contraseñas no coinciden.';

  @override
  String get archive => 'Archivo';

  @override
  String get archiveEmpty => 'No hay elementos archivados';

  @override
  String get restore => 'Restaurar';

  @override
  String get permanentDelete => 'Eliminar permanentemente';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '¿Eliminar \"$listTitle\" permanentemente? Esto no se puede deshacer.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed de $total completados';
  }

  @override
  String get firstRunHeadline => 'Te damos la bienvenida a Pandoo';

  @override
  String get firstRunBody =>
      'Tus listas se quedan en este dispositivo. Crea una abajo y luego fíjala, cámbiale el nombre o bórrala desde su menú.';

  @override
  String get firstRunCreateList => 'Crear tu primera lista';

  @override
  String get firstRunSample => 'Empezar con una lista de ejemplo';

  @override
  String get sampleListName => 'Compras';

  @override
  String get sampleItemMilk => 'Leche';

  @override
  String get sampleItemEggs => 'Huevos';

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
  String get noResultsTitle => 'Sin resultados';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Fecha de vencimiento';

  @override
  String get dueTime => 'Hora de vencimiento';

  @override
  String get clearDueDate => 'Borrar fecha de vencimiento';

  @override
  String get sortByDueDate => 'Ordenar por fecha de vencimiento';

  @override
  String get showArchived => 'Mostrar archivados';

  @override
  String get accentGreen => 'Verde';

  @override
  String get accentBlue => 'Azul';

  @override
  String get accentPurple => 'Morado';

  @override
  String get accentOrange => 'Naranja';

  @override
  String get priority => 'Prioridad';

  @override
  String get priorityNone => 'Ninguna';

  @override
  String get priorityLow => 'Baja';

  @override
  String get priorityMedium => 'Media';

  @override
  String get priorityHigh => 'Alta';

  @override
  String get sortByPriority => 'Ordenar por prioridad';

  @override
  String get note => 'Nota';

  @override
  String get searchIncludeNotes => 'Buscar en las notas';

  @override
  String get dragToReorder => 'Arrastra para reordenar';

  @override
  String get tags => 'Etiquetas';

  @override
  String get addTagsHint => 'Añade etiquetas separadas por comas';

  @override
  String get noTagsYet => 'Aún no hay etiquetas';

  @override
  String get notificationPermissionTitle =>
      'Activar recordatorios de vencimiento';

  @override
  String get notificationPermissionMessage =>
      'Pandoo puede recordarte cuándo vence un elemento con hora. Los recordatorios permanecen en este dispositivo.';

  @override
  String get notificationPermissionAction => 'Activar notificaciones';

  @override
  String get agendaTitle => 'Hoy y próximos';

  @override
  String get todayTab => 'Hoy';

  @override
  String get upcomingTab => 'Próximos';

  @override
  String get nothingDueToday => 'Nada para hoy';

  @override
  String get noUpcomingItems => 'No hay elementos próximos';

  @override
  String get quickAddTitle => 'Añadir rápido';

  @override
  String get quickAddHint => 'Tarea, p. ej. mañana 17:00';

  @override
  String get quickAddList => 'Lista';

  @override
  String get quickAddNoDate => 'Sin fecha';

  @override
  String get quickAddSave => 'Añadir';

  @override
  String get customizeList => 'Personalizar lista';

  @override
  String get listIcon => 'Icono';

  @override
  String get listColor => 'Color';

  @override
  String get listDefault => 'Predeterminado';

  @override
  String get save => 'Guardar';

  @override
  String get addSubtask => 'Añadir subtarea';

  @override
  String get completeSubtasksTitle => '¿Completar las subtareas?';

  @override
  String get completeSubtasksAll => 'Completar las subtareas';

  @override
  String get completeOnlyItem => 'Solo este elemento';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtareas también se eliminarán.',
      one: '1 subtarea también se eliminará.',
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
      other: 'Cada $count años',
      one: 'Cada año',
    );
    return '$_temp0';
  }
}

/// The translations for Spanish Castilian, as used in Latin America and the Caribbean (`es_419`).
class AppLocalizationsEs419 extends AppLocalizationsEs {
  AppLocalizationsEs419() : super('es_419');

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Renombrar Lista';

  @override
  String get listName => 'Nombre de la Lista';

  @override
  String get cancel => 'Cancelar';

  @override
  String get rename => 'Renombrar';

  @override
  String get delete => 'Eliminar';

  @override
  String get deleteList => 'Eliminar Lista';

  @override
  String deleteConfirmation(Object listTitle) {
    return '¿Estás seguro de que deseas eliminar \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Limpiar Elementos Completados';

  @override
  String get cleanConfirmation =>
      '¿Eliminar todos los elementos completados de esta lista?';

  @override
  String get clean => 'Limpiar';

  @override
  String get settings => 'Configuración';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get close => 'Cerrar';

  @override
  String get listExists => 'La Lista Ya Existe';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' ya existe';
  }

  @override
  String get addNewList => 'Agregar nueva lista...';

  @override
  String get addNewItem => 'Agregar nuevo elemento...';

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
  String get importBackup => 'Importar copia de seguridad';

  @override
  String get importPreviewTitle => 'Importar copia de seguridad';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Esta copia de seguridad tiene $lists listas y $items elementos.\n$newLists listas son nuevas y $replacedLists ya existen.\n$newItems elementos son nuevos y $replacedItems ya existen.';
  }

  @override
  String get importReplaceHint =>
      'Reemplazar elimina todas las listas actuales. Primero se guarda una copia de seguridad.';

  @override
  String get importMerge => 'Combinar';

  @override
  String get importReplace => 'Reemplazar todo';

  @override
  String get importCompleteTitle => 'Importación completada';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Se importaron $lists listas y $items elementos.';
  }

  @override
  String get importFailedTitle => 'Error al importar';

  @override
  String get importFailedMessage =>
      'No se pudo importar la copia de seguridad. Tus listas no se han modificado. Inténtalo de nuevo.';

  @override
  String get importRestoreFailedMessage =>
      'La importación falló y no se pudieron restaurar tus listas anteriores. Importa la copia de seguridad que Pandoo guardó antes de esta importación.';

  @override
  String get exportCalendar => 'Exportar calendario';

  @override
  String get exportCsv => 'Exportar CSV';

  @override
  String get csvFailedMessage =>
      'No se pudo escribir el archivo. Inténtalo de nuevo.';

  @override
  String get csvShareFailedMessage =>
      'No se pudo compartir el archivo. Inténtalo de nuevo.';

  @override
  String get encryptExport => 'Cifrar respaldo';

  @override
  String get encryptExportWarning =>
      'No hay forma de recuperar una contraseña perdida. Si la olvidas, no se podrá abrir el respaldo.';

  @override
  String get passphrase => 'Contraseña';

  @override
  String get confirmPassphrase => 'Confirmar contraseña';

  @override
  String get passphraseMismatch => 'Las contraseñas no coinciden.';

  @override
  String get archive => 'Archivo';

  @override
  String get archiveEmpty => 'No hay elementos archivados';

  @override
  String get restore => 'Restaurar';

  @override
  String get permanentDelete => 'Eliminar permanentemente';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '¿Eliminar \"$listTitle\" permanentemente? Esto no se puede deshacer.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed de $total completados';
  }

  @override
  String get firstRunHeadline => 'Te damos la bienvenida a Pandoo';

  @override
  String get firstRunBody =>
      'Tus listas se quedan en este dispositivo. Crea una abajo y luego fíjala, cámbiale el nombre o bórrala desde su menú.';

  @override
  String get firstRunCreateList => 'Crear tu primera lista';

  @override
  String get firstRunSample => 'Empezar con una lista de ejemplo';

  @override
  String get sampleListName => 'Compras';

  @override
  String get sampleItemMilk => 'Leche';

  @override
  String get sampleItemEggs => 'Huevos';

  @override
  String get sampleItemBread => 'Pan';

  @override
  String get firstRunSkip => 'Omitir';

  @override
  String get noResultsTitle => 'Sin resultados';

  @override
  String get dueDate => 'Fecha de vencimiento';

  @override
  String get dueTime => 'Hora de vencimiento';

  @override
  String get clearDueDate => 'Borrar fecha de vencimiento';

  @override
  String get sortByDueDate => 'Ordenar por fecha de vencimiento';

  @override
  String get showArchived => 'Mostrar archivados';

  @override
  String get accentGreen => 'Verde';

  @override
  String get accentBlue => 'Azul';

  @override
  String get accentPurple => 'Morado';

  @override
  String get accentOrange => 'Naranja';

  @override
  String get priority => 'Prioridad';

  @override
  String get priorityNone => 'Ninguna';

  @override
  String get priorityLow => 'Baja';

  @override
  String get priorityMedium => 'Media';

  @override
  String get priorityHigh => 'Alta';

  @override
  String get sortByPriority => 'Ordenar por prioridad';

  @override
  String get note => 'Nota';

  @override
  String get searchIncludeNotes => 'Buscar en las notas';

  @override
  String get dragToReorder => 'Arrastra para reordenar';

  @override
  String get tags => 'Etiquetas';

  @override
  String get addTagsHint => 'Agrega etiquetas separadas por comas';

  @override
  String get noTagsYet => 'Todavía no hay etiquetas';

  @override
  String get notificationPermissionTitle =>
      'Activar recordatorios de vencimiento';

  @override
  String get notificationPermissionMessage =>
      'Pandoo puede recordarte cuándo vence un elemento con hora. Los recordatorios se quedan en este dispositivo.';

  @override
  String get notificationPermissionAction => 'Activar notificaciones';

  @override
  String get agendaTitle => 'Hoy y próximos';

  @override
  String get todayTab => 'Hoy';

  @override
  String get upcomingTab => 'Próximos';

  @override
  String get nothingDueToday => 'Nada para hoy';

  @override
  String get noUpcomingItems => 'No hay elementos próximos';

  @override
  String get quickAddTitle => 'Agregar rápido';

  @override
  String get quickAddHint => 'Tarea, p. ej. mañana 17:00';

  @override
  String get quickAddList => 'Lista';

  @override
  String get quickAddNoDate => 'Sin fecha';

  @override
  String get quickAddSave => 'Agregar';

  @override
  String get customizeList => 'Personalizar lista';

  @override
  String get listIcon => 'Icono';

  @override
  String get listColor => 'Color';

  @override
  String get listDefault => 'Predeterminado';

  @override
  String get save => 'Guardar';

  @override
  String get addSubtask => 'Agregar subtarea';

  @override
  String get completeSubtasksTitle => '¿Completar las subtareas?';

  @override
  String get completeSubtasksAll => 'Completar las subtareas';

  @override
  String get completeOnlyItem => 'Solo este elemento';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtareas también se eliminarán.',
      one: '1 subtarea también se eliminará.',
    );
    return '$_temp0';
  }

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
      other: 'Cada $count años',
      one: 'Cada año',
    );
    return '$_temp0';
  }
}
