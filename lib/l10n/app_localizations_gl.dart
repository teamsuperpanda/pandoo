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
      other: '$count elementos',
      one: '1 elemento',
      zero: 'Sen elementos',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Configuración';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Cambiar o tema';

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
  String get nameCannotBeEmpty => 'O nome non pode estar baleiro';

  @override
  String get pin => 'Fixar';

  @override
  String get unpin => 'Desfixar';

  @override
  String get animateAddButton => 'Animación';

  @override
  String get hapticFeedback => 'Resposta háptica';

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
  String get pinnedList => 'Lista fixada';

  @override
  String get moreOptions => 'Máis opcións';

  @override
  String get pinnedBoundaryMessage =>
      'As listas fixadas quedan arriba. Usa o menú para fixalas ou desfixalas.';

  @override
  String get about => 'Acerca de';

  @override
  String versionLabel(Object version) {
    return 'Versión $version';
  }

  @override
  String get builtBy => 'Creado por Team Super Panda';

  @override
  String get privacy => 'Privacidade';

  @override
  String get privacyStatement =>
      'Pandoo garda todo no teu dispositivo. Non hai contas, nin solicitudes de rede nin telemetría. Os teus datos nunca saen do dispositivo.';

  @override
  String get thirdPartyLicenses => 'Licenzas de terceiros';

  @override
  String get sourceCode => 'Código fonte';

  @override
  String get license => 'Licenza';

  @override
  String get mitLicense => 'Licenza MIT';

  @override
  String get settingsErrorTitle => 'Non se puido gardar a configuración';

  @override
  String get settingsErrorMessage => 'O cambio reverteuse. Téntao de novo.';

  @override
  String get undo => 'Desfacer';

  @override
  String get itemDeleted => 'Elemento eliminado';

  @override
  String get completedItemsRemoved => 'Elementos completados eliminados';

  @override
  String get listDeleted => 'Lista eliminada';

  @override
  String get storageErrorTitle => 'Non se puido gardar';

  @override
  String get storageErrorMessage =>
      'Non se puido gardar o cambio. Téntao de novo.';

  @override
  String get startupErrorTitle => 'Non se puido abrir o almacenamento local';

  @override
  String get startupErrorMessage =>
      'Os teus datos aínda están neste dispositivo. Téntao primeiro. Se segue fallando, copia os diagnósticos ou restablece os datos locais como último recurso.';

  @override
  String get retry => 'Reintentar';

  @override
  String get copyDiagnostics => 'Copiar diagnósticos';

  @override
  String get diagnosticsCopied => 'Diagnósticos copiados';

  @override
  String get resetLocalData => 'Restablecer datos locais';

  @override
  String get resetConfirmTitle => 'Restablecer os datos locais?';

  @override
  String get resetConfirmMessage =>
      'Isto elimina todas as listas e a configuración deste dispositivo e non se pode desfacer. Copia primeiro os diagnósticos se queres axuda para recuperar os datos.';

  @override
  String get nameTooLong => 'O nome debe ter 80 caracteres ou menos';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos non se puideron ler',
      one: '1 elemento non se puido ler',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Non se puido ler todo o ficheiro de datos';

  @override
  String get exportRawData => 'Exportar datos en bruto';

  @override
  String rawDataSaved(String path) {
    return 'Datos en bruto gardados en $path';
  }

  @override
  String get rawDataExportFailed =>
      'Non se puideron gardar os datos en bruto. Téntao de novo.';

  @override
  String get deepLinkNotFoundTitle => 'Non se puido abrir a ligazón';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Non hai ningunha lista chamada \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Ese elemento xa non está en \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Esa non é unha ligazón de Pandoo';

  @override
  String get backup => 'Copia de seguridade';

  @override
  String get storageUsed => 'Almacenamento usado';

  @override
  String get exportBackup => 'Exportar a copia de seguridade';

  @override
  String get backupSavedTitle => 'Copia de seguridade gardada';

  @override
  String backupSavedMessage(Object path) {
    return 'Gardado en $path';
  }

  @override
  String get backupFailedMessage =>
      'Non se puido escribir a copia de seguridade. Téntao de novo.';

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
  String get allArchivedTitle => 'Todos os elementos están arquivados';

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
  String get onboardingTitle1 => 'Benvido a Pandoo';

  @override
  String get onboardingBody1 =>
      'Unha aplicación gratuíta e privada de listas de tarefas. Sen conta e sen nube.';

  @override
  String get onboardingTitle2 => 'As túas listas quedan neste dispositivo';

  @override
  String get onboardingBody2 =>
      'Todo se garda localmente. Exporta unha copia de seguridade cando queiras.';

  @override
  String get onboardingTitle3 => 'Atopa as cousas rápido';

  @override
  String get onboardingBody3 =>
      'Organiza con listas e etiquetas. Fixa unha lista para que quede arriba.';

  @override
  String get onboardingNext => 'Seguinte';

  @override
  String get onboardingStart => 'Comezar';

  @override
  String get onboardingSample => 'Comezar cunha lista de exemplo';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get onboardingSwipeHint => 'Desliza para ver máis';

  @override
  String get sampleListName => 'Compra';

  @override
  String get sampleItemMilk => 'Leite';

  @override
  String get sampleItemEggs => 'Ovos';

  @override
  String get sampleItemBread => 'Pan';

  @override
  String get sampleListAdded => 'Lista de exemplo engadida';

  @override
  String get emptyHomeTitle => 'Aínda non hai listas';

  @override
  String get emptyHomeBody => 'Crea unha lista para comezar.';

  @override
  String get emptyHomeCta => 'Crear unha lista';

  @override
  String get emptyListTitle => 'Aínda non hai nada aquí';

  @override
  String get emptyListCta => 'Engadir un elemento';

  @override
  String get noResultsTitle => 'Sen resultados';

  @override
  String noResultsMessage(Object query) {
    return 'Ningún elemento coincide con \"$query\"';
  }

  @override
  String get clearSearch => 'Borrar a busca';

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
  String get widgetSectionTitle => 'Widget da pantalla de inicio';

  @override
  String get widgetSourceLabel => 'O widget mostra';

  @override
  String get widgetSourceHint =>
      'O widget actualízase cando se abre Pandoo ou cambian as túas listas.';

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

  @override
  String get whatsNew => 'Novidades';

  @override
  String get copyLink => 'Copiar a ligazón';

  @override
  String get linkCopied => 'Ligazón copiada';

  @override
  String get linkCopyFailed => 'Non se puido copiar a ligazón';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
