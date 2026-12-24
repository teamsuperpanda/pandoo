// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get appTitle => 'పాండూ';

  @override
  String get renameList => 'జాబితా పేరు మార్చు';

  @override
  String get listName => 'జాబితా పేరు';

  @override
  String get cancel => 'రద్దు చేయి';

  @override
  String get rename => 'పేరు మార్చు';

  @override
  String get delete => 'తొలగించు';

  @override
  String get deleteList => 'జాబితాను తొలగించు';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'మీరు నిజంగా \"$listTitle\"ని తొలగించాలనుకుంటున్నారా?';
  }

  @override
  String get cleanCompleted => 'పూర్తయిన అంశాలను తొలగించు';

  @override
  String get cleanConfirmation =>
      'ఈ జాబితా నుండి పూర్తయిన అన్ని అంశాలను తొలగించాలా?';

  @override
  String get clean => 'శుభ్రం చేయి';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count అంశాలు',
      one: '1 అంశం',
      zero: 'అంశాలు లేవు',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'సెట్టింగ్‌లు';

  @override
  String get theme => 'థీమ్';

  @override
  String get toggleTheme => 'థీమ్ మార్చండి';

  @override
  String get system => 'సిస్టమ్';

  @override
  String get light => 'లైట్';

  @override
  String get dark => 'డార్క్';

  @override
  String get close => 'మూసివేయి';

  @override
  String get listExists => 'జాబితా ఇప్పటికే ఉంది';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' ఇప్పటికే ఉంది';
  }

  @override
  String get addNewList => 'కొత్త జాబితాను జోడించు...';

  @override
  String get addNewItem => 'కొత్త అంశాన్ని జోడించు...';

  @override
  String get language => 'భాష';

  @override
  String get nameCannotBeEmpty => 'పేరు ఖాళీగా ఉండకూడదు';

  @override
  String get pin => 'పిన్ చేయి';

  @override
  String get unpin => 'అన్‌పిన్ చేయి';

  @override
  String get animateAddButton => 'యానిమేషన్';

  @override
  String get hapticFeedback => 'హాప్టిక్ ఫీడ్బ్యాక్';

  @override
  String get searchItems => 'అంశాలను వెతుకు...';

  @override
  String completedItemLabel(Object title) {
    return 'పూర్తయింది: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'పూర్తికాలేదు: $title';
  }

  @override
  String get reorderList => 'జాబితా క్రమాన్ని మార్చు';

  @override
  String get pinnedList => 'పిన్ చేసిన జాబితా';

  @override
  String get moreOptions => 'మరిన్ని ఎంపికలు';

  @override
  String get pinnedBoundaryMessage =>
      'పిన్ చేసిన జాబితాలు పైనే ఉంటాయి. పిన్ లేదా అన్‌పిన్ చేయడానికి మెనూను ఉపయోగించండి.';

  @override
  String get about => 'గురించి';

  @override
  String versionLabel(Object version) {
    return 'వెర్షన్ $version';
  }

  @override
  String get builtBy => 'Team Super Panda రూపొందించింది';

  @override
  String get privacy => 'గోప్యత';

  @override
  String get privacyStatement =>
      'Pandoo ప్రతిదీ మీ పరికరంలోనే నిల్వ చేస్తుంది. ఖాతాలు లేవు, నెట్‌వర్క్ అభ్యర్థనలు లేవు, టెలిమెట్రీ లేదు. మీ డేటా ఎప్పటికీ పరికరాన్ని వదిలి వెళ్లదు.';

  @override
  String get thirdPartyLicenses => 'తృతీయ పక్ష లైసెన్స్‌లు';

  @override
  String get sourceCode => 'మూల కోడ్';

  @override
  String get license => 'లైసెన్స్';

  @override
  String get mitLicense => 'MIT లైసెన్స్';

  @override
  String get settingsErrorTitle => 'సెట్టింగ్ సేవ్ కాలేదు';

  @override
  String get settingsErrorMessage =>
      'మార్పు వెనక్కి తీసుకోబడింది. మళ్లీ ప్రయత్నించండి.';

  @override
  String get undo => 'రద్దు చేయి';

  @override
  String get itemDeleted => 'అంశం తొలగించబడింది';

  @override
  String get completedItemsRemoved => 'పూర్తయిన అంశాలు తొలగించబడ్డాయి';

  @override
  String get listDeleted => 'జాబితా తొలగించబడింది';

  @override
  String get storageErrorTitle => 'సేవ్ కాలేదు';

  @override
  String get storageErrorMessage => 'మార్పు సేవ్ కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get startupErrorTitle => 'లోకల్ స్టోరేజ్ తెరవలేకపోయింది';

  @override
  String get startupErrorMessage =>
      'మీ డేటా ఇప్పటికీ ఈ పరికరంలోనే ఉంది. ముందుగా మళ్లీ ప్రయత్నించండి. ప్రయత్నిస్తూనే విఫలమైతే, చివరి మార్గంగా డయాగ్నస్టిక్స్ కాపీ చేయండి లేదా లోకల్ డేటాను రీసెట్ చేయండి.';

  @override
  String get retry => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get copyDiagnostics => 'డయాగ్నస్టిక్స్ కాపీ చేయి';

  @override
  String get diagnosticsCopied => 'డయాగ్నస్టిక్స్ కాపీ అయ్యాయి';

  @override
  String get resetLocalData => 'లోకల్ డేటాను రీసెట్ చేయి';

  @override
  String get resetConfirmTitle => 'లోకల్ డేటాను రీసెట్ చేయాలా?';

  @override
  String get resetConfirmMessage =>
      'ఇది ఈ పరికరంలోని ప్రతి జాబితా మరియు సెట్టింగ్‌ను తొలగిస్తుంది, దీన్ని మళ్లీ చేయలేరు. డేటాను తిరిగి పొందడానికి సహాయం కావాలంటే, ముందుగా డయాగ్నస్టిక్స్ కాపీ చేయండి.';

  @override
  String get nameTooLong => 'పేరు 80 అక్షరాలు లేదా అంతకంటే తక్కువ ఉండాలి';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count అంశాలను చదవలేకపోయాము',
      one: '1 అంశాన్ని చదవలేకపోయాము',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'మొత్తం డేటా ఫైల్ చదవలేకపోయాము';

  @override
  String get exportRawData => 'ముడి డేటాను ఎగుమతి చేయి';

  @override
  String rawDataSaved(String path) {
    return 'ముడి డేటా $path లో సేవ్ అయింది';
  }

  @override
  String get rawDataExportFailed =>
      'ముడి డేటా సేవ్ కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get deepLinkNotFoundTitle => 'లింక్ తెరవలేకపోయింది';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\" అనే జాబితా లేదు';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'ఆ అంశం ఇప్పుడు \"$name\" లో లేదు';
  }

  @override
  String get deepLinkInvalid => 'ఇది Pandoo లింక్ కాదు';

  @override
  String get backup => 'బ్యాకప్';

  @override
  String get storageUsed => 'ఉపయోగించిన నిల్వ';

  @override
  String get exportBackup => 'బ్యాకప్ ఎగుమతి చేయి';

  @override
  String get backupSavedTitle => 'బ్యాకప్ సేవ్ అయింది';

  @override
  String backupSavedMessage(Object path) {
    return '$path లో సేవ్ అయింది';
  }

  @override
  String get backupFailedMessage =>
      'బ్యాకప్ రాయలేకపోయాము. మళ్లీ ప్రయత్నించండి.';

  @override
  String get importBackup => 'బ్యాకప్ను దిగుమతి చేయి';

  @override
  String get importPreviewTitle => 'బ్యాకప్ను దిగుమతి చేయి';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'ఈ బ్యాకప్లో $lists జాబితాలు మరియు $items అంశాలు ఉన్నాయి.\n$newLists జాబితాలు కొత్తవి మరియు $replacedLists ఇప్పటికే ఉన్నాయి.\n$newItems అంశాలు కొత్తవి మరియు $replacedItems ఇప్పటికే ఉన్నాయి.';
  }

  @override
  String get importReplaceHint =>
      'భర్తీ చేయడం ప్రస్తుత జాబితాలన్నింటినీ తొలగిస్తుంది. ముందుగా బ్యాకప్ సేవ్ చేయబడుతుంది.';

  @override
  String get importMerge => 'విలీనం చేయి';

  @override
  String get importReplace => 'అన్నీ భర్తీ చేయి';

  @override
  String get importCompleteTitle => 'దిగుమతి పూర్తయింది';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists జాబితాలు మరియు $items అంశాలు దిగుమతి చేయబడ్డాయి.';
  }

  @override
  String get importFailedTitle => 'దిగుమతి విఫలమైంది';

  @override
  String get importFailedMessage =>
      'బ్యాకప్ దిగుమతి చేయలేకపోయాము. మీ జాబితాలు మారలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get importRestoreFailedMessage =>
      'దిగుమతి విఫలమైంది మరియు మీ మునుపటి జాబితాలను పునరుద్ధరించలేకపోయాము. ఈ దిగుమతికి ముందు Pandoo సేవ్ చేసిన బ్యాకప్ను దిగుమతి చేయండి.';

  @override
  String get exportCalendar => 'క్యాలెండర్ ఎగుమతి చేయండి';

  @override
  String get exportCsv => 'CSV ఎగుమతి చేయి';

  @override
  String get csvFailedMessage => 'ఫైల్ రాయలేకపోయాము. మళ్లీ ప్రయత్నించండి.';

  @override
  String get csvShareFailedMessage =>
      'ఫైల్ పంచుకోలేకపోయాము. మళ్లీ ప్రయత్నించండి.';

  @override
  String get encryptExport => 'బ్యాకప్‌ను ఎన్‌క్రిప్ట్ చేయండి';

  @override
  String get encryptExportWarning =>
      'పోయిన పాస్‌ఫ్రేజ్‌ను పునరుద్ధరించడానికి మార్గం లేదు. దాన్ని మరచిపోతే, బ్యాకప్ తెరవలేరు.';

  @override
  String get passphrase => 'పాస్‌ఫ్రేజ్';

  @override
  String get confirmPassphrase => 'పాస్‌ఫ్రేజ్‌ను నిర్ధారించండి';

  @override
  String get passphraseMismatch => 'పాస్‌ఫ్రేజ్‌లు సరిపోలలేదు.';

  @override
  String get archive => 'ఆర్కైవ్';

  @override
  String get archiveEmpty => 'ఆర్కైవ్ చేసిన అంశాలు లేవు';

  @override
  String get allArchivedTitle => 'అన్ని అంశాలు ఆర్కైవ్ చేయబడ్డాయి';

  @override
  String get restore => 'పునరుద్ధరించు';

  @override
  String get permanentDelete => 'శాశ్వతంగా తొలగించు';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\"ని శాశ్వతంగా తొలగించాలా? దీన్ని తిరిగి పొందలేరు.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$totalలో $completed పూర్తయింది';
  }

  @override
  String get onboardingTitle1 => 'Pandoo కు స్వాగతం';

  @override
  String get onboardingBody1 =>
      'పనుల జాబితాల కోసం ఉచిత, ప్రైవేట్ యాప్. ఖాతా లేదు, క్లౌడ్ లేదు.';

  @override
  String get onboardingTitle2 => 'మీ జాబితాలు ఈ పరికరంలోనే ఉంటాయి';

  @override
  String get onboardingBody2 =>
      'అన్నీ స్థానికంగా నిల్వ చేయబడతాయి. కావాలన్నప్పుడు బ్యాకప్ ఎగుమతి చేయండి.';

  @override
  String get onboardingTitle3 => 'వస్తువులను వేగంగా కనుగొనండి';

  @override
  String get onboardingBody3 =>
      'జాబితాలు మరియు ట్యాగ్‌లతో నిర్వహించండి. జాబితా పైన ఉండటానికి పిన్ చేయండి.';

  @override
  String get onboardingNext => 'తదుపరి';

  @override
  String get onboardingStart => 'ప్రారంభించండి';

  @override
  String get onboardingSample => 'నమూనా జాబితాతో ప్రారంభించండి';

  @override
  String get onboardingSkip => 'దాటవేయి';

  @override
  String get onboardingSwipeHint => 'మరిన్ని చూడటానికి స్వైప్ చేయండి';

  @override
  String get sampleListName => 'కిరాణా';

  @override
  String get sampleItemMilk => 'పాలు';

  @override
  String get sampleItemEggs => 'గుడ్లు';

  @override
  String get sampleItemBread => 'బ్రెడ్';

  @override
  String get sampleListAdded => 'నమూనా జాబితా జోడించబడింది';

  @override
  String get emptyHomeTitle => 'ఇంకా జాబితాలు లేవు';

  @override
  String get emptyHomeBody => 'ప్రారంభించడానికి ఒక జాబితా సృష్టించండి.';

  @override
  String get emptyHomeCta => 'జాబితా సృష్టించు';

  @override
  String get emptyListTitle => 'ఇక్కడ ఇంకా ఏమీ లేదు';

  @override
  String get emptyListCta => 'అంశం జోడించు';

  @override
  String get noResultsTitle => 'ఫలితాలు లేవు';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\"తో సరిపోలే అంశాలు లేవు';
  }

  @override
  String get clearSearch => 'వెతుకుడును క్లియర్ చేయి';

  @override
  String get dueDate => 'గడువు తేదీ';

  @override
  String get dueTime => 'గడువు సమయం';

  @override
  String get clearDueDate => 'గడువు తేదీని తొలగించు';

  @override
  String get sortByDueDate => 'గడువు తేదీ ప్రకారం క్రమబద్ధీకరించు';

  @override
  String get showArchived => 'ఆర్కైవ్ చేసినవి చూపించు';

  @override
  String get accentGreen => 'ఆకుపచ్చ';

  @override
  String get accentBlue => 'నీలం';

  @override
  String get accentPurple => 'ఊదా';

  @override
  String get accentOrange => 'నారింజ';

  @override
  String get priority => 'ప్రాధాన్యత';

  @override
  String get priorityNone => 'ఏదీ లేదు';

  @override
  String get priorityLow => 'తక్కువ';

  @override
  String get priorityMedium => 'మధ్యస్థం';

  @override
  String get priorityHigh => 'ఎక్కువ';

  @override
  String get sortByPriority => 'ప్రాధాన్యత ప్రకారం క్రమబద్ధీకరించు';

  @override
  String get note => 'గమనిక';

  @override
  String get searchIncludeNotes => 'గమనికల్లో వెతకండి';

  @override
  String get dragToReorder => 'క్రమాన్ని మార్చడానికి లాగండి';

  @override
  String get tags => 'ట్యాగ్‌లు';

  @override
  String get addTagsHint => 'కామాలతో వేరు చేసి ట్యాగ్‌లను జోడించండి';

  @override
  String get noTagsYet => 'ఇంకా ట్యాగ్‌లు లేవు';

  @override
  String get notificationPermissionTitle => 'గడువు తేదీ రిమైండర్లను ఆన్ చేయండి';

  @override
  String get notificationPermissionMessage =>
      'సమయంతో ఉన్న అంశం సమయం వచ్చినప్పుడు Pandoo మీకు గుర్తు చేయగలదు. రిమైండర్లు ఈ పరికరంలోనే ఉంటాయి.';

  @override
  String get notificationPermissionAction => 'నోటిఫికేషన్లను ఆన్ చేయండి';

  @override
  String get agendaTitle => 'ఈరోజు మరియు రాబోయే';

  @override
  String get todayTab => 'ఈరోజు';

  @override
  String get upcomingTab => 'రాబోయే';

  @override
  String get nothingDueToday => 'ఈరోజు ఏమీ లేదు';

  @override
  String get noUpcomingItems => 'రాబోయే అంశాలు లేవు';

  @override
  String get quickAddTitle => 'శీఘ్ర జోడింపు';

  @override
  String get quickAddHint => 'పని, ఉదా. రేపు 17:00';

  @override
  String get quickAddList => 'జాబితా';

  @override
  String get quickAddNoDate => 'తేదీ లేదు';

  @override
  String get quickAddSave => 'జోడించు';

  @override
  String get customizeList => 'జాబితాను అనుకూలీకరించండి';

  @override
  String get listIcon => 'ఐకాన్';

  @override
  String get listColor => 'రంగు';

  @override
  String get listDefault => 'డిఫాల్ట్';

  @override
  String get save => 'సేవ్ చేయి';

  @override
  String get addSubtask => 'ఉప టాస్క్ జోడించు';

  @override
  String get completeSubtasksTitle => 'ఉప టాస్క్‌లను పూర్తి చేయాలా?';

  @override
  String get completeSubtasksAll => 'ఉప టాస్క్‌లను పూర్తి చేయి';

  @override
  String get completeOnlyItem => 'ఈ అంశం మాత్రమే';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఉప టాస్క్‌లు కూడా తొలగించబడతాయి.',
      one: '1 ఉప టాస్క్ కూడా తొలగించబడుతుంది.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'హోమ్-స్క్రీన్ విడ్జెట్';

  @override
  String get widgetSourceLabel => 'విడ్జెట్ చూపేది';

  @override
  String get widgetSourceHint =>
      'Pandoo తెరిచినప్పుడు లేదా మీ జాబితాలు మారినప్పుడు విడ్జెట్ అప్‌డేట్ అవుతుంది.';

  @override
  String get repeat => 'పునరావృతం చేయి';

  @override
  String get repeatEvery => 'ప్రతి';

  @override
  String get repeatDaily => 'రోజువారీ';

  @override
  String get repeatWeekly => 'వారపు';

  @override
  String get repeatMonthly => 'నెలవారీ';

  @override
  String get repeatYearly => 'వార్షిక';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ప్రతి $count రోజులకు',
      one: 'ప్రతిరోజూ',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ప్రతి $count వారాలకు',
      one: 'ప్రతి వారం',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ప్రతి $count నెలలకు',
      one: 'ప్రతి నెల',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ప్రతి $count సంవత్సరాలకు',
      one: 'ప్రతి సంవత్సరం',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'కొత్తగా ఏమి ఉంది';

  @override
  String get copyLink => 'లింక్ కాపీ చేయి';

  @override
  String get linkCopied => 'లింక్ కాపీ అయింది';

  @override
  String get linkCopyFailed => 'లింక్ కాపీ చేయలేకపోయింది';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
