// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get appTitle => 'पांडू';

  @override
  String get renameList => 'यादीचे नाव बदला';

  @override
  String get listName => 'यादीचे नाव';

  @override
  String get cancel => 'रद्द करा';

  @override
  String get rename => 'नाव बदला';

  @override
  String get delete => 'हटवा';

  @override
  String get deleteList => 'यादी हटवा';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'तुम्हाला खात्री आहे की \"$listTitle\" हटवायचे आहे?';
  }

  @override
  String get cleanCompleted => 'पूर्ण झालेल्या आयटम्स साफ करा';

  @override
  String get cleanConfirmation =>
      'या यादीतून सर्व पूर्ण झालेले आयटम्स काढून टाकायचे?';

  @override
  String get clean => 'साफ करा';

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
  String get settings => 'सेटिंग्ज';

  @override
  String get theme => 'थीम';

  @override
  String get system => 'सिस्टम';

  @override
  String get light => 'प्रकाश';

  @override
  String get dark => 'गडद';

  @override
  String get close => 'बंद करा';

  @override
  String get listExists => 'यादी आधीच अस्तित्वात आहे';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' आधीच अस्तित्वात आहे';
  }

  @override
  String get addNewList => 'नवीन यादी जोडा...';

  @override
  String get addNewItem => 'नवीन आयटम जोडा...';

  @override
  String get language => 'भाषा';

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
  String get importBackup => 'बॅकअप आयात करा';

  @override
  String get importPreviewTitle => 'बॅकअप आयात करा';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'या बॅकअपमध्ये $lists याद्या आणि $items आयटम आहेत.\n$newLists याद्या नवीन आहेत आणि $replacedLists आधीपासून आहेत.\n$newItems आयटम नवीन आहेत आणि $replacedItems आधीपासून आहेत.';
  }

  @override
  String get importReplaceHint =>
      'बदलल्यास सर्व सध्याच्या याद्या हटवल्या जातील. आधी बॅकअप जतन केला जातो.';

  @override
  String get importMerge => 'विलीन करा';

  @override
  String get importReplace => 'सर्व बदला';

  @override
  String get importCompleteTitle => 'आयात पूर्ण';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists याद्या आणि $items आयटम आयात केले.';
  }

  @override
  String get importFailedTitle => 'आयात अयशस्वी';

  @override
  String get importFailedMessage =>
      'बॅकअप आयात करता आला नाही. तुमच्या याद्या बदलल्या नाहीत. पुन्हा प्रयत्न करा.';

  @override
  String get importRestoreFailedMessage =>
      'आयात अयशस्वी झाले आणि तुमच्या आधीच्या याद्या पुनर्संचयित करता आल्या नाहीत. या आयातीपूर्वी Pandoo ने जतन केलेला बॅकअप आयात करा.';

  @override
  String get exportCalendar => 'कॅलेंडर निर्यात करा';

  @override
  String get exportCsv => 'CSV निर्यात करा';

  @override
  String get csvFailedMessage => 'फाइल लिहिता आली नाही. पुन्हा प्रयत्न करा.';

  @override
  String get csvShareFailedMessage =>
      'फाइल शेअर करता आली नाही. पुन्हा प्रयत्न करा.';

  @override
  String get encryptExport => 'बॅकअप एन्क्रिप्ट करा';

  @override
  String get encryptExportWarning =>
      'हरवलेला पासफ्रेज पुनर्प्राप्त करण्याचा कोणताही मार्ग नाही. तुम्ही तो विसरल्यास, बॅकअप उघडता येणार नाही.';

  @override
  String get passphrase => 'पासफ्रेज';

  @override
  String get confirmPassphrase => 'पासफ्रेजची पुष्टी करा';

  @override
  String get passphraseMismatch => 'पासफ्रेज जुळत नाहीत.';

  @override
  String get archive => 'संग्रह';

  @override
  String get archiveEmpty => 'संग्रहित आयटम नाहीत';

  @override
  String get restore => 'पुनर्संचयित करा';

  @override
  String get permanentDelete => 'कायमचे हटवा';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" कायमचे हटवायचे? हे पूर्ववत करता येणार नाही.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$total पैकी $completed पूर्ण';
  }

  @override
  String get firstRunHeadline => 'Pandoo मध्ये आपले स्वागत आहे';

  @override
  String get firstRunBody =>
      'तुमच्या याद्या याच डिव्हाइसवर राहतात. खाली एक तयार करा, नंतर तिच्या मेनूमधून पिन करा, नाव बदला किंवा हटवा.';

  @override
  String get firstRunCreateList => 'पहिली यादी तयार करा';

  @override
  String get firstRunSample => 'नमुना यादीसह प्रारंभ करा';

  @override
  String get sampleListName => 'किराणा';

  @override
  String get sampleItemMilk => 'दूध';

  @override
  String get sampleItemEggs => 'अंडी';

  @override
  String get sampleItemBread => 'ब्रेड';

  @override
  String get firstRunSkip => 'वगळा';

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
  String get noResultsTitle => 'कोणतेही निकाल नाहीत';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'देय तारीख';

  @override
  String get dueTime => 'देय वेळ';

  @override
  String get clearDueDate => 'देय तारीख साफ करा';

  @override
  String get sortByDueDate => 'देय तारखेनुसार क्रमवारी लावा';

  @override
  String get showArchived => 'संग्रहित दाखवा';

  @override
  String get accentGreen => 'हिरवा';

  @override
  String get accentBlue => 'निळा';

  @override
  String get accentPurple => 'जांभळा';

  @override
  String get accentOrange => 'नारिंगी';

  @override
  String get priority => 'प्राधान्य';

  @override
  String get priorityNone => 'काहीही नाही';

  @override
  String get priorityLow => 'कमी';

  @override
  String get priorityMedium => 'मध्यम';

  @override
  String get priorityHigh => 'उच्च';

  @override
  String get sortByPriority => 'प्राधान्यानुसार क्रमवारी लावा';

  @override
  String get note => 'टीप';

  @override
  String get searchIncludeNotes => 'टिपांमध्ये शोधा';

  @override
  String get dragToReorder => 'क्रम बदलण्यासाठी ओढा';

  @override
  String get tags => 'टॅग';

  @override
  String get addTagsHint => 'स्वल्पविरामांनी वेगळे करून टॅग जोडा';

  @override
  String get noTagsYet => 'अजून टॅग नाहीत';

  @override
  String get notificationPermissionTitle =>
      'देय तारखेच्या स्मरणपत्रांची सुरुवात करा';

  @override
  String get notificationPermissionMessage =>
      'वेळ असलेल्या आयटमची वेळ आल्यावर Pandoo तुम्हाला आठवण करून देऊ शकते. स्मरणपत्रे याच डिव्हाइसवर राहतात.';

  @override
  String get notificationPermissionAction => 'सूचना सुरू करा';

  @override
  String get agendaTitle => 'आज आणि आगामी';

  @override
  String get todayTab => 'आज';

  @override
  String get upcomingTab => 'आगामी';

  @override
  String get nothingDueToday => 'आज काहीही बाकी नाही';

  @override
  String get noUpcomingItems => 'कोणतेही आगामी आयटम नाहीत';

  @override
  String get quickAddTitle => 'जलद जोडा';

  @override
  String get quickAddHint => 'कार्य, उदा. उद्या 17:00';

  @override
  String get quickAddList => 'यादी';

  @override
  String get quickAddNoDate => 'तारीख नाही';

  @override
  String get quickAddSave => 'जोडा';

  @override
  String get customizeList => 'यादी सानुकूलित करा';

  @override
  String get listIcon => 'चिन्ह';

  @override
  String get listColor => 'रंग';

  @override
  String get listDefault => 'डीफॉल्ट';

  @override
  String get save => 'जतन करा';

  @override
  String get addSubtask => 'उपकार्य जोडा';

  @override
  String get completeSubtasksTitle => 'उपकार्य पूर्ण करायचे?';

  @override
  String get completeSubtasksAll => 'उपकार्य पूर्ण करा';

  @override
  String get completeOnlyItem => 'फक्त हा आयटम';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count उपकार्य देखील हटवले जातील.',
      one: '1 उपकार्य देखील हटवले जाईल.',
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
  String get repeat => 'पुनरावृत्ती';

  @override
  String get repeatEvery => 'दर';

  @override
  String get repeatDaily => 'दररोज';

  @override
  String get repeatWeekly => 'साप्ताहिक';

  @override
  String get repeatMonthly => 'मासिक';

  @override
  String get repeatYearly => 'वार्षिक';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दर $count दिवसांनी',
      one: 'दररोज',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दर $count आठवड्यांनी',
      one: 'दर आठवड्याला',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दर $count महिन्यांनी',
      one: 'दर महिन्याला',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दर $count वर्षांनी',
      one: 'दर वर्षी',
    );
    return '$_temp0';
  }
}
