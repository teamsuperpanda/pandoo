// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Pārdēvēt Sarakstu';

  @override
  String get listName => 'Saraksta Nosaukums';

  @override
  String get cancel => 'Atcelt';

  @override
  String get rename => 'Pārdēvēt';

  @override
  String get delete => 'Dzēst';

  @override
  String get deleteList => 'Dzēst Sarakstu';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Vai tiešām vēlaties dzēst \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Notīrīt Pabeigtos Vienumus';

  @override
  String get cleanConfirmation =>
      'Noņemt visus pabeigtos vienumus no šī saraksta?';

  @override
  String get clean => 'Notīrīt';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vienumi',
      one: '1 vienums',
      zero: 'Nav vienumu',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Iestatījumi';

  @override
  String get theme => 'Tēma';

  @override
  String get toggleTheme => 'Mainīt motīvu';

  @override
  String get system => 'Sistēma';

  @override
  String get light => 'Gaišs';

  @override
  String get dark => 'Tumšs';

  @override
  String get close => 'Aizvērt';

  @override
  String get listExists => 'Saraksts Jau Pastāv';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' jau pastāv';
  }

  @override
  String get addNewList => 'Pievienot jaunu sarakstu...';

  @override
  String get addNewItem => 'Pievienot jaunu vienumu...';

  @override
  String get language => 'Valoda';

  @override
  String get nameCannotBeEmpty => 'Nosaukums nevar būt tukšs';

  @override
  String get pin => 'Piespraust';

  @override
  String get unpin => 'Atspraust';

  @override
  String get animateAddButton => 'Animācija';

  @override
  String get hapticFeedback => 'Haptiska atsauksme';

  @override
  String get searchItems => 'Meklēt vienumus...';

  @override
  String completedItemLabel(Object title) {
    return 'Pabeigts: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Nav pabeigts: $title';
  }

  @override
  String get reorderList => 'Pārkārtot sarakstu';

  @override
  String get pinnedList => 'Piesprausts saraksts';

  @override
  String get moreOptions => 'Vairāk iespēju';

  @override
  String get pinnedBoundaryMessage =>
      'Piespraustie saraksti paliek augšā. Izmantojiet izvēlni, lai piespraustu vai atspraustu.';

  @override
  String get about => 'Par';

  @override
  String versionLabel(Object version) {
    return 'Versija $version';
  }

  @override
  String get builtBy => 'Izveidoja Team Super Panda';

  @override
  String get privacy => 'Privātums';

  @override
  String get privacyStatement =>
      'Pandoo visu saglabā jūsu ierīcē. Nav kontu, tīkla pieprasījumu vai telemetrijas. Jūsu dati nekad nepamet ierīci.';

  @override
  String get thirdPartyLicenses => 'Trešo pušu licences';

  @override
  String get sourceCode => 'Pirmkods';

  @override
  String get license => 'Licence';

  @override
  String get mitLicense => 'MIT licence';

  @override
  String get settingsErrorTitle => 'Neizdevās saglabāt iestatījumu';

  @override
  String get settingsErrorMessage => 'Izmaiņa tika atsaukta. Mēģiniet vēlreiz.';

  @override
  String get undo => 'Atsaukt';

  @override
  String get itemDeleted => 'Vienums izdzēsts';

  @override
  String get completedItemsRemoved => 'Pabeigtie vienumi noņemti';

  @override
  String get listDeleted => 'Saraksts izdzēsts';

  @override
  String get storageErrorTitle => 'Neizdevās saglabāt';

  @override
  String get storageErrorMessage =>
      'Izmaiņu neizdevās saglabāt. Mēģiniet vēlreiz.';

  @override
  String get startupErrorTitle => 'Neizdevās atvērt vietējo krātuvi';

  @override
  String get startupErrorMessage =>
      'Jūsu dati joprojām ir šajā ierīcē. Vispirms mēģiniet vēlreiz. Ja atkārtoti mēģinājumi joprojām neizdodas, nokopējiet diagnostiku vai kā pēdējo līdzekli atiestatiet vietējos datus.';

  @override
  String get retry => 'Mēģināt vēlreiz';

  @override
  String get copyDiagnostics => 'Kopēt diagnostiku';

  @override
  String get diagnosticsCopied => 'Diagnostika nokopēta';

  @override
  String get resetLocalData => 'Atiestatīt vietējos datus';

  @override
  String get resetConfirmTitle => 'Atiestatīt vietējos datus?';

  @override
  String get resetConfirmMessage =>
      'Tas izdzēsīs visus šīs ierīces sarakstus un iestatījumus, un to nevar atsaukt. Ja vēlaties palīdzību datu atgūšanā, vispirms nokopējiet diagnostiku.';

  @override
  String get nameTooLong => 'Nosaukumam jābūt ne garākam par 80 rakstzīmēm';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vienumus neizdevās nolasīt',
      one: '1 vienumu neizdevās nolasīt',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Neizdevās nolasīt visu datu failu';

  @override
  String get exportRawData => 'Eksportēt neapstrādātos datus';

  @override
  String rawDataSaved(String path) {
    return 'Neapstrādātie dati saglabāti: $path';
  }

  @override
  String get rawDataExportFailed =>
      'Neizdevās saglabāt neapstrādātos datus. Mēģiniet vēlreiz.';

  @override
  String get deepLinkNotFoundTitle => 'Neizdevās atvērt saiti';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Nav saraksta ar nosaukumu \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Šis vienums vairs nav sarakstā \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Šī nav Pandoo saite';

  @override
  String get backup => 'Rezerves kopija';

  @override
  String get storageUsed => 'Izmantotā krātuve';

  @override
  String get exportBackup => 'Eksportēt dublējumu';

  @override
  String get backupSavedTitle => 'Dublējums saglabāts';

  @override
  String backupSavedMessage(Object path) {
    return 'Saglabāts: $path';
  }

  @override
  String get backupFailedMessage =>
      'Neizdevās ierakstīt dublējumu. Mēģiniet vēlreiz.';

  @override
  String get importBackup => 'Importēt dublējumu';

  @override
  String get importPreviewTitle => 'Importēt dublējumu';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Šajā dublējumā ir $lists saraksti un $items vienumi.\n$newLists saraksti ir jauni, un $replacedLists jau pastāv.\n$newItems vienumi ir jauni, un $replacedItems jau pastāv.';
  }

  @override
  String get importReplaceHint =>
      'Aizstāšana izdzēš visus pašreizējos sarakstus. Vispirms tiek saglabāts dublējums.';

  @override
  String get importMerge => 'Apvienot';

  @override
  String get importReplace => 'Aizstāt visu';

  @override
  String get importCompleteTitle => 'Imports pabeigts';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importēti $lists saraksti un $items vienumi.';
  }

  @override
  String get importFailedTitle => 'Imports neizdevās';

  @override
  String get importFailedMessage =>
      'Neizdevās importēt dublējumu. Jūsu saraksti nav mainīti. Mēģiniet vēlreiz.';

  @override
  String get importRestoreFailedMessage =>
      'Imports neizdevās, un iepriekšējos sarakstus nevarēja atjaunot. Importējiet dublējumu, ko Pandoo saglabāja pirms šī importa.';

  @override
  String get exportCalendar => 'Eksportēt kalendāru';

  @override
  String get exportCsv => 'Eksportēt CSV';

  @override
  String get csvFailedMessage => 'Neizdevās ierakstīt failu. Mēģiniet vēlreiz.';

  @override
  String get csvShareFailedMessage =>
      'Neizdevās kopīgot failu. Mēģiniet vēlreiz.';

  @override
  String get encryptExport => 'Šifrēt dublējumu';

  @override
  String get encryptExportWarning =>
      'Pazaudētu paroles frāzi nav iespējams atgūt. Ja to aizmirsīsiet, dublējumu nevarēs atvērt.';

  @override
  String get passphrase => 'Paroles frāze';

  @override
  String get confirmPassphrase => 'Apstipriniet paroles frāzi';

  @override
  String get passphraseMismatch => 'Paroles frāzes nesakrīt.';

  @override
  String get archive => 'Arhīvs';

  @override
  String get archiveEmpty => 'Nav arhivētu vienumu';

  @override
  String get allArchivedTitle => 'Visas vienības ir arhivētas';

  @override
  String get restore => 'Atjaunot';

  @override
  String get permanentDelete => 'Dzēst neatgriezeniski';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Dzēst \"$listTitle\" neatgriezeniski? To nevar atsaukt.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Pabeigti $completed no $total';
  }

  @override
  String get onboardingTitle1 => 'Laipni lūdzam Pandoo';

  @override
  String get onboardingBody1 =>
      'Bezmaksas un privāta uzdevumu sarakstu lietotne. Bez konta un bez mākoņa.';

  @override
  String get onboardingTitle2 => 'Jūsu saraksti paliek šajā ierīcē';

  @override
  String get onboardingBody2 =>
      'Viss tiek saglabāts lokāli. Eksportējiet rezerves kopiju, kad vēlaties.';

  @override
  String get onboardingTitle3 => 'Atrodiet lietas ātri';

  @override
  String get onboardingBody3 =>
      'Kārtojiet ar sarakstiem un tagiem. Piespraudiet sarakstu, lai tas paliktu augšā.';

  @override
  String get onboardingNext => 'Tālāk';

  @override
  String get onboardingStart => 'Sākt';

  @override
  String get onboardingSample => 'Sākt ar parauga sarakstu';

  @override
  String get onboardingSkip => 'Izlaist';

  @override
  String get onboardingSwipeHint => 'Pārvelciet, lai redzētu vairāk';

  @override
  String get sampleListName => 'Pārtika';

  @override
  String get sampleItemMilk => 'Piens';

  @override
  String get sampleItemEggs => 'Olas';

  @override
  String get sampleItemBread => 'Maize';

  @override
  String get sampleListAdded => 'Pievienots parauga saraksts';

  @override
  String get emptyHomeTitle => 'Sarakstu vēl nav';

  @override
  String get emptyHomeBody => 'Sāciet, izveidojot sarakstu.';

  @override
  String get emptyHomeCta => 'Izveidot sarakstu';

  @override
  String get emptyListTitle => 'Šeit vēl nekas nav';

  @override
  String get emptyListCta => 'Pievienot vienumu';

  @override
  String get noResultsTitle => 'Nav rezultātu';

  @override
  String noResultsMessage(Object query) {
    return 'Neviens vienums neatbilst meklējumam \"$query\"';
  }

  @override
  String get clearSearch => 'Notīrīt meklēšanu';

  @override
  String get dueDate => 'Termiņš';

  @override
  String get dueTime => 'Termiņa laiks';

  @override
  String get clearDueDate => 'Notīrīt termiņu';

  @override
  String get sortByDueDate => 'Kārtot pēc termiņa';

  @override
  String get showArchived => 'Rādīt arhivētos';

  @override
  String get accentGreen => 'Zaļa';

  @override
  String get accentBlue => 'Zila';

  @override
  String get accentPurple => 'Violeta';

  @override
  String get accentOrange => 'Oranža';

  @override
  String get priority => 'Prioritāte';

  @override
  String get priorityNone => 'Nav';

  @override
  String get priorityLow => 'Zema';

  @override
  String get priorityMedium => 'Vidēja';

  @override
  String get priorityHigh => 'Augsta';

  @override
  String get sortByPriority => 'Kārtot pēc prioritātes';

  @override
  String get note => 'Piezīme';

  @override
  String get searchIncludeNotes => 'Meklēt piezīmēs';

  @override
  String get dragToReorder => 'Velciet, lai pārkārtotu';

  @override
  String get tags => 'Tagi';

  @override
  String get addTagsHint => 'Pievienojiet tagus, atdalot ar komatiem';

  @override
  String get noTagsYet => 'Vēl nav tagu';

  @override
  String get notificationPermissionTitle => 'Ieslēgt termiņu atgādinājumus';

  @override
  String get notificationPermissionMessage =>
      'Pandoo var atgādināt, kad pienācis laiks vienumam ar laiku. Atgādinājumi paliek šajā ierīcē.';

  @override
  String get notificationPermissionAction => 'Ieslēgt paziņojumus';

  @override
  String get agendaTitle => 'Šodien un gaidāmie';

  @override
  String get todayTab => 'Šodien';

  @override
  String get upcomingTab => 'Gaidāmie';

  @override
  String get nothingDueToday => 'Šodien nekas nav jādara';

  @override
  String get noUpcomingItems => 'Nav gaidāmo vienumu';

  @override
  String get quickAddTitle => 'Ātrā pievienošana';

  @override
  String get quickAddHint => 'Uzdevums, piem. rīt 17:00';

  @override
  String get quickAddList => 'Saraksts';

  @override
  String get quickAddNoDate => 'Bez datuma';

  @override
  String get quickAddSave => 'Pievienot';

  @override
  String get customizeList => 'Pielāgot sarakstu';

  @override
  String get listIcon => 'Ikona';

  @override
  String get listColor => 'Krāsa';

  @override
  String get listDefault => 'Noklusējums';

  @override
  String get save => 'Saglabāt';

  @override
  String get addSubtask => 'Pievienot apakšuzdevumu';

  @override
  String get completeSubtasksTitle => 'Pabeigt apakšuzdevumus?';

  @override
  String get completeSubtasksAll => 'Pabeigt apakšuzdevumus';

  @override
  String get completeOnlyItem => 'Tikai šis elements';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Arī $count apakšuzdevumi tiks dzēsti.',
      one: 'Arī 1 apakšuzdevums tiks dzēsts.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Sākuma ekrāna logrīks';

  @override
  String get widgetSourceLabel => 'Logrīks rāda';

  @override
  String get widgetSourceHint =>
      'Logrīks atjauninās, kad tiek atvērts Pandoo vai mainās jūsu saraksti.';

  @override
  String get repeat => 'Atkārtot';

  @override
  String get repeatEvery => 'Ik pēc';

  @override
  String get repeatDaily => 'Katru dienu';

  @override
  String get repeatWeekly => 'Katru nedēļu';

  @override
  String get repeatMonthly => 'Katru mēnesi';

  @override
  String get repeatYearly => 'Katru gadu';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ik pēc $count dienām',
      one: 'Katru dienu',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ik pēc $count nedēļām',
      one: 'Katru nedēļu',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ik pēc $count mēnešiem',
      one: 'Katru mēnesi',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ik pēc $count gadiem',
      one: 'Katru gadu',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Kas jauns';

  @override
  String get copyLink => 'Kopēt saiti';

  @override
  String get linkCopied => 'Saite nokopēta';

  @override
  String get linkCopyFailed => 'Neizdevās nokopēt saiti';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
