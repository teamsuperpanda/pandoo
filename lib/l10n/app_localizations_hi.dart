// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'पांडू';

  @override
  String get renameList => 'सूची का नाम बदलें';

  @override
  String get listName => 'सूची का नाम';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get rename => 'नाम बदलें';

  @override
  String get delete => 'हटाएं';

  @override
  String get deleteList => 'सूची हटाएं';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'क्या आप वाकई \"$listTitle\" को हटाना चाहते हैं?';
  }

  @override
  String get cleanCompleted => 'पूर्ण आइटम साफ़ करें';

  @override
  String get cleanConfirmation => 'इस सूची से सभी पूर्ण आइटम हटाएं?';

  @override
  String get clean => 'साफ़ करें';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '1 आइटम',
      zero: 'कोई आइटम नहीं',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get theme => 'थीम';

  @override
  String get toggleTheme => 'थीम बदलें';

  @override
  String get system => 'सिस्टम';

  @override
  String get light => 'हल्का';

  @override
  String get dark => 'गहरा';

  @override
  String get close => 'बंद करें';

  @override
  String get listExists => 'सूची पहले से मौजूद है';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' पहले से मौजूद है';
  }

  @override
  String get addNewList => 'नई सूची जोड़ें...';

  @override
  String get addNewItem => 'नया आइटम जोड़ें...';

  @override
  String get language => 'भाषा';

  @override
  String get nameCannotBeEmpty => 'नाम खाली नहीं हो सकता';

  @override
  String get pin => 'पिन करें';

  @override
  String get unpin => 'पिन हटाएं';

  @override
  String get animateAddButton => 'एनिमेशन';

  @override
  String get hapticFeedback => 'हैप्टिक प्रतिक्रिया';

  @override
  String get searchItems => 'आइटम खोजें...';

  @override
  String completedItemLabel(Object title) {
    return 'पूर्ण: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'अपूर्ण: $title';
  }

  @override
  String get reorderList => 'सूची का क्रम बदलें';

  @override
  String get pinnedList => 'पिन की गई सूची';

  @override
  String get moreOptions => 'अधिक विकल्प';

  @override
  String get pinnedBoundaryMessage =>
      'पिन की गई सूचियाँ सबसे ऊपर रहती हैं। पिन करने या हटाने के लिए मेनू का उपयोग करें।';

  @override
  String get about => 'परिचय';

  @override
  String versionLabel(Object version) {
    return 'संस्करण $version';
  }

  @override
  String get builtBy => 'Team Super Panda द्वारा निर्मित';

  @override
  String get privacy => 'गोपनीयता';

  @override
  String get privacyStatement =>
      'Pandoo सब कुछ आपके डिवाइस पर संग्रहीत करता है। कोई खाता नहीं, कोई नेटवर्क अनुरोध नहीं और कोई टेलीमेट्री नहीं। आपका डेटा कभी डिवाइस छोड़कर नहीं जाता।';

  @override
  String get thirdPartyLicenses => 'तृतीय-पक्ष लाइसेंस';

  @override
  String get sourceCode => 'स्रोत कोड';

  @override
  String get license => 'लाइसेंस';

  @override
  String get mitLicense => 'MIT लाइसेंस';

  @override
  String get settingsErrorTitle => 'सेटिंग सहेजी नहीं जा सकी';

  @override
  String get settingsErrorMessage =>
      'बदलाव वापस कर दिया गया। फिर से प्रयास करें।';

  @override
  String get undo => 'पूर्ववत करें';

  @override
  String get itemDeleted => 'आइटम हटाया गया';

  @override
  String get completedItemsRemoved => 'पूर्ण आइटम हटा दिए गए';

  @override
  String get listDeleted => 'सूची हटाई गई';

  @override
  String get storageErrorTitle => 'सहेजा नहीं जा सका';

  @override
  String get storageErrorMessage =>
      'बदलाव सहेजा नहीं जा सका। फिर से प्रयास करें।';

  @override
  String get startupErrorTitle => 'स्थानीय संग्रहण नहीं खोला जा सका';

  @override
  String get startupErrorMessage =>
      'आपका डेटा अभी भी इस डिवाइस पर है। पहले फिर से प्रयास करें। अगर बार-बार प्रयास विफल हो, तो अंतिम उपाय के रूप में डायग्नोस्टिक्स कॉपी करें या स्थानीय डेटा रीसेट करें।';

  @override
  String get retry => 'फिर से प्रयास करें';

  @override
  String get copyDiagnostics => 'डायग्नोस्टिक्स कॉपी करें';

  @override
  String get diagnosticsCopied => 'डायग्नोस्टिक्स कॉपी किए गए';

  @override
  String get resetLocalData => 'स्थानीय डेटा रीसेट करें';

  @override
  String get resetConfirmTitle => 'स्थानीय डेटा रीसेट करें?';

  @override
  String get resetConfirmMessage =>
      'इससे इस डिवाइस की हर सूची और सेटिंग हट जाएगी और इसे पूर्ववत नहीं किया जा सकता। अगर आप डेटा वापस पाने में मदद चाहते हैं, तो पहले डायग्नोस्टिक्स कॉपी करें।';

  @override
  String get nameTooLong => 'नाम 80 अक्षर या उससे कम होना चाहिए';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम पढ़े नहीं जा सके',
      one: '1 आइटम पढ़ा नहीं जा सका',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'पूरी डेटा फ़ाइल पढ़ी नहीं जा सकी';

  @override
  String get exportRawData => 'कच्चा डेटा निर्यात करें';

  @override
  String rawDataSaved(String path) {
    return 'कच्चा डेटा $path में सहेजा गया';
  }

  @override
  String get rawDataExportFailed =>
      'कच्चा डेटा सहेजा नहीं जा सका। फिर से प्रयास करें।';

  @override
  String get deepLinkNotFoundTitle => 'लिंक नहीं खोला जा सका';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\" नाम की कोई सूची नहीं';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'वह आइटम अब \"$name\" में नहीं है';
  }

  @override
  String get deepLinkInvalid => 'यह Pandoo लिंक नहीं है';

  @override
  String get backup => 'बैकअप';

  @override
  String get storageUsed => 'उपयोग किया गया स्टोरेज';

  @override
  String get exportBackup => 'बैकअप निर्यात करें';

  @override
  String get backupSavedTitle => 'बैकअप सहेजा गया';

  @override
  String backupSavedMessage(Object path) {
    return '$path में सहेजा गया';
  }

  @override
  String get backupFailedMessage =>
      'बैकअप लिखा नहीं जा सका। फिर से प्रयास करें।';

  @override
  String get importBackup => 'बैकअप आयात करें';

  @override
  String get importPreviewTitle => 'बैकअप आयात करें';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'इस बैकअप में $lists सूचियाँ और $items आइटम हैं।\n$newLists सूचियाँ नई हैं और $replacedLists पहले से मौजूद हैं।\n$newItems आइटम नए हैं और $replacedItems पहले से मौजूद हैं।';
  }

  @override
  String get importReplaceHint =>
      'बदलने पर सभी मौजूदा सूचियाँ हट जाती हैं। पहले एक बैकअप सहेजा जाता है।';

  @override
  String get importMerge => 'मिलाएँ';

  @override
  String get importReplace => 'सभी बदलें';

  @override
  String get importCompleteTitle => 'आयात पूर्ण';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists सूचियाँ और $items आइटम आयात किए गए।';
  }

  @override
  String get importFailedTitle => 'आयात विफल';

  @override
  String get importFailedMessage =>
      'बैकअप आयात नहीं हो सका। आपकी सूचियाँ नहीं बदली गईं। फिर से प्रयास करें।';

  @override
  String get importRestoreFailedMessage =>
      'आयात विफल रहा और आपकी पिछली सूचियाँ पुनर्स्थापित नहीं हो सकीं। इस आयात से पहले Pandoo द्वारा सहेजा गया बैकअप आयात करें।';

  @override
  String get exportCalendar => 'कैलेंडर निर्यात करें';

  @override
  String get exportCsv => 'CSV निर्यात करें';

  @override
  String get csvFailedMessage => 'फ़ाइल लिखी नहीं जा सकी। फिर से प्रयास करें।';

  @override
  String get csvShareFailedMessage =>
      'फ़ाइल साझा नहीं की जा सकी। फिर से प्रयास करें।';

  @override
  String get encryptExport => 'बैकअप एन्क्रिप्ट करें';

  @override
  String get encryptExportWarning =>
      'खोया हुआ पासफ़्रेज़ वापस पाने का कोई तरीका नहीं है। अगर आप इसे भूल जाते हैं, तो बैकअप नहीं खुल सकेगा।';

  @override
  String get passphrase => 'पासफ़्रेज़';

  @override
  String get confirmPassphrase => 'पासफ़्रेज़ की पुष्टि करें';

  @override
  String get passphraseMismatch => 'पासफ़्रेज़ मेल नहीं खाते।';

  @override
  String get archive => 'संग्रह';

  @override
  String get archiveEmpty => 'कोई संग्रहीत आइटम नहीं';

  @override
  String get allArchivedTitle => 'सभी आइटम संग्रहीत हैं';

  @override
  String get restore => 'पुनर्स्थापित करें';

  @override
  String get permanentDelete => 'स्थायी रूप से हटाएं';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" को स्थायी रूप से हटाएं? इसे पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String listProgress(int completed, int total) {
    return '$total में से $completed पूर्ण';
  }

  @override
  String get onboardingTitle1 => 'Pandoo में आपका स्वागत है';

  @override
  String get onboardingBody1 =>
      'कार्यों की सूचियों के लिए मुफ़्त और निजी ऐप। कोई खाता नहीं और कोई क्लाउड नहीं।';

  @override
  String get onboardingTitle2 => 'आपकी सूचियाँ इसी डिवाइस पर रहती हैं';

  @override
  String get onboardingBody2 =>
      'सब कुछ स्थानीय रूप से संग्रहीत होता है। जब चाहें बैकअप निर्यात करें।';

  @override
  String get onboardingTitle3 => 'चीज़ें जल्दी खोजें';

  @override
  String get onboardingBody3 =>
      'सूचियों और टैग से व्यवस्थित करें। सूची को ऊपर रखने के लिए पिन करें।';

  @override
  String get onboardingNext => 'आगे';

  @override
  String get onboardingStart => 'शुरू करें';

  @override
  String get onboardingSample => 'नमूना सूची से शुरू करें';

  @override
  String get onboardingSkip => 'छोड़ें';

  @override
  String get onboardingSwipeHint => 'और देखने के लिए स्वाइप करें';

  @override
  String get sampleListName => 'किराना';

  @override
  String get sampleItemMilk => 'दूध';

  @override
  String get sampleItemEggs => 'अंडे';

  @override
  String get sampleItemBread => 'ब्रेड';

  @override
  String get sampleListAdded => 'नमूना सूची जोड़ी गई';

  @override
  String get emptyHomeTitle => 'अभी कोई सूची नहीं';

  @override
  String get emptyHomeBody => 'शुरू करने के लिए एक सूची बनाएं।';

  @override
  String get emptyHomeCta => 'सूची बनाएं';

  @override
  String get emptyListTitle => 'अभी यहाँ कुछ नहीं';

  @override
  String get emptyListCta => 'आइटम जोड़ें';

  @override
  String get noResultsTitle => 'कोई परिणाम नहीं';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\" से मेल खाता कोई आइटम नहीं';
  }

  @override
  String get clearSearch => 'खोज साफ़ करें';

  @override
  String get dueDate => 'नियत तारीख';

  @override
  String get dueTime => 'नियत समय';

  @override
  String get clearDueDate => 'नियत तारीख हटाएं';

  @override
  String get sortByDueDate => 'नियत तारीख के अनुसार क्रमबद्ध करें';

  @override
  String get showArchived => 'संग्रहीत दिखाएं';

  @override
  String get accentGreen => 'हरा';

  @override
  String get accentBlue => 'नीला';

  @override
  String get accentPurple => 'बैंगनी';

  @override
  String get accentOrange => 'नारंगी';

  @override
  String get priority => 'प्राथमिकता';

  @override
  String get priorityNone => 'कोई नहीं';

  @override
  String get priorityLow => 'निम्न';

  @override
  String get priorityMedium => 'मध्यम';

  @override
  String get priorityHigh => 'उच्च';

  @override
  String get sortByPriority => 'प्राथमिकता के अनुसार क्रमबद्ध करें';

  @override
  String get note => 'नोट';

  @override
  String get searchIncludeNotes => 'नोट में खोजें';

  @override
  String get dragToReorder => 'क्रम बदलने के लिए खींचें';

  @override
  String get tags => 'टैग';

  @override
  String get addTagsHint => 'कॉमा से अलग करके टैग जोड़ें';

  @override
  String get noTagsYet => 'अभी कोई टैग नहीं';

  @override
  String get notificationPermissionTitle => 'देय तिथि अनुस्मारक चालू करें';

  @override
  String get notificationPermissionMessage =>
      'जब समय वाले किसी आइटम का समय आए तो Pandoo आपको याद दिला सकता है। अनुस्मारक इस डिवाइस पर ही रहते हैं।';

  @override
  String get notificationPermissionAction => 'सूचनाएँ चालू करें';

  @override
  String get agendaTitle => 'आज और आगामी';

  @override
  String get todayTab => 'आज';

  @override
  String get upcomingTab => 'आगामी';

  @override
  String get nothingDueToday => 'आज कुछ भी बाकी नहीं';

  @override
  String get noUpcomingItems => 'कोई आगामी आइटम नहीं';

  @override
  String get quickAddTitle => 'त्वरित जोड़ें';

  @override
  String get quickAddHint => 'कार्य, जैसे कल 17:00';

  @override
  String get quickAddList => 'सूची';

  @override
  String get quickAddNoDate => 'कोई तारीख नहीं';

  @override
  String get quickAddSave => 'जोड़ें';

  @override
  String get customizeList => 'सूची अनुकूलित करें';

  @override
  String get listIcon => 'आइकन';

  @override
  String get listColor => 'रंग';

  @override
  String get listDefault => 'डिफ़ॉल्ट';

  @override
  String get save => 'सहेजें';

  @override
  String get addSubtask => 'उप-कार्य जोड़ें';

  @override
  String get completeSubtasksTitle => 'उप-कार्य पूरे करें?';

  @override
  String get completeSubtasksAll => 'उप-कार्य पूरे करें';

  @override
  String get completeOnlyItem => 'केवल यह आइटम';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count उप-कार्य भी हटा दिए जाएंगे।',
      one: '1 उप-कार्य भी हटा दिया जाएगा।',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'होम-स्क्रीन विजेट';

  @override
  String get widgetSourceLabel => 'विजेट दिखाता है';

  @override
  String get widgetSourceHint =>
      'जब Pandoo खुलता है या आपकी सूचियाँ बदलती हैं, तब विजेट अपडेट होता है।';

  @override
  String get repeat => 'दोहराएं';

  @override
  String get repeatEvery => 'हर';

  @override
  String get repeatDaily => 'दैनिक';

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
      other: 'हर $count दिन',
      one: 'हर दिन',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हर $count सप्ताह',
      one: 'हर सप्ताह',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हर $count महीने',
      one: 'हर महीने',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हर $count साल',
      one: 'हर साल',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'नया क्या है';

  @override
  String get copyLink => 'लिंक कॉपी करें';

  @override
  String get linkCopied => 'लिंक कॉपी किया गया';

  @override
  String get linkCopyFailed => 'लिंक कॉपी नहीं किया जा सका';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
