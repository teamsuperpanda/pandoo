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
      other: '$count elementos',
      one: '1 elemento',
      zero: 'Sin elementos',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Ajustes';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Cambiar tema';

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
  String get nameCannotBeEmpty => 'El nombre no puede estar vacío';

  @override
  String get pin => 'Fijar';

  @override
  String get unpin => 'Desfijar';

  @override
  String get animateAddButton => 'Animación';

  @override
  String get hapticFeedback => 'Respuesta háptica';

  @override
  String get searchItems => 'Buscar elementos...';

  @override
  String completedItemLabel(Object title) {
    return 'Completado: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Incompleto: $title';
  }

  @override
  String get reorderList => 'Reordenar lista';

  @override
  String get pinnedList => 'Lista fijada';

  @override
  String get moreOptions => 'Más opciones';

  @override
  String get pinnedBoundaryMessage =>
      'Las listas fijadas permanecen arriba. Usa el menú para fijarlas o desfijarlas.';

  @override
  String get about => 'Acerca de';

  @override
  String versionLabel(Object version) {
    return 'Versión $version';
  }

  @override
  String get builtBy => 'Creado por Team Super Panda';

  @override
  String get privacy => 'Privacidad';

  @override
  String get privacyStatement =>
      'Pandoo guarda todo en tu dispositivo. No hay cuentas, ni solicitudes de red ni telemetría. Tus datos nunca salen del dispositivo.';

  @override
  String get thirdPartyLicenses => 'Licencias de terceros';

  @override
  String get sourceCode => 'Código fuente';

  @override
  String get license => 'Licencia';

  @override
  String get mitLicense => 'Licencia MIT';

  @override
  String get settingsErrorTitle => 'No se pudo guardar el ajuste';

  @override
  String get settingsErrorMessage =>
      'El cambio se revirtió. Inténtalo de nuevo.';

  @override
  String get undo => 'Deshacer';

  @override
  String get itemDeleted => 'Elemento eliminado';

  @override
  String get completedItemsRemoved => 'Elementos completados eliminados';

  @override
  String get listDeleted => 'Lista eliminada';

  @override
  String get storageErrorTitle => 'No se pudo guardar';

  @override
  String get storageErrorMessage =>
      'No se pudo guardar el cambio. Inténtalo de nuevo.';

  @override
  String get startupErrorTitle => 'No se pudo abrir el almacenamiento local';

  @override
  String get startupErrorMessage =>
      'Tus datos siguen en este dispositivo. Inténtalo primero. Si sigue fallando, copia los diagnósticos o restablece los datos locales como último recurso.';

  @override
  String get retry => 'Reintentar';

  @override
  String get copyDiagnostics => 'Copiar diagnósticos';

  @override
  String get diagnosticsCopied => 'Diagnósticos copiados';

  @override
  String get resetLocalData => 'Restablecer datos locales';

  @override
  String get resetConfirmTitle => '¿Restablecer los datos locales?';

  @override
  String get resetConfirmMessage =>
      'Esto elimina todas las listas y ajustes de este dispositivo y no se puede deshacer. Copia primero los diagnósticos si quieres ayuda para recuperar los datos.';

  @override
  String get nameTooLong => 'El nombre debe tener 80 caracteres o menos';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos no se pudieron leer',
      one: '1 elemento no se pudo leer',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'No se pudo leer todo el archivo de datos';

  @override
  String get exportRawData => 'Exportar datos sin procesar';

  @override
  String rawDataSaved(String path) {
    return 'Datos sin procesar guardados en $path';
  }

  @override
  String get rawDataExportFailed =>
      'No se pudieron guardar los datos sin procesar. Inténtalo de nuevo.';

  @override
  String get deepLinkNotFoundTitle => 'No se pudo abrir el enlace';

  @override
  String deepLinkListNotFound(Object name) {
    return 'No hay ninguna lista llamada \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Ese elemento ya no está en \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Ese no es un enlace de Pandoo';

  @override
  String get backup => 'Copia de seguridad';

  @override
  String get storageUsed => 'Almacenamiento usado';

  @override
  String get exportBackup => 'Exportar copia de seguridad';

  @override
  String get backupSavedTitle => 'Copia de seguridad guardada';

  @override
  String backupSavedMessage(Object path) {
    return 'Guardado en $path';
  }

  @override
  String get backupFailedMessage =>
      'No se pudo escribir la copia de seguridad. Inténtalo de nuevo.';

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
  String get allArchivedTitle => 'Todos los elementos están archivados';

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
  String get onboardingTitle1 => 'Te damos la bienvenida a Pandoo';

  @override
  String get onboardingBody1 =>
      'Una aplicación gratuita y privada de listas de tareas. Sin cuenta y sin nube.';

  @override
  String get onboardingTitle2 => 'Tus listas se quedan en este dispositivo';

  @override
  String get onboardingBody2 =>
      'Todo se guarda localmente. Exporta una copia de seguridad cuando quieras.';

  @override
  String get onboardingTitle3 => 'Encuentra las cosas rápido';

  @override
  String get onboardingBody3 =>
      'Organiza con listas y etiquetas. Fija una lista para que quede arriba.';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingStart => 'Empezar';

  @override
  String get onboardingSample => 'Empezar con una lista de ejemplo';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get onboardingSwipeHint => 'Desliza para ver más';

  @override
  String get sampleListName => 'Compras';

  @override
  String get sampleItemMilk => 'Leche';

  @override
  String get sampleItemEggs => 'Huevos';

  @override
  String get sampleItemBread => 'Pan';

  @override
  String get sampleListAdded => 'Lista de ejemplo añadida';

  @override
  String get emptyHomeTitle => 'Aún no hay listas';

  @override
  String get emptyHomeBody => 'Crea una lista para empezar.';

  @override
  String get emptyHomeCta => 'Crear una lista';

  @override
  String get emptyListTitle => 'Aún no hay nada aquí';

  @override
  String get emptyListCta => 'Añadir un elemento';

  @override
  String get noResultsTitle => 'Sin resultados';

  @override
  String noResultsMessage(Object query) {
    return 'Ningún elemento coincide con \"$query\"';
  }

  @override
  String get clearSearch => 'Borrar búsqueda';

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
  String get widgetSectionTitle => 'Widget de pantalla de inicio';

  @override
  String get widgetSourceLabel => 'El widget muestra';

  @override
  String get widgetSourceHint =>
      'El widget se actualiza cuando se abre Pandoo o cambian tus listas.';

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

  @override
  String get whatsNew => 'Novedades';

  @override
  String get copyLink => 'Copiar enlace';

  @override
  String get linkCopied => 'Enlace copiado';

  @override
  String get linkCopyFailed => 'No se pudo copiar el enlace';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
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
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
      zero: 'Sin elementos',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Configuración';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Cambiar tema';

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
  String get nameCannotBeEmpty => 'El nombre no puede estar vacío';

  @override
  String get pin => 'Fijar';

  @override
  String get unpin => 'Desfijar';

  @override
  String get animateAddButton => 'Animación';

  @override
  String get hapticFeedback => 'Respuesta háptica';

  @override
  String get searchItems => 'Buscar elementos...';

  @override
  String completedItemLabel(Object title) {
    return 'Completado: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Incompleto: $title';
  }

  @override
  String get reorderList => 'Reordenar lista';

  @override
  String get pinnedList => 'Lista fijada';

  @override
  String get moreOptions => 'Más opciones';

  @override
  String get pinnedBoundaryMessage =>
      'Las listas fijadas permanecen arriba. Usa el menú para fijarlas o desfijarlas.';

  @override
  String get about => 'Acerca de';

  @override
  String versionLabel(Object version) {
    return 'Versión $version';
  }

  @override
  String get builtBy => 'Creado por Team Super Panda';

  @override
  String get privacy => 'Privacidad';

  @override
  String get privacyStatement =>
      'Pandoo guarda todo en tu dispositivo. No hay cuentas, ni solicitudes de red ni telemetría. Tus datos nunca salen del dispositivo.';

  @override
  String get thirdPartyLicenses => 'Licencias de terceros';

  @override
  String get sourceCode => 'Código fuente';

  @override
  String get license => 'Licencia';

  @override
  String get mitLicense => 'Licencia MIT';

  @override
  String get settingsErrorTitle => 'No se pudo guardar el ajuste';

  @override
  String get settingsErrorMessage =>
      'El cambio se revirtió. Inténtalo de nuevo.';

  @override
  String get undo => 'Deshacer';

  @override
  String get itemDeleted => 'Elemento eliminado';

  @override
  String get completedItemsRemoved => 'Elementos completados eliminados';

  @override
  String get listDeleted => 'Lista eliminada';

  @override
  String get storageErrorTitle => 'No se pudo guardar';

  @override
  String get storageErrorMessage =>
      'No se pudo guardar el cambio. Inténtalo de nuevo.';

  @override
  String get startupErrorTitle => 'No se pudo abrir el almacenamiento local';

  @override
  String get startupErrorMessage =>
      'Tus datos siguen en este dispositivo. Reintenta primero. Si sigue fallando, copia los diagnósticos o restablece los datos locales como último recurso.';

  @override
  String get retry => 'Reintentar';

  @override
  String get copyDiagnostics => 'Copiar diagnósticos';

  @override
  String get diagnosticsCopied => 'Diagnósticos copiados';

  @override
  String get resetLocalData => 'Restablecer datos locales';

  @override
  String get resetConfirmTitle => '¿Restablecer los datos locales?';

  @override
  String get resetConfirmMessage =>
      'Esto elimina todas las listas y ajustes de este dispositivo y no se puede deshacer. Copia primero los diagnósticos si quieres ayuda para recuperar los datos.';

  @override
  String get nameTooLong => 'El nombre debe tener 80 caracteres o menos';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos no se pudieron leer',
      one: '1 elemento no se pudo leer',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'No se pudo leer todo el archivo de datos';

  @override
  String get exportRawData => 'Exportar datos sin procesar';

  @override
  String rawDataSaved(String path) {
    return 'Datos sin procesar guardados en $path';
  }

  @override
  String get rawDataExportFailed =>
      'No se pudieron guardar los datos sin procesar. Inténtalo de nuevo.';

  @override
  String get deepLinkNotFoundTitle => 'No se pudo abrir el enlace';

  @override
  String deepLinkListNotFound(Object name) {
    return 'No hay ninguna lista llamada \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Ese elemento ya no está en \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Ese no es un enlace de Pandoo';

  @override
  String get backup => 'Copia de seguridad';

  @override
  String get storageUsed => 'Almacenamiento usado';

  @override
  String get exportBackup => 'Exportar copia de seguridad';

  @override
  String get backupSavedTitle => 'Copia de seguridad guardada';

  @override
  String backupSavedMessage(Object path) {
    return 'Guardado en $path';
  }

  @override
  String get backupFailedMessage =>
      'No se pudo escribir la copia de seguridad. Inténtalo de nuevo.';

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
  String get allArchivedTitle => 'Todos los elementos están archivados';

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
  String get onboardingTitle1 => 'Te damos la bienvenida a Pandoo';

  @override
  String get onboardingBody1 =>
      'Una aplicación gratuita y privada de listas de tareas. Sin cuenta y sin nube.';

  @override
  String get onboardingTitle2 => 'Tus listas se quedan en este dispositivo';

  @override
  String get onboardingBody2 =>
      'Todo se guarda localmente. Exporta una copia de seguridad cuando quieras.';

  @override
  String get onboardingTitle3 => 'Encuentra las cosas rápido';

  @override
  String get onboardingBody3 =>
      'Organiza con listas y etiquetas. Fija una lista para que quede arriba.';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingStart => 'Comenzar';

  @override
  String get onboardingSample => 'Empezar con una lista de ejemplo';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get onboardingSwipeHint => 'Desliza para ver más';

  @override
  String get sampleListName => 'Compras';

  @override
  String get sampleItemMilk => 'Leche';

  @override
  String get sampleItemEggs => 'Huevos';

  @override
  String get sampleItemBread => 'Pan';

  @override
  String get sampleListAdded => 'Se agregó la lista de ejemplo';

  @override
  String get emptyHomeTitle => 'Todavía no hay listas';

  @override
  String get emptyHomeBody => 'Agrega una lista para empezar.';

  @override
  String get emptyHomeCta => 'Agregar una lista';

  @override
  String get emptyListTitle => 'Todavía no hay nada aquí';

  @override
  String get emptyListCta => 'Agregar un elemento';

  @override
  String get noResultsTitle => 'Sin resultados';

  @override
  String noResultsMessage(Object query) {
    return 'Ningún elemento coincide con \"$query\"';
  }

  @override
  String get clearSearch => 'Borrar búsqueda';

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
  String get widgetSectionTitle => 'Widget de pantalla de inicio';

  @override
  String get widgetSourceLabel => 'El widget muestra';

  @override
  String get widgetSourceHint =>
      'El widget se actualiza cuando se abre Pandoo o cambian tus listas.';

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

  @override
  String get whatsNew => 'Novedades';

  @override
  String get copyLink => 'Copiar enlace';

  @override
  String get linkCopied => 'Enlace copiado';

  @override
  String get linkCopyFailed => 'No se pudo copiar el enlace';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
