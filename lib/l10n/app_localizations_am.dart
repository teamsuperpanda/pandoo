// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Amharic (`am`).
class AppLocalizationsAm extends AppLocalizations {
  AppLocalizationsAm([String locale = 'am']) : super(locale);

  @override
  String get appTitle => 'ፓንዱ';

  @override
  String get renameList => 'ዝርዝሩን እንደገና ሰይም';

  @override
  String get listName => 'የዝርዝር ስም';

  @override
  String get cancel => 'ሰርዝ';

  @override
  String get rename => 'እንደገና ሰይም';

  @override
  String get delete => 'ሰርዝ';

  @override
  String get deleteList => 'ዝርዝሩን ሰርዝ';

  @override
  String deleteConfirmation(Object listTitle) {
    return '\"$listTitle\"ን መሰረዝ እንደሚፈልጉ እርግጠኛ ነዎት?';
  }

  @override
  String get cleanCompleted => 'የተጠናቀቁ ንጥሎችን አጽዳ';

  @override
  String get cleanConfirmation => 'ከዚህ ዝርዝር ሁሉንም የተጠናቀቁ ንጥሎችን ማስወገድ?';

  @override
  String get clean => 'አጽዳ';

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
  String get settings => 'ቅንብሮች';

  @override
  String get theme => 'ገጽታ';

  @override
  String get system => 'ሲስተም';

  @override
  String get light => 'ብርሃን';

  @override
  String get dark => 'ጨለማ';

  @override
  String get close => 'ዝጋ';

  @override
  String get listExists => 'ዝርዝሩ አስቀድሞ አለ';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' አስቀድሞ አለ';
  }

  @override
  String get addNewList => 'አዲስ ዝርዝር ጨምር...';

  @override
  String get addNewItem => 'አዲስ ንጥል ጨምር...';

  @override
  String get language => 'ቋንቋ';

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
  String get importBackup => 'ምትኬ አስገባ';

  @override
  String get importPreviewTitle => 'ምትኬ አስገባ';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'ይህ ምትኬ $lists ዝርዝሮች እና $items ንጥሎች አሉት።\n$newLists ዝርዝሮች አዲስ ናቸው እና $replacedLists አስቀድመው አሉ።\n$newItems ንጥሎች አዲስ ናቸው እና $replacedItems አስቀድመው አሉ።';
  }

  @override
  String get importReplaceHint =>
      'መተካት ሁሉንም አሁን ያሉ ዝርዝሮች ይሰርዛል። መጀመሪያ ምትኬ ይቀመጣል።';

  @override
  String get importMerge => 'አዋህድ';

  @override
  String get importReplace => 'ሁሉንም ተካ';

  @override
  String get importCompleteTitle => 'ማስገባት ተጠናቅቋል';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists ዝርዝሮች እና $items ንጥሎች ገብተዋል።';
  }

  @override
  String get importFailedTitle => 'ማስገባት አልተሳካም';

  @override
  String get importFailedMessage =>
      'ምትኬው ሊገባ አልቻለም። ዝርዝሮችዎ አልተቀየሩም። እንደገና ይሞክሩ።';

  @override
  String get importRestoreFailedMessage =>
      'ማስገባቱ አልተሳካም እና የቀድሞ ዝርዝሮችዎ ሊመለሱ አልቻሉም። ፓንዱ ከዚህ ማስገባት በፊት ያስቀመጠውን ምትኬ ያስገቡ።';

  @override
  String get exportCalendar => 'የቀን መቁጠሪያ ላክ';

  @override
  String get exportCsv => 'CSV ላክ';

  @override
  String get csvFailedMessage => 'ፋይሉ ሊጻፍ አልቻለም። እንደገና ይሞክሩ።';

  @override
  String get csvShareFailedMessage => 'ፋይሉን ማጋራት አልተቻለም። እንደገና ይሞክሩ።';

  @override
  String get encryptExport => 'ምትኬን ማመስጠር';

  @override
  String get encryptExportWarning =>
      'የጠፋ የይለፍ ሐረግ መመለስ የማይቻልበት መንገድ የለም። ከረሱት ምትኬው ሊከፈት አይችልም።';

  @override
  String get passphrase => 'የይለፍ ሐረግ';

  @override
  String get confirmPassphrase => 'የይለፍ ሐረግ አረጋግጥ';

  @override
  String get passphraseMismatch => 'የይለፍ ሐረጎቹ አይመሳሰሉም።';

  @override
  String get archive => 'መዝገብ';

  @override
  String get archiveEmpty => 'ምንም የተመዘገቡ ንጥሎች የሉም';

  @override
  String get restore => 'ወደነበረበት መልስ';

  @override
  String get permanentDelete => 'እስከመጨረሻ ሰርዝ';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\"ን እስከመጨረሻ መሰረዝ ይፈልጋሉ? ይህ መመለስ አይቻልም።';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed ከ$total ተጠናቋል';
  }

  @override
  String get firstRunHeadline => 'ወደ Pandoo እንኳን በደህና መጡ';

  @override
  String get firstRunBody =>
      'ዝርዝሮችዎ በዚህ መሣሪያ ላይ ይቆያሉ። ከታች አንዱን ይፍጠሩ፣ ከዚያ ከምናሌው ውስጥ ይሰኩት፣ ይሰይሙት ወይም ይሰርዙት።';

  @override
  String get firstRunCreateList => 'የመጀመሪያ ዝርዝርዎን ይፍጠሩ';

  @override
  String get firstRunSample => 'በናሙና ዝርዝር ይጀምሩ';

  @override
  String get sampleListName => 'የግዢ ዝርዝር';

  @override
  String get sampleItemMilk => 'ወተት';

  @override
  String get sampleItemEggs => 'እንቁላል';

  @override
  String get sampleItemBread => 'ዳቦ';

  @override
  String get firstRunSkip => 'ዝለል';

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
  String get noResultsTitle => 'ምንም ውጤት አልተገኘም';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'የመጨረሻ ቀን';

  @override
  String get dueTime => 'የመጨረሻ ሰዓት';

  @override
  String get clearDueDate => 'የመጨረሻ ቀን አጽዳ';

  @override
  String get sortByDueDate => 'በመጨረሻ ቀን ደርድር';

  @override
  String get showArchived => 'የተቀመጡ አሳይ';

  @override
  String get accentGreen => 'አረንጓዴ';

  @override
  String get accentBlue => 'ሰማያዊ';

  @override
  String get accentPurple => 'ወይን ጠጅ';

  @override
  String get accentOrange => 'ብርቱካናማ';

  @override
  String get priority => 'ቅድሚያ';

  @override
  String get priorityNone => 'የለም';

  @override
  String get priorityLow => 'ዝቅተኛ';

  @override
  String get priorityMedium => 'መካከለኛ';

  @override
  String get priorityHigh => 'ከፍተኛ';

  @override
  String get sortByPriority => 'በቅድሚያ ደረጃ አስተካክል';

  @override
  String get note => 'ማስታወሻ';

  @override
  String get searchIncludeNotes => 'በማስታወሻዎች ውስጥ ፈልግ';

  @override
  String get dragToReorder => 'ለመደርደር ይጎትቱ';

  @override
  String get tags => 'መለያዎች';

  @override
  String get addTagsHint => 'መለያዎችን በነጠላ ሰረዞች ለያዩ በመጨመር ያክሉ';

  @override
  String get noTagsYet => 'እስካሁን ምንም መለያ የለም';

  @override
  String get notificationPermissionTitle => 'የመጨረሻ ቀን ማስታወሻዎችን አብራ';

  @override
  String get notificationPermissionMessage =>
      'Pandoo የመጨረሻ ሰዓት ያለው ንጥል ሲደርስ ሊያስታውስዎት ይችላል። ማስታወሻዎች በዚህ መሣሪያ ላይ ይቆያሉ።';

  @override
  String get notificationPermissionAction => 'ማሳወቂያዎችን አብራ';

  @override
  String get agendaTitle => 'ዛሬ እና መጪ';

  @override
  String get todayTab => 'ዛሬ';

  @override
  String get upcomingTab => 'መጪ';

  @override
  String get nothingDueToday => 'ዛሬ ምንም የሚጠበቅ ነገር የለም';

  @override
  String get noUpcomingItems => 'ምንም መጪ እቃዎች የሉም';

  @override
  String get quickAddTitle => 'ፈጣን ጨምር';

  @override
  String get quickAddHint => 'ተግባር፣ ለምሳሌ ነገ 17:00';

  @override
  String get quickAddList => 'ዝርዝር';

  @override
  String get quickAddNoDate => 'ቀን የለም';

  @override
  String get quickAddSave => 'ጨምር';

  @override
  String get customizeList => 'ዝርዝሩን አብጅ';

  @override
  String get listIcon => 'አዶ';

  @override
  String get listColor => 'ቀለም';

  @override
  String get listDefault => 'ነባሪ';

  @override
  String get save => 'አስቀምጥ';

  @override
  String get addSubtask => 'ንዑስ ተግባር ጨምር';

  @override
  String get completeSubtasksTitle => 'ንዑስ ተግባራትን ይጨርሱ?';

  @override
  String get completeSubtasksAll => 'ንዑስ ተግባራትን ጨርስ';

  @override
  String get completeOnlyItem => 'ይህ ንጥል ብቻ';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ንዑስ ተግባራትም ይሰረዛሉ።',
      one: '1 ንዑስ ተግባርም ይሰረዛል።',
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
  String get repeat => 'ድገም';

  @override
  String get repeatEvery => 'በየ';

  @override
  String get repeatDaily => 'ዕለታዊ';

  @override
  String get repeatWeekly => 'ሳምንታዊ';

  @override
  String get repeatMonthly => 'ወርሃዊ';

  @override
  String get repeatYearly => 'ዓመታዊ';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'በየ $count ቀናት',
      one: 'በየቀኑ',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'በየ $count ሳምንታት',
      one: 'በየሳምንቱ',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'በየ $count ወራት',
      one: 'በየወሩ',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'በየ $count ዓመታት',
      one: 'በየዓመቱ',
    );
    return '$_temp0';
  }
}
