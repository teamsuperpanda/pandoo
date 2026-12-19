// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Albanian (`sq`).
class AppLocalizationsSq extends AppLocalizations {
  AppLocalizationsSq([String locale = 'sq']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Riemërto Listën';

  @override
  String get listName => 'Emri i Listës';

  @override
  String get cancel => 'Anulo';

  @override
  String get rename => 'Riemërto';

  @override
  String get delete => 'Fshi';

  @override
  String get deleteList => 'Fshi Listën';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'A jeni i sigurt që dëshironi të fshini \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Pastro Artikujt e Përfunduar';

  @override
  String get cleanConfirmation =>
      'Të hiqen të gjithë artikujt e përfunduar nga kjo listë?';

  @override
  String get clean => 'Pastro';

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
  String get settings => 'Cilësimet';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'Sistemi';

  @override
  String get light => 'E Lehtë';

  @override
  String get dark => 'E Errët';

  @override
  String get close => 'Mbyll';

  @override
  String get listExists => 'Lista Ekziston';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' tashmë ekziston';
  }

  @override
  String get addNewList => 'Shto listë të re...';

  @override
  String get addNewItem => 'Shto artikull të ri...';

  @override
  String get language => 'Gjuha';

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
  String get importBackup => 'Importo kopje rezervë';

  @override
  String get importPreviewTitle => 'Importo kopje rezervë';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Kjo kopje rezervë ka $lists lista dhe $items artikuj.\n$newLists lista janë të reja dhe $replacedLists ekzistojnë tashmë.\n$newItems artikuj janë të re dhe $replacedItems ekzistojnë tashmë.';
  }

  @override
  String get importReplaceHint =>
      'Zëvendësimi fshin të gjitha listat aktuale. Së pari ruhet një kopje rezervë.';

  @override
  String get importMerge => 'Bashko';

  @override
  String get importReplace => 'Zëvendëso të gjitha';

  @override
  String get importCompleteTitle => 'Importimi përfundoi';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'U importuan $lists lista dhe $items artikuj.';
  }

  @override
  String get importFailedTitle => 'Importimi dështoi';

  @override
  String get importFailedMessage =>
      'Rezervimi nuk mund të importohej. Listat e tua nuk u ndryshuan. Provo përsëri.';

  @override
  String get importRestoreFailedMessage =>
      'Importimi dështoi dhe listat e mëparshme nuk mundën të rikthehen. Importo rezervimin që Pandoo ruajti përpara këtij importimi.';

  @override
  String get exportCalendar => 'Eksporto kalendarin';

  @override
  String get exportCsv => 'Eksporto CSV';

  @override
  String get csvFailedMessage => 'Skedari nuk mund të shkruhej. Provo përsëri.';

  @override
  String get csvShareFailedMessage =>
      'Skedari nuk mund të ndahej. Provo përsëri.';

  @override
  String get encryptExport => 'Enkripto kopjen rezervë';

  @override
  String get encryptExportWarning =>
      'Nuk ka asnjë mënyrë për të rikuperuar një frazë të humbur. Nëse e harroni, kopja rezervë nuk mund të hapet.';

  @override
  String get passphrase => 'Frazë';

  @override
  String get confirmPassphrase => 'Konfirmo frazën';

  @override
  String get passphraseMismatch => 'Frazat nuk përputhen.';

  @override
  String get archive => 'Arkivi';

  @override
  String get archiveEmpty => 'Nuk ka artikuj të arkivuar';

  @override
  String get restore => 'Rikthe';

  @override
  String get permanentDelete => 'Fshi përgjithmonë';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Të fshihet \"$listTitle\" përgjithmonë? Kjo nuk mund të zhbëhet.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed nga $total të përfunduara';
  }

  @override
  String get firstRunHeadline => 'Mirë se vini në Pandoo';

  @override
  String get firstRunBody =>
      'Listat tuaja mbeten në këtë pajisje. Krijoni një më poshtë, më pas fiksojeni, riemërtojeni ose fshijeni nga menyja e tij.';

  @override
  String get firstRunCreateList => 'Krijo listën tuaj të parë';

  @override
  String get firstRunSample => 'Fillo me një listë shembull';

  @override
  String get sampleListName => 'Ushqimore';

  @override
  String get sampleItemMilk => 'Qumësht';

  @override
  String get sampleItemEggs => 'Vezë';

  @override
  String get sampleItemBread => 'Bukë';

  @override
  String get firstRunSkip => 'Kalo';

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
  String get noResultsTitle => 'Nuk ka rezultate';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Data e afatit';

  @override
  String get dueTime => 'Ora e afatit';

  @override
  String get clearDueDate => 'Pastro datën e afatit';

  @override
  String get sortByDueDate => 'Rendit sipas datës së afatit';

  @override
  String get showArchived => 'Shfaq të arkivuara';

  @override
  String get accentGreen => 'Jeshile';

  @override
  String get accentBlue => 'Blu';

  @override
  String get accentPurple => 'Vjollcë';

  @override
  String get accentOrange => 'Portokalli';

  @override
  String get priority => 'Prioriteti';

  @override
  String get priorityNone => 'Asnjë';

  @override
  String get priorityLow => 'I ulët';

  @override
  String get priorityMedium => 'I mesëm';

  @override
  String get priorityHigh => 'I lartë';

  @override
  String get sortByPriority => 'Rendit sipas prioritetit';

  @override
  String get note => 'Shënim';

  @override
  String get searchIncludeNotes => 'Kërko në shënime';

  @override
  String get dragToReorder => 'Tërhiqni për të rirenditur';

  @override
  String get tags => 'Etiketa';

  @override
  String get addTagsHint => 'Shto etiketa të ndara me presje';

  @override
  String get noTagsYet => 'Nuk ka etiketa ende';

  @override
  String get notificationPermissionTitle => 'Aktivizo kujtuesat e afatit';

  @override
  String get notificationPermissionMessage =>
      'Pandoo mund t\'ju kujtojë kur vjen koha e një elementi me orë. Kujtuesat qëndrojnë në këtë pajisje.';

  @override
  String get notificationPermissionAction => 'Aktivizo njoftimet';

  @override
  String get agendaTitle => 'Sot dhe në vijim';

  @override
  String get todayTab => 'Sot';

  @override
  String get upcomingTab => 'Në vijim';

  @override
  String get nothingDueToday => 'Asgjë për sot';

  @override
  String get noUpcomingItems => 'Nuk ka artikuj në vijim';

  @override
  String get quickAddTitle => 'Shtim i shpejtë';

  @override
  String get quickAddHint => 'Detyrë, p.sh. nesër 17:00';

  @override
  String get quickAddList => 'Listë';

  @override
  String get quickAddNoDate => 'Pa datë';

  @override
  String get quickAddSave => 'Shto';

  @override
  String get customizeList => 'Personalizo listën';

  @override
  String get listIcon => 'Ikona';

  @override
  String get listColor => 'Ngjyra';

  @override
  String get listDefault => 'Parazgjedhur';

  @override
  String get save => 'Ruaj';

  @override
  String get addSubtask => 'Shto nëndetyrë';

  @override
  String get completeSubtasksTitle => 'Të plotësohen nëndetyrat?';

  @override
  String get completeSubtasksAll => 'Plotëso nëndetyrat';

  @override
  String get completeOnlyItem => 'Vetëm ky element';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Edhe $count nëndetyra do të fshihen.',
      one: 'Edhe 1 nëndetyrë do të fshihet.',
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
  String get repeat => 'Përsërit';

  @override
  String get repeatEvery => 'Çdo';

  @override
  String get repeatDaily => 'Ditor';

  @override
  String get repeatWeekly => 'Javor';

  @override
  String get repeatMonthly => 'Mujor';

  @override
  String get repeatYearly => 'Vjetor';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Çdo $count ditë',
      one: 'Çdo ditë',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Çdo $count javë',
      one: 'Çdo javë',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Çdo $count muaj',
      one: 'Çdo muaj',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Çdo $count vjet',
      one: 'Çdo vit',
    );
    return '$_temp0';
  }
}
