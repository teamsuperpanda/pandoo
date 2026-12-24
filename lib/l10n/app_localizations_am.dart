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
      other: '$count ንጥሎች',
      one: '1 ንጥል',
      zero: 'ምንም ንጥሎች የሉም',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'ቅንብሮች';

  @override
  String get theme => 'ገጽታ';

  @override
  String get toggleTheme => 'ገጽታን ቀይር';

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
  String get nameCannotBeEmpty => 'ስም ባዶ መሆን አይችልም';

  @override
  String get pin => 'ስክ';

  @override
  String get unpin => 'ንቀል';

  @override
  String get animateAddButton => 'አኒሜሽን';

  @override
  String get hapticFeedback => 'የንክኪ ምላሽ';

  @override
  String get searchItems => 'ንጥሎችን ፈልግ...';

  @override
  String completedItemLabel(Object title) {
    return 'ተጠናቅቋል: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'አልተጠናቀቀም: $title';
  }

  @override
  String get reorderList => 'ዝርዝሩን እንደገና አስተካክል';

  @override
  String get pinnedList => 'የተሰካ ዝርዝር';

  @override
  String get moreOptions => 'ተጨማሪ አማራጮች';

  @override
  String get pinnedBoundaryMessage =>
      'የተሰኩ ዝርዝሮች ከላይ ይቆያሉ። ለመስካት ወይም ለመንቀል ምናሌውን ይጠቀሙ።';

  @override
  String get about => 'ስለ አፕሊኬሽኑ';

  @override
  String versionLabel(Object version) {
    return 'ስሪት $version';
  }

  @override
  String get builtBy => 'የተሰራው በTeam Super Panda ነው';

  @override
  String get privacy => 'ግላዊነት';

  @override
  String get privacyStatement =>
      'Pandoo ሁሉንም ነገር በመሣሪያዎ ላይ ያከማቻል። መለያዎች፣ የኔትወርክ ጥያቄዎች እና ቴሌሜትሪ የሉም። ውሂብዎ ከመሣሪያው በጭራሽ አይወጣም።';

  @override
  String get thirdPartyLicenses => 'የሶስተኛ ወገን ፈቃዶች';

  @override
  String get sourceCode => 'ምንጭ ኮድ';

  @override
  String get license => 'ፈቃድ';

  @override
  String get mitLicense => 'MIT ፈቃድ';

  @override
  String get settingsErrorTitle => 'ቅንብሩን ማስቀመጥ አልተቻለም';

  @override
  String get settingsErrorMessage => 'ለውጡ ተቀልብሷል። እንደገና ይሞክሩ።';

  @override
  String get undo => 'ቀልብስ';

  @override
  String get itemDeleted => 'ንጥሉ ተሰርዟል';

  @override
  String get completedItemsRemoved => 'የተጠናቀቁ ንጥሎች ተወግደዋል';

  @override
  String get listDeleted => 'ዝርዝሩ ተሰርዟል';

  @override
  String get storageErrorTitle => 'ማስቀመጥ አልተቻለም';

  @override
  String get storageErrorMessage => 'ለውጡን ማስቀመጥ አልተቻለም። እንደገና ይሞክሩ።';

  @override
  String get startupErrorTitle => 'አካባቢያዊ ማከማቻ ሊከፈት አልቻለም';

  @override
  String get startupErrorMessage =>
      'ውሂብዎ አሁንም በዚህ መሣሪያ ላይ ነው። መጀመሪያ እንደገና ይሞክሩ። መድገም ተደጋግሞ ካልተሳካ፣ ምርመራውን ይቅዱ ወይም እንደ የመጨረሻ መፍትሄ አካባቢያዊ ውሂብን ዳግም ያስጀምሩ።';

  @override
  String get retry => 'እንደገና ሞክር';

  @override
  String get copyDiagnostics => 'ምርመራ ቅዳ';

  @override
  String get diagnosticsCopied => 'ምርመራ ተቀድቷል';

  @override
  String get resetLocalData => 'አካባቢያዊ ውሂብ ዳግም አስጀምር';

  @override
  String get resetConfirmTitle => 'አካባቢያዊ ውሂብን ዳግም ማስጀመር?';

  @override
  String get resetConfirmMessage =>
      'ይህ በዚህ መሣሪያ ላይ ያሉትን ሁሉንም ዝርዝሮች እና ቅንብሮች ይሰርዛል እና መመለስ አይቻልም። ውሂቡን ለመመለስ እርዳታ ከፈለጉ መጀመሪያ ምርመራውን ይቅዱ።';

  @override
  String get nameTooLong => 'ስሙ 80 ቁምፊ ወይም ከዚያ በታች መሆን አለበት';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ንጥሎች ሊነበቡ አልቻሉም',
      one: '1 ንጥል ሊነበብ አልቻለም',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'መላው የውሂብ ፋይል ሊነበብ አልቻለም';

  @override
  String get exportRawData => 'ጥሬ ውሂብ ላክ';

  @override
  String rawDataSaved(String path) {
    return 'ጥሬ ውሂብ ወደ $path ተቀምጧል';
  }

  @override
  String get rawDataExportFailed => 'ጥሬ ውሂቡን ማስቀመጥ አልተቻለም። እንደገና ይሞክሩ።';

  @override
  String get deepLinkNotFoundTitle => 'አገናኙን መክፈት አልተቻለም';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\" የሚባል ዝርዝር የለም';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'ይህ ንጥል ከእንግዲህ በ\"$name\" ውስጥ የለም';
  }

  @override
  String get deepLinkInvalid => 'ይህ የPandoo አገናኝ አይደለም';

  @override
  String get backup => 'ምትኬ';

  @override
  String get storageUsed => 'የተጠቀመ ማከማቻ';

  @override
  String get exportBackup => 'ምትኬ ላክ';

  @override
  String get backupSavedTitle => 'ምትኬ ተቀምጧል';

  @override
  String backupSavedMessage(Object path) {
    return 'ወደ $path ተቀምጧል';
  }

  @override
  String get backupFailedMessage => 'ምትኬው ሊጻፍ አልቻለም። እንደገና ይሞክሩ።';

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
  String get allArchivedTitle => 'ሁሉም ንጥሎች ተመዝግበዋል';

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
  String get onboardingTitle1 => 'ወደ Pandoo እንኳን በደህና መጡ';

  @override
  String get onboardingBody1 =>
      'ነጻ፣ የግል የመሥሪያ ዝርዝር መተግበሪያ። ምንም መለያ እና ምንም ደመና የለም።';

  @override
  String get onboardingTitle2 => 'ዝርዝሮችዎ በዚህ መሣሪያ ላይ ይቆያሉ';

  @override
  String get onboardingBody2 => 'ሁሉም ነገር በአካባቢው ተቀምጧል። በማንኛውም ጊዜ ምትኬ ላክ።';

  @override
  String get onboardingTitle3 => 'ነገሮችን በፍጥነት ያግኙ';

  @override
  String get onboardingBody3 => 'በዝርዝሮች እና መለያዎች ያደራጁ። አንድ ዝርዝር ከላይ እንዲቆይ ስኩት።';

  @override
  String get onboardingNext => 'ቀጣይ';

  @override
  String get onboardingStart => 'ይጀምሩ';

  @override
  String get onboardingSample => 'በናሙና ዝርዝር ይጀምሩ';

  @override
  String get onboardingSkip => 'ዝለል';

  @override
  String get onboardingSwipeHint => 'ተጨማሪ ለማየት ያንሸራትቱ';

  @override
  String get sampleListName => 'የግዢ ዝርዝር';

  @override
  String get sampleItemMilk => 'ወተት';

  @override
  String get sampleItemEggs => 'እንቁላል';

  @override
  String get sampleItemBread => 'ዳቦ';

  @override
  String get sampleListAdded => 'የናሙና ዝርዝር ተጨምሯል';

  @override
  String get emptyHomeTitle => 'እስካሁን ምንም ዝርዝር የለም';

  @override
  String get emptyHomeBody => 'ለመጀመር አንድ ዝርዝር ይፍጠሩ።';

  @override
  String get emptyHomeCta => 'ዝርዝር ፍጠር';

  @override
  String get emptyListTitle => 'እስካሁን እዚህ ምንም ነገር የለም';

  @override
  String get emptyListCta => 'ንጥል ጨምር';

  @override
  String get noResultsTitle => 'ምንም ውጤት አልተገኘም';

  @override
  String noResultsMessage(Object query) {
    return 'ከ\"$query\" ጋር የሚመሳሰል ንጥል የለም';
  }

  @override
  String get clearSearch => 'ፍለጋን አጽዳ';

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
  String get widgetSectionTitle => 'የመነሻ ስክሪን ዊጄት';

  @override
  String get widgetSourceLabel => 'ዊጄቱ የሚያሳየው';

  @override
  String get widgetSourceHint => 'ዊጄቱ Pandoo ሲከፈት ወይም ዝርዝሮችዎ ሲቀየሩ ይዘምናል።';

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

  @override
  String get whatsNew => 'ምን አዲስ ነው';

  @override
  String get copyLink => 'አገናኝ ቅዳ';

  @override
  String get linkCopied => 'አገናኙ ተቀድቷል';

  @override
  String get linkCopyFailed => 'አገናኙን መቅዳት አልተቻለም';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
