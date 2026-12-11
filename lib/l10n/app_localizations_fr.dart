// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Renommer la liste';

  @override
  String get listName => 'Nom de la liste';

  @override
  String get cancel => 'Annuler';

  @override
  String get rename => 'Renommer';

  @override
  String get delete => 'Supprimer';

  @override
  String get deleteList => 'Supprimer la liste';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Voulez-vous vraiment supprimer \"$listTitle\" ?';
  }

  @override
  String get cleanCompleted => 'Nettoyer les éléments terminés';

  @override
  String get cleanConfirmation =>
      'Supprimer tous les éléments terminés de cette liste ?';

  @override
  String get clean => 'Nettoyer';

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
  String get settings => 'Paramètres';

  @override
  String get theme => 'Thème';

  @override
  String get system => 'Système';

  @override
  String get light => 'Clair';

  @override
  String get dark => 'Sombre';

  @override
  String get close => 'Fermer';

  @override
  String get listExists => 'La liste existe déjà';

  @override
  String listExistsMessage(Object name) {
    return '\"$name\" existe déjà';
  }

  @override
  String get addNewList => 'Ajouter une nouvelle liste...';

  @override
  String get addNewItem => 'Ajouter un nouvel élément...';

  @override
  String get language => 'Langue';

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
  String get importBackup => 'Importer une sauvegarde';

  @override
  String get importPreviewTitle => 'Importer une sauvegarde';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Cette sauvegarde contient $lists listes et $items éléments.\n$newLists listes sont nouvelles et $replacedLists existent déjà.\n$newItems éléments sont nouveaux et $replacedItems existent déjà.';
  }

  @override
  String get importReplaceHint =>
      'Remplacer supprime toutes les listes actuelles. Une sauvegarde est d\'abord enregistrée.';

  @override
  String get importMerge => 'Fusionner';

  @override
  String get importReplace => 'Tout remplacer';

  @override
  String get importCompleteTitle => 'Importation terminée';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists listes et $items éléments importés.';
  }

  @override
  String get importFailedTitle => 'Échec de l\'importation';

  @override
  String get importFailedMessage =>
      'La sauvegarde n\'a pas pu être importée. Vos listes n\'ont pas été modifiées. Réessayez.';

  @override
  String get importRestoreFailedMessage =>
      'L\'importation a échoué et vos listes précédentes n\'ont pas pu être restaurées. Importez la sauvegarde que Pandoo a enregistrée avant cette importation.';

  @override
  String get exportCalendar => 'Exporter le calendrier';

  @override
  String get exportCsv => 'Exporter en CSV';

  @override
  String get csvFailedMessage =>
      'Le fichier n\'a pas pu être écrit. Réessayez.';

  @override
  String get csvShareFailedMessage =>
      'Le fichier n\'a pas pu être partagé. Réessayez.';

  @override
  String get encryptExport => 'Chiffrer la sauvegarde';

  @override
  String get encryptExportWarning =>
      'Il est impossible de récupérer une phrase secrète perdue. Si vous l\'oubliez, la sauvegarde ne pourra pas être ouverte.';

  @override
  String get passphrase => 'Phrase secrète';

  @override
  String get confirmPassphrase => 'Confirmer la phrase secrète';

  @override
  String get passphraseMismatch => 'Les phrases secrètes ne correspondent pas.';

  @override
  String get archive => 'Archives';

  @override
  String get archiveEmpty => 'Aucun élément archivé';

  @override
  String get restore => 'Restaurer';

  @override
  String get permanentDelete => 'Supprimer définitivement';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Supprimer définitivement « $listTitle » ? Cette action est irréversible.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed sur $total terminés';
  }

  @override
  String get firstRunHeadline => 'Bienvenue dans Pandoo';

  @override
  String get firstRunBody =>
      'Vos listes restent sur cet appareil. Créez-en une ci-dessous, puis épinglez-la, renommez-la ou supprimez-la depuis son menu.';

  @override
  String get firstRunCreateList => 'Créer votre première liste';

  @override
  String get firstRunSample => 'Commencer avec une liste d\'exemple';

  @override
  String get sampleListName => 'Courses';

  @override
  String get sampleItemMilk => 'Lait';

  @override
  String get sampleItemEggs => 'Œufs';

  @override
  String get sampleItemBread => 'Pain';

  @override
  String get firstRunSkip => 'Ignorer';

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
  String get noResultsTitle => 'Aucun résultat';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Date d\'échéance';

  @override
  String get dueTime => 'Heure d\'échéance';

  @override
  String get clearDueDate => 'Effacer la date d\'échéance';

  @override
  String get sortByDueDate => 'Trier par date d\'échéance';

  @override
  String get showArchived => 'Afficher les archivés';

  @override
  String get accentGreen => 'Vert';

  @override
  String get accentBlue => 'Bleu';

  @override
  String get accentPurple => 'Violet';

  @override
  String get accentOrange => 'Orange';

  @override
  String get priority => 'Priorité';

  @override
  String get priorityNone => 'Aucune';

  @override
  String get priorityLow => 'Faible';

  @override
  String get priorityMedium => 'Moyenne';

  @override
  String get priorityHigh => 'Élevée';

  @override
  String get sortByPriority => 'Trier par priorité';

  @override
  String get note => 'Note';

  @override
  String get searchIncludeNotes => 'Rechercher dans les notes';

  @override
  String get dragToReorder => 'Faire glisser pour réorganiser';

  @override
  String get tags => 'Étiquettes';

  @override
  String get addTagsHint => 'Ajoutez des étiquettes séparées par des virgules';

  @override
  String get noTagsYet => 'Aucune étiquette pour l\'instant';

  @override
  String get notificationPermissionTitle => 'Activer les rappels d\'échéance';

  @override
  String get notificationPermissionMessage =>
      'Pandoo peut vous rappeler l\'échéance d\'un élément avec une heure. Les rappels restent sur cet appareil.';

  @override
  String get notificationPermissionAction => 'Activer les notifications';

  @override
  String get agendaTitle => 'Aujourd\'hui et à venir';

  @override
  String get todayTab => 'Aujourd\'hui';

  @override
  String get upcomingTab => 'À venir';

  @override
  String get nothingDueToday => 'Rien de prévu aujourd\'hui';

  @override
  String get noUpcomingItems => 'Aucun élément à venir';

  @override
  String get quickAddTitle => 'Ajout rapide';

  @override
  String get quickAddHint => 'Tâche, ex. demain 17:00';

  @override
  String get quickAddList => 'Liste';

  @override
  String get quickAddNoDate => 'Sans date';

  @override
  String get quickAddSave => 'Ajouter';

  @override
  String get customizeList => 'Personnaliser la liste';

  @override
  String get listIcon => 'Icône';

  @override
  String get listColor => 'Couleur';

  @override
  String get listDefault => 'Par défaut';

  @override
  String get save => 'Enregistrer';

  @override
  String get addSubtask => 'Ajouter une sous-tâche';

  @override
  String get completeSubtasksTitle => 'Terminer les sous-tâches ?';

  @override
  String get completeSubtasksAll => 'Terminer les sous-tâches';

  @override
  String get completeOnlyItem => 'Cet élément uniquement';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sous-tâches seront aussi supprimées.',
      one: '1 sous-tâche sera aussi supprimée.',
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
  String get repeat => 'Répéter';

  @override
  String get repeatEvery => 'Chaque';

  @override
  String get repeatDaily => 'Quotidien';

  @override
  String get repeatWeekly => 'Hebdomadaire';

  @override
  String get repeatMonthly => 'Mensuel';

  @override
  String get repeatYearly => 'Annuel';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count jours',
      one: 'Chaque jour',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toutes les $count semaines',
      one: 'Chaque semaine',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count mois',
      one: 'Chaque mois',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count ans',
      one: 'Chaque année',
    );
    return '$_temp0';
  }
}

/// The translations for French, as used in Canada (`fr_CA`).
class AppLocalizationsFrCa extends AppLocalizationsFr {
  AppLocalizationsFrCa() : super('fr_CA');

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Renommer la Liste';

  @override
  String get listName => 'Nom de la Liste';

  @override
  String get cancel => 'Annuler';

  @override
  String get rename => 'Renommer';

  @override
  String get delete => 'Supprimer';

  @override
  String get deleteList => 'Supprimer la Liste';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Êtes-vous sûr de vouloir supprimer \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Nettoyer les Éléments Terminés';

  @override
  String get cleanConfirmation =>
      'Supprimer tous les éléments terminés de cette liste?';

  @override
  String get clean => 'Nettoyer';

  @override
  String get settings => 'Paramètres';

  @override
  String get theme => 'Thème';

  @override
  String get system => 'Système';

  @override
  String get light => 'Clair';

  @override
  String get dark => 'Sombre';

  @override
  String get close => 'Fermer';

  @override
  String get listExists => 'La Liste Existe Déjà';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' existe déjà';
  }

  @override
  String get addNewList => 'Ajouter une nouvelle liste...';

  @override
  String get addNewItem => 'Ajouter un nouvel élément...';

  @override
  String get language => 'Langue';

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
  String get importBackup => 'Importer une sauvegarde';

  @override
  String get importPreviewTitle => 'Importer une sauvegarde';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Cette sauvegarde contient $lists listes et $items éléments.\n$newLists listes sont nouvelles et $replacedLists existent déjà.\n$newItems éléments sont nouveaux et $replacedItems existent déjà.';
  }

  @override
  String get importReplaceHint =>
      'Remplacer supprime toutes les listes actuelles. Une sauvegarde est d\'abord enregistrée.';

  @override
  String get importMerge => 'Fusionner';

  @override
  String get importReplace => 'Tout remplacer';

  @override
  String get importCompleteTitle => 'Importation terminée';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists listes et $items éléments importés.';
  }

  @override
  String get importFailedTitle => 'Échec de l\'importation';

  @override
  String get importFailedMessage =>
      'La sauvegarde n\'a pas pu être importée. Vos listes n\'ont pas été modifiées. Réessayez.';

  @override
  String get importRestoreFailedMessage =>
      'L\'importation a échoué et vos listes précédentes n\'ont pas pu être restaurées. Importez la sauvegarde que Pandoo a enregistrée avant cette importation.';

  @override
  String get exportCalendar => 'Exporter le calendrier';

  @override
  String get exportCsv => 'Exporter en CSV';

  @override
  String get csvFailedMessage =>
      'Le fichier n\'a pas pu être écrit. Réessayez.';

  @override
  String get csvShareFailedMessage =>
      'Le fichier n\'a pas pu être partagé. Réessayez.';

  @override
  String get encryptExport => 'Chiffrer la sauvegarde';

  @override
  String get encryptExportWarning =>
      'Il est impossible de récupérer une phrase secrète perdue. Si vous l\'oubliez, la sauvegarde ne pourra pas être ouverte.';

  @override
  String get passphrase => 'Phrase secrète';

  @override
  String get confirmPassphrase => 'Confirmer la phrase secrète';

  @override
  String get passphraseMismatch => 'Les phrases secrètes ne correspondent pas.';

  @override
  String get archive => 'Archives';

  @override
  String get archiveEmpty => 'Aucun élément archivé';

  @override
  String get restore => 'Restaurer';

  @override
  String get permanentDelete => 'Supprimer définitivement';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Supprimer définitivement « $listTitle » ? Cette action est irréversible.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed sur $total terminés';
  }

  @override
  String get firstRunHeadline => 'Bienvenue dans Pandoo';

  @override
  String get firstRunBody =>
      'Vos listes restent sur cet appareil. Créez-en une ci-dessous, puis épinglez-la, renommez-la ou supprimez-la depuis son menu.';

  @override
  String get firstRunCreateList => 'Créer votre première liste';

  @override
  String get firstRunSample => 'Commencer avec une liste d\'exemple';

  @override
  String get sampleListName => 'Courses';

  @override
  String get sampleItemMilk => 'Lait';

  @override
  String get sampleItemEggs => 'Œufs';

  @override
  String get sampleItemBread => 'Pain';

  @override
  String get firstRunSkip => 'Ignorer';

  @override
  String get noResultsTitle => 'Aucun résultat';

  @override
  String get dueDate => 'Date d\'échéance';

  @override
  String get dueTime => 'Heure d\'échéance';

  @override
  String get clearDueDate => 'Effacer la date d\'échéance';

  @override
  String get sortByDueDate => 'Trier par date d\'échéance';

  @override
  String get showArchived => 'Afficher les archivés';

  @override
  String get accentGreen => 'Vert';

  @override
  String get accentBlue => 'Bleu';

  @override
  String get accentPurple => 'Violet';

  @override
  String get accentOrange => 'Orange';

  @override
  String get priority => 'Priorité';

  @override
  String get priorityNone => 'Aucune';

  @override
  String get priorityLow => 'Faible';

  @override
  String get priorityMedium => 'Moyenne';

  @override
  String get priorityHigh => 'Élevée';

  @override
  String get sortByPriority => 'Trier par priorité';

  @override
  String get note => 'Note';

  @override
  String get searchIncludeNotes => 'Rechercher dans les notes';

  @override
  String get dragToReorder => 'Faire glisser pour réorganiser';

  @override
  String get tags => 'Étiquettes';

  @override
  String get addTagsHint => 'Ajoutez des étiquettes séparées par des virgules';

  @override
  String get noTagsYet => 'Aucune étiquette pour l\'instant';

  @override
  String get notificationPermissionTitle => 'Activer les rappels d\'échéance';

  @override
  String get notificationPermissionMessage =>
      'Pandoo peut vous rappeler quand un élément avec une heure arrive à échéance. Les rappels restent sur cet appareil.';

  @override
  String get notificationPermissionAction => 'Activer les notifications';

  @override
  String get agendaTitle => 'Aujourd\'hui et à venir';

  @override
  String get todayTab => 'Aujourd\'hui';

  @override
  String get upcomingTab => 'À venir';

  @override
  String get nothingDueToday => 'Rien de prévu aujourd\'hui';

  @override
  String get noUpcomingItems => 'Aucun élément à venir';

  @override
  String get quickAddTitle => 'Ajout rapide';

  @override
  String get quickAddHint => 'Tâche, ex. demain 17:00';

  @override
  String get quickAddList => 'Liste';

  @override
  String get quickAddNoDate => 'Sans date';

  @override
  String get quickAddSave => 'Ajouter';

  @override
  String get customizeList => 'Personnaliser la liste';

  @override
  String get listIcon => 'Icône';

  @override
  String get listColor => 'Couleur';

  @override
  String get listDefault => 'Par défaut';

  @override
  String get save => 'Enregistrer';

  @override
  String get addSubtask => 'Ajouter une sous-tâche';

  @override
  String get completeSubtasksTitle => 'Terminer les sous-tâches ?';

  @override
  String get completeSubtasksAll => 'Terminer les sous-tâches';

  @override
  String get completeOnlyItem => 'Cet élément uniquement';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sous-tâches seront aussi supprimées.',
      one: '1 sous-tâche sera aussi supprimée.',
    );
    return '$_temp0';
  }

  @override
  String get repeat => 'Répéter';

  @override
  String get repeatEvery => 'Chaque';

  @override
  String get repeatDaily => 'Quotidien';

  @override
  String get repeatWeekly => 'Hebdomadaire';

  @override
  String get repeatMonthly => 'Mensuel';

  @override
  String get repeatYearly => 'Annuel';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count jours',
      one: 'Chaque jour',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toutes les $count semaines',
      one: 'Chaque semaine',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count mois',
      one: 'Chaque mois',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count ans',
      one: 'Chaque année',
    );
    return '$_temp0';
  }
}

/// The translations for French, as used in France (`fr_FR`).
class AppLocalizationsFrFr extends AppLocalizationsFr {
  AppLocalizationsFrFr() : super('fr_FR');

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Renommer la Liste';

  @override
  String get listName => 'Nom de la Liste';

  @override
  String get cancel => 'Annuler';

  @override
  String get rename => 'Renommer';

  @override
  String get delete => 'Supprimer';

  @override
  String get deleteList => 'Supprimer la Liste';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Êtes-vous sûr de vouloir supprimer \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Nettoyer les Éléments Terminés';

  @override
  String get cleanConfirmation =>
      'Supprimer tous les éléments terminés de cette liste?';

  @override
  String get clean => 'Nettoyer';

  @override
  String get settings => 'Paramètres';

  @override
  String get theme => 'Thème';

  @override
  String get system => 'Système';

  @override
  String get light => 'Clair';

  @override
  String get dark => 'Sombre';

  @override
  String get close => 'Fermer';

  @override
  String get listExists => 'La Liste Existe Déjà';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' existe déjà';
  }

  @override
  String get addNewList => 'Ajouter une nouvelle liste...';

  @override
  String get addNewItem => 'Ajouter un nouvel élément...';

  @override
  String get language => 'Langue';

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
  String get importBackup => 'Importer une sauvegarde';

  @override
  String get importPreviewTitle => 'Importer une sauvegarde';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Cette sauvegarde contient $lists listes et $items éléments.\n$newLists listes sont nouvelles et $replacedLists existent déjà.\n$newItems éléments sont nouveaux et $replacedItems existent déjà.';
  }

  @override
  String get importReplaceHint =>
      'Remplacer supprime toutes les listes actuelles. Une sauvegarde est d\'abord enregistrée.';

  @override
  String get importMerge => 'Fusionner';

  @override
  String get importReplace => 'Tout remplacer';

  @override
  String get importCompleteTitle => 'Importation terminée';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists listes et $items éléments importés.';
  }

  @override
  String get importFailedTitle => 'Échec de l\'importation';

  @override
  String get importFailedMessage =>
      'La sauvegarde n\'a pas pu être importée. Vos listes n\'ont pas été modifiées. Réessayez.';

  @override
  String get importRestoreFailedMessage =>
      'L\'importation a échoué et vos listes précédentes n\'ont pas pu être restaurées. Importez la sauvegarde que Pandoo a enregistrée avant cette importation.';

  @override
  String get exportCalendar => 'Exporter le calendrier';

  @override
  String get exportCsv => 'Exporter en CSV';

  @override
  String get csvFailedMessage =>
      'Le fichier n\'a pas pu être écrit. Réessayez.';

  @override
  String get csvShareFailedMessage =>
      'Le fichier n\'a pas pu être partagé. Réessayez.';

  @override
  String get encryptExport => 'Chiffrer la sauvegarde';

  @override
  String get encryptExportWarning =>
      'Il est impossible de récupérer une phrase secrète perdue. Si vous l\'oubliez, la sauvegarde ne pourra pas être ouverte.';

  @override
  String get passphrase => 'Phrase secrète';

  @override
  String get confirmPassphrase => 'Confirmer la phrase secrète';

  @override
  String get passphraseMismatch => 'Les phrases secrètes ne correspondent pas.';

  @override
  String get archive => 'Archives';

  @override
  String get archiveEmpty => 'Aucun élément archivé';

  @override
  String get restore => 'Restaurer';

  @override
  String get permanentDelete => 'Supprimer définitivement';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Supprimer définitivement « $listTitle » ? Cette action est irréversible.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed sur $total terminés';
  }

  @override
  String get firstRunHeadline => 'Bienvenue dans Pandoo';

  @override
  String get firstRunBody =>
      'Vos listes restent sur cet appareil. Créez-en une ci-dessous, puis épinglez-la, renommez-la ou supprimez-la depuis son menu.';

  @override
  String get firstRunCreateList => 'Créer votre première liste';

  @override
  String get firstRunSample => 'Commencer avec une liste d\'exemple';

  @override
  String get sampleListName => 'Courses';

  @override
  String get sampleItemMilk => 'Lait';

  @override
  String get sampleItemEggs => 'Œufs';

  @override
  String get sampleItemBread => 'Pain';

  @override
  String get firstRunSkip => 'Ignorer';

  @override
  String get noResultsTitle => 'Aucun résultat';

  @override
  String get dueDate => 'Date d\'échéance';

  @override
  String get dueTime => 'Heure d\'échéance';

  @override
  String get clearDueDate => 'Effacer la date d\'échéance';

  @override
  String get sortByDueDate => 'Trier par date d\'échéance';

  @override
  String get showArchived => 'Afficher les archivés';

  @override
  String get accentGreen => 'Vert';

  @override
  String get accentBlue => 'Bleu';

  @override
  String get accentPurple => 'Violet';

  @override
  String get accentOrange => 'Orange';

  @override
  String get priority => 'Priorité';

  @override
  String get priorityNone => 'Aucune';

  @override
  String get priorityLow => 'Faible';

  @override
  String get priorityMedium => 'Moyenne';

  @override
  String get priorityHigh => 'Élevée';

  @override
  String get sortByPriority => 'Trier par priorité';

  @override
  String get note => 'Note';

  @override
  String get searchIncludeNotes => 'Rechercher dans les notes';

  @override
  String get dragToReorder => 'Faire glisser pour réorganiser';

  @override
  String get tags => 'Étiquettes';

  @override
  String get addTagsHint => 'Ajoutez des étiquettes séparées par des virgules';

  @override
  String get noTagsYet => 'Aucune étiquette pour l\'instant';

  @override
  String get notificationPermissionTitle => 'Activer les rappels d\'échéance';

  @override
  String get notificationPermissionMessage =>
      'Pandoo peut vous rappeler l\'échéance d\'un élément avec une heure. Les rappels restent sur cet appareil.';

  @override
  String get notificationPermissionAction => 'Activer les notifications';

  @override
  String get agendaTitle => 'Aujourd\'hui et à venir';

  @override
  String get todayTab => 'Aujourd\'hui';

  @override
  String get upcomingTab => 'À venir';

  @override
  String get nothingDueToday => 'Rien de prévu aujourd\'hui';

  @override
  String get noUpcomingItems => 'Aucun élément à venir';

  @override
  String get quickAddTitle => 'Ajout rapide';

  @override
  String get quickAddHint => 'Tâche, ex. demain 17:00';

  @override
  String get quickAddList => 'Liste';

  @override
  String get quickAddNoDate => 'Sans date';

  @override
  String get quickAddSave => 'Ajouter';

  @override
  String get customizeList => 'Personnaliser la liste';

  @override
  String get listIcon => 'Icône';

  @override
  String get listColor => 'Couleur';

  @override
  String get listDefault => 'Par défaut';

  @override
  String get save => 'Enregistrer';

  @override
  String get addSubtask => 'Ajouter une sous-tâche';

  @override
  String get completeSubtasksTitle => 'Terminer les sous-tâches ?';

  @override
  String get completeSubtasksAll => 'Terminer les sous-tâches';

  @override
  String get completeOnlyItem => 'Cet élément uniquement';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sous-tâches seront aussi supprimées.',
      one: '1 sous-tâche sera aussi supprimée.',
    );
    return '$_temp0';
  }

  @override
  String get repeat => 'Répéter';

  @override
  String get repeatEvery => 'Chaque';

  @override
  String get repeatDaily => 'Quotidien';

  @override
  String get repeatWeekly => 'Hebdomadaire';

  @override
  String get repeatMonthly => 'Mensuel';

  @override
  String get repeatYearly => 'Annuel';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count jours',
      one: 'Chaque jour',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toutes les $count semaines',
      one: 'Chaque semaine',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count mois',
      one: 'Chaque mois',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count ans',
      one: 'Chaque année',
    );
    return '$_temp0';
  }
}
