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
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'సెట్టింగ్‌లు';

  @override
  String get theme => 'థీమ్';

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
  String get firstRunHeadline => 'Pandoo కు స్వాగతం';

  @override
  String get firstRunBody =>
      'మీ జాబితాలు ఈ పరికరంలోనే ఉంటాయి. క్రింద ఒకటి సృష్టించి, ఆపై దాని మెనూ నుండి పిన్ చేయండి, పేరు మార్చండి లేదా తొలగించండి.';

  @override
  String get firstRunCreateList => 'మీ మొదటి జాబితాను సృష్టించండి';

  @override
  String get firstRunSample => 'నమూనా జాబితాతో ప్రారంభించండి';

  @override
  String get sampleListName => 'కిరాణా';

  @override
  String get sampleItemMilk => 'పాలు';

  @override
  String get sampleItemEggs => 'గుడ్లు';

  @override
  String get sampleItemBread => 'బ్రెడ్';

  @override
  String get firstRunSkip => 'దాటవేయి';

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
  String get noResultsTitle => 'ఫలితాలు లేవు';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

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
  String get widgetSectionTitle => 'Home-screen widget';

  @override
  String get widgetSourceLabel => 'Widget shows';

  @override
  String get widgetSourceHint =>
      'The widget updates when Pandoo opens or your lists change.';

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
}
