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
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get theme => 'थीम';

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
  String get firstRunHeadline => 'Pandoo में आपका स्वागत है';

  @override
  String get firstRunBody =>
      'आपकी सूचियाँ इसी डिवाइस पर रहती हैं। नीचे एक बनाएं, फिर उसके मेनू से पिन करें, नाम बदलें या हटाएं।';

  @override
  String get firstRunCreateList => 'अपनी पहली सूची बनाएं';

  @override
  String get firstRunSample => 'नमूना सूची से शुरू करें';

  @override
  String get sampleListName => 'किराना';

  @override
  String get sampleItemMilk => 'दूध';

  @override
  String get sampleItemEggs => 'अंडे';

  @override
  String get sampleItemBread => 'ब्रेड';

  @override
  String get firstRunSkip => 'छोड़ें';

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
  String get noResultsTitle => 'कोई परिणाम नहीं';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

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
  String get widgetSectionTitle => 'Home-screen widget';

  @override
  String get widgetSourceLabel => 'Widget shows';

  @override
  String get widgetSourceHint =>
      'The widget updates when Pandoo opens or your lists change.';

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
}
