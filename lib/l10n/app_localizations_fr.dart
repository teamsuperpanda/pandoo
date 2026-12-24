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
      other: '$count éléments',
      one: '1 élément',
      zero: 'Aucun élément',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Paramètres';

  @override
  String get theme => 'Thème';

  @override
  String get toggleTheme => 'Changer le thème';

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
  String get nameCannotBeEmpty => 'Le nom ne peut pas être vide';

  @override
  String get pin => 'Épingler';

  @override
  String get unpin => 'Désépingler';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get hapticFeedback => 'Retour haptique';

  @override
  String get searchItems => 'Rechercher des éléments...';

  @override
  String completedItemLabel(Object title) {
    return 'Terminé : $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Non terminé : $title';
  }

  @override
  String get reorderList => 'Réorganiser la liste';

  @override
  String get pinnedList => 'Liste épinglée';

  @override
  String get moreOptions => 'Plus d\'options';

  @override
  String get pinnedBoundaryMessage =>
      'Les listes épinglées restent en haut. Utilisez le menu pour épingler ou désépingler.';

  @override
  String get about => 'À propos';

  @override
  String versionLabel(Object version) {
    return 'Version $version';
  }

  @override
  String get builtBy => 'Créé par Team Super Panda';

  @override
  String get privacy => 'Confidentialité';

  @override
  String get privacyStatement =>
      'Pandoo stocke tout sur votre appareil. Il n\'y a ni compte, ni requête réseau, ni télémétrie. Vos données ne quittent jamais l\'appareil.';

  @override
  String get thirdPartyLicenses => 'Licences tierces';

  @override
  String get sourceCode => 'Code source';

  @override
  String get license => 'Licence';

  @override
  String get mitLicense => 'Licence MIT';

  @override
  String get settingsErrorTitle => 'Impossible d\'enregistrer le paramètre';

  @override
  String get settingsErrorMessage =>
      'La modification a été annulée. Réessayez.';

  @override
  String get undo => 'Annuler';

  @override
  String get itemDeleted => 'Élément supprimé';

  @override
  String get completedItemsRemoved => 'Éléments terminés supprimés';

  @override
  String get listDeleted => 'Liste supprimée';

  @override
  String get storageErrorTitle => 'Impossible d\'enregistrer';

  @override
  String get storageErrorMessage =>
      'La modification n\'a pas pu être enregistrée. Réessayez.';

  @override
  String get startupErrorTitle => 'Impossible d\'ouvrir le stockage local';

  @override
  String get startupErrorMessage =>
      'Vos données restent sur cet appareil. Réessayez d\'abord. Si les tentatives échouent, copiez les diagnostics ou réinitialisez les données locales en dernier recours.';

  @override
  String get retry => 'Réessayer';

  @override
  String get copyDiagnostics => 'Copier les diagnostics';

  @override
  String get diagnosticsCopied => 'Diagnostics copiés';

  @override
  String get resetLocalData => 'Réinitialiser les données locales';

  @override
  String get resetConfirmTitle => 'Réinitialiser les données locales ?';

  @override
  String get resetConfirmMessage =>
      'Cette action supprime toutes les listes et tous les paramètres de cet appareil et est irréversible. Copiez d\'abord les diagnostics si vous souhaitez de l\'aide pour récupérer les données.';

  @override
  String get nameTooLong => 'Le nom ne doit pas dépasser 80 caractères';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments n\'ont pas pu être lus',
      one: '1 élément n\'a pas pu être lu',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox =>
      'Impossible de lire l\'ensemble du fichier de données';

  @override
  String get exportRawData => 'Exporter les données brutes';

  @override
  String rawDataSaved(String path) {
    return 'Données brutes enregistrées dans $path';
  }

  @override
  String get rawDataExportFailed =>
      'Impossible d\'enregistrer les données brutes. Réessayez.';

  @override
  String get deepLinkNotFoundTitle => 'Impossible d\'ouvrir le lien';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Aucune liste nommée \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Cet élément n\'est plus dans \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Ce n\'est pas un lien Pandoo';

  @override
  String get backup => 'Sauvegarde';

  @override
  String get storageUsed => 'Stockage utilisé';

  @override
  String get exportBackup => 'Exporter la sauvegarde';

  @override
  String get backupSavedTitle => 'Sauvegarde enregistrée';

  @override
  String backupSavedMessage(Object path) {
    return 'Enregistrée dans $path';
  }

  @override
  String get backupFailedMessage =>
      'La sauvegarde n\'a pas pu être écrite. Réessayez.';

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
  String get allArchivedTitle => 'Tous les éléments sont archivés';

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
  String get onboardingTitle1 => 'Bienvenue dans Pandoo';

  @override
  String get onboardingBody1 =>
      'Une application gratuite et privée de listes de tâches. Sans compte et sans cloud.';

  @override
  String get onboardingTitle2 => 'Vos listes restent sur cet appareil';

  @override
  String get onboardingBody2 =>
      'Tout est stocké localement. Exportez une sauvegarde quand vous voulez.';

  @override
  String get onboardingTitle3 => 'Trouvez les choses vite';

  @override
  String get onboardingBody3 =>
      'Organisez avec des listes et des étiquettes. Épinglez une liste pour la garder en haut.';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingStart => 'Commencer';

  @override
  String get onboardingSample => 'Commencer avec une liste d\'exemple';

  @override
  String get onboardingSkip => 'Ignorer';

  @override
  String get onboardingSwipeHint => 'Balayez pour en voir plus';

  @override
  String get sampleListName => 'Courses';

  @override
  String get sampleItemMilk => 'Lait';

  @override
  String get sampleItemEggs => 'Œufs';

  @override
  String get sampleItemBread => 'Pain';

  @override
  String get sampleListAdded => 'Liste d\'exemple ajoutée';

  @override
  String get emptyHomeTitle => 'Aucune liste pour l\'instant';

  @override
  String get emptyHomeBody => 'Créez une liste pour commencer.';

  @override
  String get emptyHomeCta => 'Créer une liste';

  @override
  String get emptyListTitle => 'Rien ici pour l\'instant';

  @override
  String get emptyListCta => 'Ajouter un élément';

  @override
  String get noResultsTitle => 'Aucun résultat';

  @override
  String noResultsMessage(Object query) {
    return 'Aucun élément ne correspond à \"$query\"';
  }

  @override
  String get clearSearch => 'Effacer la recherche';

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
  String get widgetSectionTitle => 'Widget d\'écran d\'accueil';

  @override
  String get widgetSourceLabel => 'Le widget affiche';

  @override
  String get widgetSourceHint =>
      'Le widget se met à jour à l\'ouverture de Pandoo ou lorsque vos listes changent.';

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

  @override
  String get whatsNew => 'Nouveautés';

  @override
  String get copyLink => 'Copier le lien';

  @override
  String get linkCopied => 'Lien copié';

  @override
  String get linkCopyFailed => 'Impossible de copier le lien';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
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
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '1 élément',
      zero: 'Aucun élément',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Paramètres';

  @override
  String get theme => 'Thème';

  @override
  String get toggleTheme => 'Changer le thème';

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
  String get nameCannotBeEmpty => 'Le nom ne peut pas être vide';

  @override
  String get pin => 'Épingler';

  @override
  String get unpin => 'Désépingler';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get hapticFeedback => 'Retour haptique';

  @override
  String get searchItems => 'Rechercher des éléments...';

  @override
  String completedItemLabel(Object title) {
    return 'Terminé : $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Non terminé : $title';
  }

  @override
  String get reorderList => 'Réorganiser la liste';

  @override
  String get pinnedList => 'Liste épinglée';

  @override
  String get moreOptions => 'Plus d\'options';

  @override
  String get pinnedBoundaryMessage =>
      'Les listes épinglées restent en haut. Utilisez le menu pour épingler ou désépingler.';

  @override
  String get about => 'À propos';

  @override
  String versionLabel(Object version) {
    return 'Version $version';
  }

  @override
  String get builtBy => 'Créé par Team Super Panda';

  @override
  String get privacy => 'Confidentialité';

  @override
  String get privacyStatement =>
      'Pandoo stocke tout sur votre appareil. Il n\'y a ni compte, ni requête réseau, ni télémétrie. Vos données ne quittent jamais l\'appareil.';

  @override
  String get thirdPartyLicenses => 'Licences tierces';

  @override
  String get sourceCode => 'Code source';

  @override
  String get license => 'Licence';

  @override
  String get mitLicense => 'Licence MIT';

  @override
  String get settingsErrorTitle => 'Impossible d\'enregistrer le paramètre';

  @override
  String get settingsErrorMessage =>
      'La modification a été annulée. Réessayez.';

  @override
  String get undo => 'Annuler';

  @override
  String get itemDeleted => 'Élément supprimé';

  @override
  String get completedItemsRemoved => 'Éléments terminés supprimés';

  @override
  String get listDeleted => 'Liste supprimée';

  @override
  String get storageErrorTitle => 'Impossible d\'enregistrer';

  @override
  String get storageErrorMessage =>
      'La modification n\'a pas pu être enregistrée. Réessayez.';

  @override
  String get startupErrorTitle => 'Impossible d\'ouvrir le stockage local';

  @override
  String get startupErrorMessage =>
      'Vos données restent sur cet appareil. Réessayez d\'abord. Si les tentatives échouent, copiez les diagnostics ou réinitialisez les données locales en dernier recours.';

  @override
  String get retry => 'Réessayer';

  @override
  String get copyDiagnostics => 'Copier les diagnostics';

  @override
  String get diagnosticsCopied => 'Diagnostics copiés';

  @override
  String get resetLocalData => 'Réinitialiser les données locales';

  @override
  String get resetConfirmTitle => 'Réinitialiser les données locales ?';

  @override
  String get resetConfirmMessage =>
      'Cette action supprime toutes les listes et tous les paramètres de cet appareil et est irréversible. Copiez d\'abord les diagnostics si vous souhaitez de l\'aide pour récupérer les données.';

  @override
  String get nameTooLong => 'Le nom ne doit pas dépasser 80 caractères';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments n\'ont pas pu être lus',
      one: '1 élément n\'a pas pu être lu',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox =>
      'Impossible de lire l\'ensemble du fichier de données';

  @override
  String get exportRawData => 'Exporter les données brutes';

  @override
  String rawDataSaved(String path) {
    return 'Données brutes enregistrées dans $path';
  }

  @override
  String get rawDataExportFailed =>
      'Impossible d\'enregistrer les données brutes. Réessayez.';

  @override
  String get deepLinkNotFoundTitle => 'Impossible d\'ouvrir le lien';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Aucune liste nommée \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Cet élément n\'est plus dans \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Ce n\'est pas un lien Pandoo';

  @override
  String get backup => 'Sauvegarde';

  @override
  String get storageUsed => 'Stockage utilisé';

  @override
  String get exportBackup => 'Exporter la sauvegarde';

  @override
  String get backupSavedTitle => 'Sauvegarde enregistrée';

  @override
  String backupSavedMessage(Object path) {
    return 'Enregistrée dans $path';
  }

  @override
  String get backupFailedMessage =>
      'La sauvegarde n\'a pas pu être écrite. Réessayez.';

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
  String get allArchivedTitle => 'Tous les éléments sont archivés';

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
  String get onboardingTitle1 => 'Bienvenue dans Pandoo';

  @override
  String get onboardingBody1 =>
      'Une application gratuite et privée de listes de tâches. Sans compte et sans infonuagique.';

  @override
  String get onboardingTitle2 => 'Vos listes restent sur cet appareil';

  @override
  String get onboardingBody2 =>
      'Tout est stocké localement. Exportez une sauvegarde quand vous voulez.';

  @override
  String get onboardingTitle3 => 'Trouvez les choses vite';

  @override
  String get onboardingBody3 =>
      'Organisez avec des listes et des étiquettes. Épinglez une liste pour la garder en haut.';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingStart => 'Commencer';

  @override
  String get onboardingSample => 'Commencer avec une liste d\'exemple';

  @override
  String get onboardingSkip => 'Ignorer';

  @override
  String get onboardingSwipeHint => 'Balayez pour en voir plus';

  @override
  String get sampleListName => 'Courses';

  @override
  String get sampleItemMilk => 'Lait';

  @override
  String get sampleItemEggs => 'Œufs';

  @override
  String get sampleItemBread => 'Pain';

  @override
  String get sampleListAdded => 'Liste d\'exemple ajoutée';

  @override
  String get emptyHomeTitle => 'Aucune liste pour le moment';

  @override
  String get emptyHomeBody => 'Créez une liste pour commencer.';

  @override
  String get emptyHomeCta => 'Créer une liste';

  @override
  String get emptyListTitle => 'Rien ici pour le moment';

  @override
  String get emptyListCta => 'Ajouter un élément';

  @override
  String get noResultsTitle => 'Aucun résultat';

  @override
  String noResultsMessage(Object query) {
    return 'Aucun élément ne correspond à \"$query\"';
  }

  @override
  String get clearSearch => 'Effacer la recherche';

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
  String get widgetSectionTitle => 'Widget d\'écran d\'accueil';

  @override
  String get widgetSourceLabel => 'Le widget affiche';

  @override
  String get widgetSourceHint =>
      'Le widget se met à jour lorsque Pandoo s\'ouvre ou que vos listes changent.';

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

  @override
  String get whatsNew => 'Nouveautés';

  @override
  String get copyLink => 'Copier le lien';

  @override
  String get linkCopied => 'Lien copié';

  @override
  String get linkCopyFailed => 'Impossible de copier le lien';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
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
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '1 élément',
      zero: 'Aucun élément',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Paramètres';

  @override
  String get theme => 'Thème';

  @override
  String get toggleTheme => 'Changer le thème';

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
  String get nameCannotBeEmpty => 'Le nom ne peut pas être vide';

  @override
  String get pin => 'Épingler';

  @override
  String get unpin => 'Désépingler';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get hapticFeedback => 'Retour haptique';

  @override
  String get searchItems => 'Rechercher des éléments...';

  @override
  String completedItemLabel(Object title) {
    return 'Terminé : $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Non terminé : $title';
  }

  @override
  String get reorderList => 'Réorganiser la liste';

  @override
  String get pinnedList => 'Liste épinglée';

  @override
  String get moreOptions => 'Plus d\'options';

  @override
  String get pinnedBoundaryMessage =>
      'Les listes épinglées restent en haut. Utilisez le menu pour épingler ou désépingler.';

  @override
  String get about => 'À propos';

  @override
  String versionLabel(Object version) {
    return 'Version $version';
  }

  @override
  String get builtBy => 'Créé par Team Super Panda';

  @override
  String get privacy => 'Confidentialité';

  @override
  String get privacyStatement =>
      'Pandoo stocke tout sur votre appareil. Il n\'y a ni compte, ni requête réseau, ni télémétrie. Vos données ne quittent jamais l\'appareil.';

  @override
  String get thirdPartyLicenses => 'Licences tierces';

  @override
  String get sourceCode => 'Code source';

  @override
  String get license => 'Licence';

  @override
  String get mitLicense => 'Licence MIT';

  @override
  String get settingsErrorTitle => 'Impossible d\'enregistrer le paramètre';

  @override
  String get settingsErrorMessage =>
      'La modification a été annulée. Réessayez.';

  @override
  String get undo => 'Annuler';

  @override
  String get itemDeleted => 'Élément supprimé';

  @override
  String get completedItemsRemoved => 'Éléments terminés supprimés';

  @override
  String get listDeleted => 'Liste supprimée';

  @override
  String get storageErrorTitle => 'Impossible d\'enregistrer';

  @override
  String get storageErrorMessage =>
      'La modification n\'a pas pu être enregistrée. Réessayez.';

  @override
  String get startupErrorTitle => 'Impossible d\'ouvrir le stockage local';

  @override
  String get startupErrorMessage =>
      'Vos données restent sur cet appareil. Réessayez d\'abord. Si les tentatives échouent, copiez les diagnostics ou réinitialisez les données locales en dernier recours.';

  @override
  String get retry => 'Réessayer';

  @override
  String get copyDiagnostics => 'Copier les diagnostics';

  @override
  String get diagnosticsCopied => 'Diagnostics copiés';

  @override
  String get resetLocalData => 'Réinitialiser les données locales';

  @override
  String get resetConfirmTitle => 'Réinitialiser les données locales ?';

  @override
  String get resetConfirmMessage =>
      'Cette action supprime toutes les listes et tous les paramètres de cet appareil et est irréversible. Copiez d\'abord les diagnostics si vous souhaitez de l\'aide pour récupérer les données.';

  @override
  String get nameTooLong => 'Le nom ne doit pas dépasser 80 caractères';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments n\'ont pas pu être lus',
      one: '1 élément n\'a pas pu être lu',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox =>
      'Impossible de lire l\'ensemble du fichier de données';

  @override
  String get exportRawData => 'Exporter les données brutes';

  @override
  String rawDataSaved(String path) {
    return 'Données brutes enregistrées dans $path';
  }

  @override
  String get rawDataExportFailed =>
      'Impossible d\'enregistrer les données brutes. Réessayez.';

  @override
  String get deepLinkNotFoundTitle => 'Impossible d\'ouvrir le lien';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Aucune liste nommée \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Cet élément n\'est plus dans \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Ce n\'est pas un lien Pandoo';

  @override
  String get backup => 'Sauvegarde';

  @override
  String get storageUsed => 'Stockage utilisé';

  @override
  String get exportBackup => 'Exporter la sauvegarde';

  @override
  String get backupSavedTitle => 'Sauvegarde enregistrée';

  @override
  String backupSavedMessage(Object path) {
    return 'Enregistrée dans $path';
  }

  @override
  String get backupFailedMessage =>
      'La sauvegarde n\'a pas pu être écrite. Réessayez.';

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
  String get allArchivedTitle => 'Tous les éléments sont archivés';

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
  String get onboardingTitle1 => 'Bienvenue dans Pandoo';

  @override
  String get onboardingBody1 =>
      'Une application gratuite et privée de listes de tâches. Sans compte et sans cloud.';

  @override
  String get onboardingTitle2 => 'Vos listes restent sur cet appareil';

  @override
  String get onboardingBody2 =>
      'Tout est stocké localement. Exportez une sauvegarde quand vous voulez.';

  @override
  String get onboardingTitle3 => 'Trouvez les choses vite';

  @override
  String get onboardingBody3 =>
      'Organisez avec des listes et des étiquettes. Épinglez une liste pour la garder en haut.';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingStart => 'Commencer';

  @override
  String get onboardingSample => 'Commencer avec une liste d\'exemple';

  @override
  String get onboardingSkip => 'Ignorer';

  @override
  String get onboardingSwipeHint => 'Balayez pour en voir plus';

  @override
  String get sampleListName => 'Courses';

  @override
  String get sampleItemMilk => 'Lait';

  @override
  String get sampleItemEggs => 'Œufs';

  @override
  String get sampleItemBread => 'Pain';

  @override
  String get sampleListAdded => 'Liste d\'exemple ajoutée';

  @override
  String get emptyHomeTitle => 'Aucune liste pour l\'instant';

  @override
  String get emptyHomeBody => 'Créez une liste pour commencer.';

  @override
  String get emptyHomeCta => 'Créer une liste';

  @override
  String get emptyListTitle => 'Rien ici pour l\'instant';

  @override
  String get emptyListCta => 'Ajouter un élément';

  @override
  String get noResultsTitle => 'Aucun résultat';

  @override
  String noResultsMessage(Object query) {
    return 'Aucun élément ne correspond à \"$query\"';
  }

  @override
  String get clearSearch => 'Effacer la recherche';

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
  String get widgetSectionTitle => 'Widget d\'écran d\'accueil';

  @override
  String get widgetSourceLabel => 'Le widget affiche';

  @override
  String get widgetSourceHint =>
      'Le widget se met à jour à l\'ouverture de Pandoo ou lorsque vos listes changent.';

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

  @override
  String get whatsNew => 'Nouveautés';

  @override
  String get copyLink => 'Copier le lien';

  @override
  String get linkCopied => 'Lien copié';

  @override
  String get linkCopyFailed => 'Impossible de copier le lien';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
