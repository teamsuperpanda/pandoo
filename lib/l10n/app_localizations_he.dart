// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appTitle => 'פנדו';

  @override
  String get renameList => 'שנה שם רשימה';

  @override
  String get listName => 'שם הרשימה';

  @override
  String get cancel => 'ביטול';

  @override
  String get rename => 'שנה שם';

  @override
  String get delete => 'מחק';

  @override
  String get deleteList => 'מחק רשימה';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'האם אתה בטוח שברצונך למחוק את \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'נקה פריטים שהושלמו';

  @override
  String get cleanConfirmation => 'להסיר את כל הפריטים שהושלמו מרשימה זו?';

  @override
  String get clean => 'נקה';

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
  String get settings => 'הגדרות';

  @override
  String get theme => 'ערכת נושא';

  @override
  String get system => 'מערכת';

  @override
  String get light => 'בהיר';

  @override
  String get dark => 'כהה';

  @override
  String get close => 'סגור';

  @override
  String get listExists => 'הרשימה כבר קיימת';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' כבר קיים';
  }

  @override
  String get addNewList => 'הוסף רשימה חדשה...';

  @override
  String get addNewItem => 'הוסף פריט חדש...';

  @override
  String get language => 'שפה';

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
  String get importBackup => 'ייבא גיבוי';

  @override
  String get importPreviewTitle => 'ייבא גיבוי';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'לגיבוי הזה יש $lists רשימות ו־$items פריטים.\n$newLists רשימות חדשות ו־$replacedLists כבר קיימות.\n$newItems פריטים חדשים ו־$replacedItems כבר קיימים.';
  }

  @override
  String get importReplaceHint =>
      'החלפה מוחקת את כל הרשימות הנוכחיות. קודם נשמר גיבוי.';

  @override
  String get importMerge => 'מזג';

  @override
  String get importReplace => 'החלף הכול';

  @override
  String get importCompleteTitle => 'הייבוא הושלם';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'יובאו $lists רשימות ו־$items פריטים.';
  }

  @override
  String get importFailedTitle => 'הייבוא נכשל';

  @override
  String get importFailedMessage =>
      'לא ניתן היה לייבא את הגיבוי. הרשימות שלך לא שונו. נסה שוב.';

  @override
  String get importRestoreFailedMessage =>
      'הייבוא נכשל ולא ניתן היה לשחזר את הרשימות הקודמות. ייבא את הגיבוי שפנדו שמר לפני הייבוא הזה.';

  @override
  String get exportCalendar => 'ייצוא יומן';

  @override
  String get exportCsv => 'ייצוא CSV';

  @override
  String get csvFailedMessage => 'לא ניתן היה לכתוב את הקובץ. נסה שוב.';

  @override
  String get csvShareFailedMessage => 'לא ניתן היה לשתף את הקובץ. נסה שוב.';

  @override
  String get encryptExport => 'הצפנת גיבוי';

  @override
  String get encryptExportWarning =>
      'אין דרך לשחזר מילות סיסמה שאבדו. אם תשכחו אותן, לא ניתן יהיה לפתוח את הגיבוי.';

  @override
  String get passphrase => 'מילות סיסמה';

  @override
  String get confirmPassphrase => 'אימות מילות הסיסמה';

  @override
  String get passphraseMismatch => 'מילות הסיסמה אינן תואמות.';

  @override
  String get archive => 'ארכיון';

  @override
  String get archiveEmpty => 'אין פריטים בארכיון';

  @override
  String get restore => 'שחזר';

  @override
  String get permanentDelete => 'מחיקה לצמיתות';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'למחוק את \"$listTitle\" לצמיתות? לא ניתן לבטל פעולה זו.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'הושלמו $completed מתוך $total';
  }

  @override
  String get firstRunHeadline => 'ברוכים הבאים ל-Pandoo';

  @override
  String get firstRunBody =>
      'הרשימות שלך נשארות במכשיר הזה. צרו אחת למטה, ואז הצמידו, שנו את השם או מחקו אותה מהתפריט שלה.';

  @override
  String get firstRunCreateList => 'צור את הרשימה הראשונה שלך';

  @override
  String get firstRunSample => 'התחל עם רשימת דוגמה';

  @override
  String get sampleListName => 'קניות';

  @override
  String get sampleItemMilk => 'חלב';

  @override
  String get sampleItemEggs => 'ביצים';

  @override
  String get sampleItemBread => 'לחם';

  @override
  String get firstRunSkip => 'דלג';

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
  String get noResultsTitle => 'No results';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'תאריך יעד';

  @override
  String get dueTime => 'שעת יעד';

  @override
  String get clearDueDate => 'נקה תאריך יעד';

  @override
  String get sortByDueDate => 'מיון לפי תאריך יעד';

  @override
  String get showArchived => 'הצג פריטים בארכיון';

  @override
  String get accentGreen => 'ירוק';

  @override
  String get accentBlue => 'כחול';

  @override
  String get accentPurple => 'סגול';

  @override
  String get accentOrange => 'כתום';

  @override
  String get priority => 'עדיפות';

  @override
  String get priorityNone => 'ללא';

  @override
  String get priorityLow => 'נמוכה';

  @override
  String get priorityMedium => 'בינונית';

  @override
  String get priorityHigh => 'גבוהה';

  @override
  String get sortByPriority => 'מיון לפי עדיפות';

  @override
  String get note => 'הערה';

  @override
  String get searchIncludeNotes => 'חיפוש בהערות';

  @override
  String get dragToReorder => 'גרור כדי לסדר מחדש';

  @override
  String get tags => 'תגיות';

  @override
  String get addTagsHint => 'הוסיפו תגיות מופרדות בפסיקים';

  @override
  String get noTagsYet => 'אין תגיות עדיין';

  @override
  String get notificationPermissionTitle => 'הפעל תזכורות לתאריך יעד';

  @override
  String get notificationPermissionMessage =>
      'Pandoo יכול להזכיר לך כשמגיע הזמן של פריט עם שעה. התזכורות נשארות במכשיר הזה.';

  @override
  String get notificationPermissionAction => 'הפעל התראות';

  @override
  String get agendaTitle => 'היום ובהמשך';

  @override
  String get todayTab => 'היום';

  @override
  String get upcomingTab => 'בהמשך';

  @override
  String get nothingDueToday => 'אין מה לעשות היום';

  @override
  String get noUpcomingItems => 'אין פריטים קרובים';

  @override
  String get quickAddTitle => 'הוספה מהירה';

  @override
  String get quickAddHint => 'משימה, למשל מחר 17:00';

  @override
  String get quickAddList => 'רשימה';

  @override
  String get quickAddNoDate => 'ללא תאריך';

  @override
  String get quickAddSave => 'הוסף';

  @override
  String get customizeList => 'התאמת רשימה';

  @override
  String get listIcon => 'סמל';

  @override
  String get listColor => 'צבע';

  @override
  String get listDefault => 'ברירת מחדל';

  @override
  String get save => 'שמור';

  @override
  String get addSubtask => 'הוספת תת-משימה';

  @override
  String get completeSubtasksTitle => 'להשלים תת-משימות?';

  @override
  String get completeSubtasksAll => 'השלם תת-משימות';

  @override
  String get completeOnlyItem => 'רק פריט זה';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תת-משימות יימחקו גם כן.',
      one: 'תת-משימה אחת תימחק גם כן.',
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
  String get repeat => 'חזרה';

  @override
  String get repeatEvery => 'כל';

  @override
  String get repeatDaily => 'יומי';

  @override
  String get repeatWeekly => 'שבועי';

  @override
  String get repeatMonthly => 'חודשי';

  @override
  String get repeatYearly => 'שנתי';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'כל $count ימים',
      one: 'כל יום',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'כל $count שבועות',
      one: 'כל שבוע',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'כל $count חודשים',
      one: 'כל חודש',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'כל $count שנים',
      one: 'כל שנה',
    );
    return '$_temp0';
  }
}
