// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Canviar Nom de la Llista';

  @override
  String get listName => 'Nom de la Llista';

  @override
  String get cancel => 'Cancel·lar';

  @override
  String get rename => 'Canviar Nom';

  @override
  String get delete => 'Eliminar';

  @override
  String get deleteList => 'Eliminar Llista';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Estàs segur que vols eliminar \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Netejar Elements Completats';

  @override
  String get cleanConfirmation =>
      'Eliminar tots els elements completats d\'aquesta llista?';

  @override
  String get clean => 'Netejar';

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
  String get settings => 'Configuració';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Clar';

  @override
  String get dark => 'Fosc';

  @override
  String get close => 'Tancar';

  @override
  String get listExists => 'La Llista Ja Existeix';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' ja existeix';
  }

  @override
  String get addNewList => 'Afegir nova llista...';

  @override
  String get addNewItem => 'Afegir nou element...';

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
  String get importBackup => 'Importa una còpia de seguretat';

  @override
  String get importPreviewTitle => 'Importa una còpia de seguretat';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Aquesta còpia de seguretat té $lists llistes i $items elements.\n$newLists llistes són noves i $replacedLists ja existeixen.\n$newItems elements són nous i $replacedItems ja existeixen.';
  }

  @override
  String get importReplaceHint =>
      'Substituir elimina totes les llistes actuals. Primer es desa una còpia de seguretat.';

  @override
  String get importMerge => 'Combina';

  @override
  String get importReplace => 'Substitueix-ho tot';

  @override
  String get importCompleteTitle => 'Importació completada';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'S\'han importat $lists llistes i $items elements.';
  }

  @override
  String get importFailedTitle => 'La importació ha fallat';

  @override
  String get importFailedMessage =>
      'No s\'ha pogut importar la còpia de seguretat. Les teves llistes no s\'han modificat. Torna-ho a provar.';

  @override
  String get importRestoreFailedMessage =>
      'La importació ha fallat i no s\'han pogut restaurar les llistes anteriors. Importa la còpia de seguretat que Pandoo va desar abans d\'aquesta importació.';

  @override
  String get exportCalendar => 'Exporta el calendari';

  @override
  String get exportCsv => 'Exporta CSV';

  @override
  String get csvFailedMessage =>
      'No s\'ha pogut escriure el fitxer. Torna-ho a provar.';

  @override
  String get csvShareFailedMessage =>
      'No s\'ha pogut compartir el fitxer. Torna-ho a provar.';

  @override
  String get encryptExport => 'Xifra la còpia de seguretat';

  @override
  String get encryptExportWarning =>
      'No hi ha cap manera de recuperar una contrasenya perduda. Si l\'oblides, la còpia de seguretat no es podrà obrir.';

  @override
  String get passphrase => 'Contrasenya';

  @override
  String get confirmPassphrase => 'Confirma la contrasenya';

  @override
  String get passphraseMismatch => 'Les contrasenyes no coincideixen.';

  @override
  String get archive => 'Arxiu';

  @override
  String get archiveEmpty => 'No hi ha elements arxivats';

  @override
  String get restore => 'Restaura';

  @override
  String get permanentDelete => 'Suprimeix permanentment';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Vols suprimir \"$listTitle\" permanentment? Això no es pot desfer.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed de $total completats';
  }

  @override
  String get firstRunHeadline => 'Benvingut a Pandoo';

  @override
  String get firstRunBody =>
      'Les teves llistes es queden en aquest dispositiu. Crea\'n una a sota i després fixa-la, canvia\'n el nom o elimina-la des del seu menú.';

  @override
  String get firstRunCreateList => 'Crea la teva primera llista';

  @override
  String get firstRunSample => 'Comença amb una llista d\'exemple';

  @override
  String get sampleListName => 'Queviures';

  @override
  String get sampleItemMilk => 'Llet';

  @override
  String get sampleItemEggs => 'Ous';

  @override
  String get sampleItemBread => 'Pa';

  @override
  String get firstRunSkip => 'Omet';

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
  String get noResultsTitle => 'Sense resultats';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Data de venciment';

  @override
  String get dueTime => 'Hora de venciment';

  @override
  String get clearDueDate => 'Esborra la data de venciment';

  @override
  String get sortByDueDate => 'Ordena per data de venciment';

  @override
  String get showArchived => 'Mostra els arxivats';

  @override
  String get accentGreen => 'Verd';

  @override
  String get accentBlue => 'Blau';

  @override
  String get accentPurple => 'Lila';

  @override
  String get accentOrange => 'Taronja';

  @override
  String get priority => 'Prioritat';

  @override
  String get priorityNone => 'Cap';

  @override
  String get priorityLow => 'Baixa';

  @override
  String get priorityMedium => 'Mitjana';

  @override
  String get priorityHigh => 'Alta';

  @override
  String get sortByPriority => 'Ordena per prioritat';

  @override
  String get note => 'Nota';

  @override
  String get searchIncludeNotes => 'Cerca a les notes';

  @override
  String get dragToReorder => 'Arrossega per reordenar';

  @override
  String get tags => 'Etiquetes';

  @override
  String get addTagsHint => 'Afegeix etiquetes separades per comes';

  @override
  String get noTagsYet => 'Encara no hi ha etiquetes';

  @override
  String get notificationPermissionTitle =>
      'Activa els recordatoris de data límit';

  @override
  String get notificationPermissionMessage =>
      'Pandoo et pot recordar quan arriba l\'hora d\'un element amb hora de venciment. Els recordatoris es queden en aquest dispositiu.';

  @override
  String get notificationPermissionAction => 'Activa les notificacions';

  @override
  String get agendaTitle => 'Avui i properes';

  @override
  String get todayTab => 'Avui';

  @override
  String get upcomingTab => 'Properes';

  @override
  String get nothingDueToday => 'Res per avui';

  @override
  String get noUpcomingItems => 'Cap element proper';

  @override
  String get quickAddTitle => 'Afegeix ràpid';

  @override
  String get quickAddHint => 'Tasca, p. ex. demà a les 17:00';

  @override
  String get quickAddList => 'Llista';

  @override
  String get quickAddNoDate => 'Sense data';

  @override
  String get quickAddSave => 'Afegeix';

  @override
  String get customizeList => 'Personalitza la llista';

  @override
  String get listIcon => 'Icona';

  @override
  String get listColor => 'Color';

  @override
  String get listDefault => 'Predeterminat';

  @override
  String get save => 'Desa';

  @override
  String get addSubtask => 'Afegeix una subtasca';

  @override
  String get completeSubtasksTitle => 'Completar les subtasques?';

  @override
  String get completeSubtasksAll => 'Completa les subtasques';

  @override
  String get completeOnlyItem => 'Només aquest element';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtasques també se suprimiran.',
      one: '1 subtasca també se suprimirà.',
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
  String get repeat => 'Repetició';

  @override
  String get repeatEvery => 'Cada';

  @override
  String get repeatDaily => 'Diari';

  @override
  String get repeatWeekly => 'Setmanal';

  @override
  String get repeatMonthly => 'Mensual';

  @override
  String get repeatYearly => 'Anual';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count dies',
      one: 'Cada dia',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count setmanes',
      one: 'Cada setmana',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count mesos',
      one: 'Cada mes',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count anys',
      one: 'Cada any',
    );
    return '$_temp0';
  }
}
