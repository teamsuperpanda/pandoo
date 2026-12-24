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
      other: '$count elements',
      one: '1 element',
      zero: 'Cap element',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Configuració';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Canvia el tema';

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
  String get nameCannotBeEmpty => 'El nom no pot estar buit';

  @override
  String get pin => 'Fixa';

  @override
  String get unpin => 'Desfixa';

  @override
  String get animateAddButton => 'Animació';

  @override
  String get hapticFeedback => 'Resposta hàptica';

  @override
  String get searchItems => 'Cerca elements...';

  @override
  String completedItemLabel(Object title) {
    return 'Completat: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Incomplet: $title';
  }

  @override
  String get reorderList => 'Reordena la llista';

  @override
  String get pinnedList => 'Llista fixada';

  @override
  String get moreOptions => 'Més opcions';

  @override
  String get pinnedBoundaryMessage =>
      'Les llistes fixades es queden a dalt. Fes servir el menú per fixar-les o deixar de fixar-les.';

  @override
  String get about => 'Quant a';

  @override
  String versionLabel(Object version) {
    return 'Versió $version';
  }

  @override
  String get builtBy => 'Creat per Team Super Panda';

  @override
  String get privacy => 'Privadesa';

  @override
  String get privacyStatement =>
      'Pandoo ho desa tot al teu dispositiu. No hi ha comptes, ni sol·licituds de xarxa ni telemetria. Les teves dades no surten mai del dispositiu.';

  @override
  String get thirdPartyLicenses => 'Llicències de tercers';

  @override
  String get sourceCode => 'Codi font';

  @override
  String get license => 'Llicència';

  @override
  String get mitLicense => 'Llicència MIT';

  @override
  String get settingsErrorTitle => 'No s\'ha pogut desar la configuració';

  @override
  String get settingsErrorMessage =>
      'El canvi s\'ha revertit. Torna-ho a provar.';

  @override
  String get undo => 'Desfés';

  @override
  String get itemDeleted => 'Element eliminat';

  @override
  String get completedItemsRemoved => 'Elements completats eliminats';

  @override
  String get listDeleted => 'Llista eliminada';

  @override
  String get storageErrorTitle => 'No s\'ha pogut desar';

  @override
  String get storageErrorMessage =>
      'No s\'ha pogut desar el canvi. Torna-ho a provar.';

  @override
  String get startupErrorTitle =>
      'No s\'ha pogut obrir l\'emmagatzematge local';

  @override
  String get startupErrorMessage =>
      'Les teves dades encara són en aquest dispositiu. Primer torna-ho a provar. Si continua fallant, copia el diagnòstic o restableix les dades locals com a últim recurs.';

  @override
  String get retry => 'Torna-ho a provar';

  @override
  String get copyDiagnostics => 'Copia el diagnòstic';

  @override
  String get diagnosticsCopied => 'Diagnòstic copiat';

  @override
  String get resetLocalData => 'Restableix les dades locals';

  @override
  String get resetConfirmTitle => 'Restablir les dades locals?';

  @override
  String get resetConfirmMessage =>
      'Això elimina totes les llistes i la configuració d\'aquest dispositiu i no es pot desfer. Copia primer el diagnòstic si vols ajuda per recuperar les dades.';

  @override
  String get nameTooLong => 'El nom ha de tenir 80 caràcters o menys';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elements no s\'han pogut llegir',
      one: '1 element no s\'ha pogut llegir',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'No s\'ha pogut llegir tot el fitxer de dades';

  @override
  String get exportRawData => 'Exporta les dades en brut';

  @override
  String rawDataSaved(String path) {
    return 'Dades en brut desades a $path';
  }

  @override
  String get rawDataExportFailed =>
      'No s\'han pogut desar les dades en brut. Torna-ho a provar.';

  @override
  String get deepLinkNotFoundTitle => 'No s\'ha pogut obrir l\'enllaç';

  @override
  String deepLinkListNotFound(Object name) {
    return 'No hi ha cap llista anomenada \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Aquest element ja no és a \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Aquest no és un enllaç de Pandoo';

  @override
  String get backup => 'Còpia de seguretat';

  @override
  String get storageUsed => 'Emmagatzematge utilitzat';

  @override
  String get exportBackup => 'Exporta la còpia de seguretat';

  @override
  String get backupSavedTitle => 'Còpia de seguretat desada';

  @override
  String backupSavedMessage(Object path) {
    return 'Desat a $path';
  }

  @override
  String get backupFailedMessage =>
      'No s\'ha pogut escriure la còpia de seguretat. Torna-ho a provar.';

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
  String get allArchivedTitle => 'Tots els elements estan arxivats';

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
  String get onboardingTitle1 => 'Benvingut a Pandoo';

  @override
  String get onboardingBody1 =>
      'Una aplicació gratuïta i privada de llistes de tasques. Sense compte i sense núvol.';

  @override
  String get onboardingTitle2 =>
      'Les teves llistes es queden en aquest dispositiu';

  @override
  String get onboardingBody2 =>
      'Tot es desa localment. Exporta una còpia de seguretat quan vulguis.';

  @override
  String get onboardingTitle3 => 'Troba les coses de pressa';

  @override
  String get onboardingBody3 =>
      'Organitza amb llistes i etiquetes. Fixa una llista perquè quedi a dalt.';

  @override
  String get onboardingNext => 'Següent';

  @override
  String get onboardingStart => 'Comença';

  @override
  String get onboardingSample => 'Comença amb una llista d\'exemple';

  @override
  String get onboardingSkip => 'Omet';

  @override
  String get onboardingSwipeHint => 'Llisca per veure\'n més';

  @override
  String get sampleListName => 'Queviures';

  @override
  String get sampleItemMilk => 'Llet';

  @override
  String get sampleItemEggs => 'Ous';

  @override
  String get sampleItemBread => 'Pa';

  @override
  String get sampleListAdded => 'Llista d\'exemple afegida';

  @override
  String get emptyHomeTitle => 'Encara no hi ha llistes';

  @override
  String get emptyHomeBody => 'Crea una llista per començar.';

  @override
  String get emptyHomeCta => 'Crea una llista';

  @override
  String get emptyListTitle => 'Encara no hi ha res';

  @override
  String get emptyListCta => 'Afegeix un element';

  @override
  String get noResultsTitle => 'Sense resultats';

  @override
  String noResultsMessage(Object query) {
    return 'Cap element coincideix amb \"$query\"';
  }

  @override
  String get clearSearch => 'Esborra la cerca';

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
  String get widgetSectionTitle => 'Giny de la pantalla d\'inici';

  @override
  String get widgetSourceLabel => 'El giny mostra';

  @override
  String get widgetSourceHint =>
      'El giny s\'actualitza quan s\'obre Pandoo o canvien les teves llistes.';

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

  @override
  String get whatsNew => 'Novetats';

  @override
  String get copyLink => 'Copia l\'enllaç';

  @override
  String get linkCopied => 'Enllaç copiat';

  @override
  String get linkCopyFailed => 'No s\'ha pogut copiar l\'enllaç';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
