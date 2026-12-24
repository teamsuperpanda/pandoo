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
      other: '$count artikuj',
      one: '1 artikull',
      zero: 'Nuk ka artikuj',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Cilësimet';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Ndrysho temën';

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
  String get nameCannotBeEmpty => 'Emri nuk mund të jetë bosh';

  @override
  String get pin => 'Fikso';

  @override
  String get unpin => 'Hiq fiksimin';

  @override
  String get animateAddButton => 'Animacion';

  @override
  String get hapticFeedback => 'Reagim haptik';

  @override
  String get searchItems => 'Kërko artikuj...';

  @override
  String completedItemLabel(Object title) {
    return 'Përfunduar: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'E papërfunduar: $title';
  }

  @override
  String get reorderList => 'Rirendit listën';

  @override
  String get pinnedList => 'Listë e fiksuar';

  @override
  String get moreOptions => 'Më shumë opsione';

  @override
  String get pinnedBoundaryMessage =>
      'Listat e fiksuara qëndrojnë në krye. Përdorni menynë për t\'i fiksuar ose për t\'u hequr fiksimin.';

  @override
  String get about => 'Rreth aplikacionit';

  @override
  String versionLabel(Object version) {
    return 'Versioni $version';
  }

  @override
  String get builtBy => 'Ndërtuar nga ekipi Team Super Panda';

  @override
  String get privacy => 'Privatësia';

  @override
  String get privacyStatement =>
      'Pandoo ruan gjithçka në pajisjen tënde. Nuk ka llogari, kërkesa rrjeti ose telemetri. Të dhënat e tua nuk largohen kurrë nga pajisja.';

  @override
  String get thirdPartyLicenses => 'Licencat e palëve të treta';

  @override
  String get sourceCode => 'Kodi burim';

  @override
  String get license => 'Licenca';

  @override
  String get mitLicense => 'Licenca MIT';

  @override
  String get settingsErrorTitle => 'Cilësimi nuk u ruajt';

  @override
  String get settingsErrorMessage =>
      'Ndryshimi u kthye mbrapsht. Provo përsëri.';

  @override
  String get undo => 'Zhbëj';

  @override
  String get itemDeleted => 'Artikulli u fshi';

  @override
  String get completedItemsRemoved => 'Artikujt e përfunduar u hoqën';

  @override
  String get listDeleted => 'Lista u fshi';

  @override
  String get storageErrorTitle => 'Nuk u ruajt';

  @override
  String get storageErrorMessage => 'Ndryshimi nuk u ruajt. Provo përsëri.';

  @override
  String get startupErrorTitle => 'Ruajtja lokale nuk u hap';

  @override
  String get startupErrorMessage =>
      'Të dhënat e tua janë ende në këtë pajisje. Provo përsëri së pari. Nëse përpjekjet e përsëritura vazhdojnë të dështojnë, kopjo diagnostikën ose rivendos të dhënat lokale si zgjidhje të fundit.';

  @override
  String get retry => 'Provo përsëri';

  @override
  String get copyDiagnostics => 'Kopjo diagnostikën';

  @override
  String get diagnosticsCopied => 'Diagnostika u kopjua';

  @override
  String get resetLocalData => 'Rivendos të dhënat lokale';

  @override
  String get resetConfirmTitle => 'Rivendos të dhënat lokale?';

  @override
  String get resetConfirmMessage =>
      'Kjo fshin çdo listë dhe cilësim në këtë pajisje dhe nuk mund të zhbëhet. Kopjo diagnostikën së pari nëse dëshiron ndihmë për rikuperimin e të dhënave.';

  @override
  String get nameTooLong => 'Emri duhet të ketë 80 karaktere ose më pak';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artikuj nuk u lexuan',
      one: '1 artikull nuk u lexua',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'I gjithë skedari i të dhënave nuk u lexua';

  @override
  String get exportRawData => 'Eksporto të dhënat e papërpunuara';

  @override
  String rawDataSaved(String path) {
    return 'Të dhënat e papërpunuara u ruajtën në $path';
  }

  @override
  String get rawDataExportFailed =>
      'Të dhënat e papërpunuara nuk u ruajtën. Provo përsëri.';

  @override
  String get deepLinkNotFoundTitle => 'Lidhja nuk u hap';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Nuk ka listë me emrin \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Ai artikull nuk ndodhet më në \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Kjo nuk është një lidhje Pandoo';

  @override
  String get backup => 'Kopje rezervë';

  @override
  String get storageUsed => 'Hapësira e përdorur';

  @override
  String get exportBackup => 'Eksporto kopjen rezervë';

  @override
  String get backupSavedTitle => 'Kopja rezervë u ruajt';

  @override
  String backupSavedMessage(Object path) {
    return 'U ruajt në $path';
  }

  @override
  String get backupFailedMessage =>
      'Kopja rezervë nuk u shkrua. Provo përsëri.';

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
  String get allArchivedTitle => 'Të gjithë artikujt janë arkivuar';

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
  String get onboardingTitle1 => 'Mirë se vini në Pandoo';

  @override
  String get onboardingBody1 =>
      'Një aplikacion falas dhe privat për listat e detyrave. Pa llogari dhe pa re.';

  @override
  String get onboardingTitle2 => 'Listat tuaja mbeten në këtë pajisje';

  @override
  String get onboardingBody2 =>
      'Gjithçka ruhet lokalisht. Eksporto një kopje rezervë kur të duash.';

  @override
  String get onboardingTitle3 => 'Gjej gjërat shpejt';

  @override
  String get onboardingBody3 =>
      'Organizo me lista dhe etiketa. Fikso një listë që të mbetet lart.';

  @override
  String get onboardingNext => 'Tjetri';

  @override
  String get onboardingStart => 'Fillo';

  @override
  String get onboardingSample => 'Fillo me një listë shembull';

  @override
  String get onboardingSkip => 'Kalo';

  @override
  String get onboardingSwipeHint => 'Rrëshqitni për të parë më shumë';

  @override
  String get sampleListName => 'Ushqimore';

  @override
  String get sampleItemMilk => 'Qumësht';

  @override
  String get sampleItemEggs => 'Vezë';

  @override
  String get sampleItemBread => 'Bukë';

  @override
  String get sampleListAdded => 'U shtua lista shembull';

  @override
  String get emptyHomeTitle => 'Ende nuk ka lista';

  @override
  String get emptyHomeBody => 'Krijo një listë për të filluar.';

  @override
  String get emptyHomeCta => 'Krijo një listë';

  @override
  String get emptyListTitle => 'Ende nuk ka asgjë këtu';

  @override
  String get emptyListCta => 'Shto një artikull';

  @override
  String get noResultsTitle => 'Nuk ka rezultate';

  @override
  String noResultsMessage(Object query) {
    return 'Asnjë artikull nuk përputhet me \"$query\"';
  }

  @override
  String get clearSearch => 'Pastro kërkimin';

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
  String get widgetSectionTitle => 'Miniaplikacioni në ekranin bazë';

  @override
  String get widgetSourceLabel => 'Miniaplikacioni shfaq';

  @override
  String get widgetSourceHint =>
      'Miniaplikacioni përditësohet kur hapet Pandoo ose kur ndryshojnë listat e tua.';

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

  @override
  String get whatsNew => 'Çfarë ka të re';

  @override
  String get copyLink => 'Kopjo lidhjen';

  @override
  String get linkCopied => 'Lidhja u kopjua';

  @override
  String get linkCopyFailed => 'Lidhja nuk u kopjua';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
