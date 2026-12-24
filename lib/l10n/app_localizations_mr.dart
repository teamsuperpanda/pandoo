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
      other: '$count आयटम',
      one: '1 आयटम',
      zero: 'आयटम नाहीत',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'सेटिंग्ज';

  @override
  String get theme => 'थीम';

  @override
  String get toggleTheme => 'थीम बदला';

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
  String get nameCannotBeEmpty => 'नाव रिकामे असू शकत नाही';

  @override
  String get pin => 'पिन करा';

  @override
  String get unpin => 'पिन काढा';

  @override
  String get animateAddButton => 'अॅनिमेशन';

  @override
  String get hapticFeedback => 'हॅप्टिक अभिप्राय';

  @override
  String get searchItems => 'आयटम शोधा...';

  @override
  String completedItemLabel(Object title) {
    return 'पूर्ण: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'अपूर्ण: $title';
  }

  @override
  String get reorderList => 'यादीचा क्रम बदला';

  @override
  String get pinnedList => 'पिन केलेली यादी';

  @override
  String get moreOptions => 'अधिक पर्याय';

  @override
  String get pinnedBoundaryMessage =>
      'पिन केलेल्या याद्या सर्वात वर राहतात. पिन करण्यासाठी किंवा काढण्यासाठी मेनू वापरा.';

  @override
  String get about => 'परिचय';

  @override
  String versionLabel(Object version) {
    return 'आवृत्ती $version';
  }

  @override
  String get builtBy => 'Team Super Panda ने बनवले';

  @override
  String get privacy => 'गोपनीयता';

  @override
  String get privacyStatement =>
      'Pandoo सर्व काही तुमच्या डिव्हाइसवर ठेवते. कोणतेही खाते नाही, नेटवर्क विनंत्या नाहीत आणि टेलिमेट्री नाही. तुमचा डेटा कधीही डिव्हाइस सोडत नाही.';

  @override
  String get thirdPartyLicenses => 'तृतीय-पक्ष परवाने';

  @override
  String get sourceCode => 'स्त्रोत कोड';

  @override
  String get license => 'परवाना';

  @override
  String get mitLicense => 'MIT परवाना';

  @override
  String get settingsErrorTitle => 'सेटिंग जतन करता आली नाही';

  @override
  String get settingsErrorMessage => 'बदल परत केला गेला. पुन्हा प्रयत्न करा.';

  @override
  String get undo => 'पूर्ववत करा';

  @override
  String get itemDeleted => 'आयटम हटवला';

  @override
  String get completedItemsRemoved => 'पूर्ण झालेले आयटम हटवले';

  @override
  String get listDeleted => 'यादी हटवली';

  @override
  String get storageErrorTitle => 'जतन करता आले नाही';

  @override
  String get storageErrorMessage =>
      'बदल जतन करता आला नाही. पुन्हा प्रयत्न करा.';

  @override
  String get startupErrorTitle => 'स्थानिक स्टोरेज उघडता आले नाही';

  @override
  String get startupErrorMessage =>
      'तुमचा डेटा अजूनही या डिव्हाइसवर आहे. आधी पुन्हा प्रयत्न करा. प्रयत्न सतत अयशस्वी झाल्यास, शेवटचा उपाय म्हणून डायग्नोस्टिक्स कॉपी करा किंवा स्थानिक डेटा रीसेट करा.';

  @override
  String get retry => 'पुन्हा प्रयत्न करा';

  @override
  String get copyDiagnostics => 'डायग्नोस्टिक्स कॉपी करा';

  @override
  String get diagnosticsCopied => 'डायग्नोस्टिक्स कॉपी केले';

  @override
  String get resetLocalData => 'स्थानिक डेटा रीसेट करा';

  @override
  String get resetConfirmTitle => 'स्थानिक डेटा रीसेट करायचा?';

  @override
  String get resetConfirmMessage =>
      'हे या डिव्हाइसवरील प्रत्येक यादी आणि सेटिंग हटवते आणि पूर्ववत करता येणार नाही. डेटा परत मिळवण्यासाठी मदत हवी असल्यास आधी डायग्नोस्टिक्स कॉपी करा.';

  @override
  String get nameTooLong => 'नाव 80 अक्षरे किंवा त्यापेक्षा कमी असावे';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आयटम वाचता आले नाहीत',
      one: '1 आयटम वाचता आला नाही',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'संपूर्ण डेटा फाइल वाचता आली नाही';

  @override
  String get exportRawData => 'कच्चा डेटा निर्यात करा';

  @override
  String rawDataSaved(String path) {
    return 'कच्चा डेटा $path मध्ये जतन केला';
  }

  @override
  String get rawDataExportFailed =>
      'कच्चा डेटा जतन करता आला नाही. पुन्हा प्रयत्न करा.';

  @override
  String get deepLinkNotFoundTitle => 'लिंक उघडता आली नाही';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\" नावाची यादी नाही';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'तो आयटम आता \"$name\" मध्ये नाही';
  }

  @override
  String get deepLinkInvalid => 'ही Pandoo लिंक नाही';

  @override
  String get backup => 'बॅकअप';

  @override
  String get storageUsed => 'वापरलेले स्टोरेज';

  @override
  String get exportBackup => 'बॅकअप निर्यात करा';

  @override
  String get backupSavedTitle => 'बॅकअप जतन केला';

  @override
  String backupSavedMessage(Object path) {
    return '$path मध्ये जतन केले';
  }

  @override
  String get backupFailedMessage =>
      'बॅकअप लिहिता आला नाही. पुन्हा प्रयत्न करा.';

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
  String get allArchivedTitle => 'सर्व आयटम संग्रहित आहेत';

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
  String get onboardingTitle1 => 'Pandoo मध्ये आपले स्वागत आहे';

  @override
  String get onboardingBody1 =>
      'कार्यांच्या याद्यांसाठी मोफत आणि खाजगी अॅप. खाते नाही आणि क्लाउड नाही.';

  @override
  String get onboardingTitle2 => 'तुमच्या याद्या याच डिव्हाइसवर राहतात';

  @override
  String get onboardingBody2 =>
      'सर्व काही स्थानिकरित्या साठवले जाते. वाटेल तेव्हा बॅकअप निर्यात करा.';

  @override
  String get onboardingTitle3 => 'गोष्टी पटकन शोधा';

  @override
  String get onboardingBody3 =>
      'याद्या आणि टॅगने आयोजित करा. यादी वर ठेवण्यासाठी पिन करा.';

  @override
  String get onboardingNext => 'पुढील';

  @override
  String get onboardingStart => 'सुरू करा';

  @override
  String get onboardingSample => 'नमुना यादीसह प्रारंभ करा';

  @override
  String get onboardingSkip => 'वगळा';

  @override
  String get onboardingSwipeHint => 'अधिक पाहण्यासाठी स्वाइप करा';

  @override
  String get sampleListName => 'किराणा';

  @override
  String get sampleItemMilk => 'दूध';

  @override
  String get sampleItemEggs => 'अंडी';

  @override
  String get sampleItemBread => 'ब्रेड';

  @override
  String get sampleListAdded => 'नमुना यादी जोडली';

  @override
  String get emptyHomeTitle => 'अजून याद्या नाहीत';

  @override
  String get emptyHomeBody => 'सुरुवात करण्यासाठी एक यादी तयार करा.';

  @override
  String get emptyHomeCta => 'यादी तयार करा';

  @override
  String get emptyListTitle => 'अजून येथे काहीही नाही';

  @override
  String get emptyListCta => 'आयटम जोडा';

  @override
  String get noResultsTitle => 'कोणतेही निकाल नाहीत';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\" शी जुळणारे आयटम नाहीत';
  }

  @override
  String get clearSearch => 'शोध साफ करा';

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
  String get widgetSectionTitle => 'होम-स्क्रीन विजेट';

  @override
  String get widgetSourceLabel => 'विजेट दाखवते';

  @override
  String get widgetSourceHint =>
      'Pandoo उघडल्यावर किंवा तुमच्या याद्या बदलल्यावर विजेट अपडेट होते.';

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

  @override
  String get whatsNew => 'नवीन काय आहे';

  @override
  String get copyLink => 'लिंक कॉपी करा';

  @override
  String get linkCopied => 'लिंक कॉपी केली';

  @override
  String get linkCopyFailed => 'लिंक कॉपी करता आली नाही';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
