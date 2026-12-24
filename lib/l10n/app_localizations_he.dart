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
      other: '$count פריטים',
      one: 'פריט אחד',
      zero: 'אין פריטים',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'הגדרות';

  @override
  String get theme => 'ערכת נושא';

  @override
  String get toggleTheme => 'החלף ערכת נושא';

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
  String get nameCannotBeEmpty => 'השם לא יכול להיות ריק';

  @override
  String get pin => 'הצמד';

  @override
  String get unpin => 'הסר הצמדה';

  @override
  String get animateAddButton => 'אנימציה';

  @override
  String get hapticFeedback => 'משוב מגע';

  @override
  String get searchItems => 'חיפוש פריטים...';

  @override
  String completedItemLabel(Object title) {
    return 'הושלם: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'לא הושלם: $title';
  }

  @override
  String get reorderList => 'סדר מחדש את הרשימה';

  @override
  String get pinnedList => 'רשימה מוצמדת';

  @override
  String get moreOptions => 'אפשרויות נוספות';

  @override
  String get pinnedBoundaryMessage =>
      'רשימות מוצמדות נשארות למעלה. אפשר להשתמש בתפריט כדי להצמיד או להסיר הצמדה.';

  @override
  String get about => 'אודות';

  @override
  String versionLabel(Object version) {
    return 'גרסה $version';
  }

  @override
  String get builtBy => 'נבנה על ידי Team Super Panda';

  @override
  String get privacy => 'פרטיות';

  @override
  String get privacyStatement =>
      'Pandoo שומר את הכול במכשיר שלך. אין חשבונות, אין בקשות רשת ואין טלמטריה. הנתונים שלך לעולם לא עוזבים את המכשיר.';

  @override
  String get thirdPartyLicenses => 'רישיונות צד שלישי';

  @override
  String get sourceCode => 'קוד מקור';

  @override
  String get license => 'רישיון';

  @override
  String get mitLicense => 'רישיון MIT';

  @override
  String get settingsErrorTitle => 'לא ניתן היה לשמור את ההגדרה';

  @override
  String get settingsErrorMessage => 'השינוי בוטל. נסה שוב.';

  @override
  String get undo => 'בטל';

  @override
  String get itemDeleted => 'הפריט נמחק';

  @override
  String get completedItemsRemoved => 'הפריטים שהושלמו הוסרו';

  @override
  String get listDeleted => 'הרשימה נמחקה';

  @override
  String get storageErrorTitle => 'לא ניתן היה לשמור';

  @override
  String get storageErrorMessage => 'לא ניתן היה לשמור את השינוי. נסה שוב.';

  @override
  String get startupErrorTitle => 'לא ניתן היה לפתוח את האחסון המקומי';

  @override
  String get startupErrorMessage =>
      'הנתונים שלך עדיין במכשיר הזה. נסה שוב קודם. אם הניסיון החוזר ממשיך להיכשל, העתק את האבחון או אפס נתונים מקומיים כמוצא אחרון.';

  @override
  String get retry => 'נסה שוב';

  @override
  String get copyDiagnostics => 'העתק אבחון';

  @override
  String get diagnosticsCopied => 'האבחון הועתק';

  @override
  String get resetLocalData => 'איפוס נתונים מקומיים';

  @override
  String get resetConfirmTitle => 'לאפס נתונים מקומיים?';

  @override
  String get resetConfirmMessage =>
      'פעולה זו מוחקת כל רשימה והגדרה במכשיר הזה ולא ניתן לבטלה. העתק קודם את האבחון אם ברצונך לעזור בשחזור הנתונים.';

  @override
  String get nameTooLong => 'השם חייב להיות באורך 80 תווים או פחות';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לא ניתן היה לקרוא $count פריטים',
      one: 'לא ניתן היה לקרוא פריט אחד',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'לא ניתן היה לקרוא את קובץ הנתונים כולו';

  @override
  String get exportRawData => 'ייצוא נתונים גולמיים';

  @override
  String rawDataSaved(String path) {
    return 'הנתונים הגולמיים נשמרו אל $path';
  }

  @override
  String get rawDataExportFailed =>
      'לא ניתן היה לשמור את הנתונים הגולמיים. נסה שוב.';

  @override
  String get deepLinkNotFoundTitle => 'לא ניתן לפתוח את הקישור';

  @override
  String deepLinkListNotFound(Object name) {
    return 'אין רשימה בשם \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'הפריט הזה כבר לא נמצא ב-\"$name\"';
  }

  @override
  String get deepLinkInvalid => 'זה לא קישור של Pandoo';

  @override
  String get backup => 'גיבוי';

  @override
  String get storageUsed => 'אחסון בשימוש';

  @override
  String get exportBackup => 'ייצוא גיבוי';

  @override
  String get backupSavedTitle => 'הגיבוי נשמר';

  @override
  String backupSavedMessage(Object path) {
    return 'נשמר אל $path';
  }

  @override
  String get backupFailedMessage => 'לא ניתן היה לכתוב את הגיבוי. נסה שוב.';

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
  String get allArchivedTitle => 'כל הפריטים בארכיון';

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
  String get onboardingTitle1 => 'ברוכים הבאים ל-Pandoo';

  @override
  String get onboardingBody1 =>
      'אפליקציית רשימות מטלות חינמית ופרטית. בלי חשבון ובלי ענן.';

  @override
  String get onboardingTitle2 => 'הרשימות שלך נשארות במכשיר הזה';

  @override
  String get onboardingBody2 => 'הכול נשמר מקומית. ייצאו גיבוי מתי שתרצו.';

  @override
  String get onboardingTitle3 => 'מצאו דברים במהירות';

  @override
  String get onboardingBody3 =>
      'ארגנו עם רשימות ותגיות. הצמידו רשימה כדי שתשאר למעלה.';

  @override
  String get onboardingNext => 'הבא';

  @override
  String get onboardingStart => 'בואו נתחיל';

  @override
  String get onboardingSample => 'התחל עם רשימת דוגמה';

  @override
  String get onboardingSkip => 'דלג';

  @override
  String get onboardingSwipeHint => 'החלק כדי לראות עוד';

  @override
  String get sampleListName => 'קניות';

  @override
  String get sampleItemMilk => 'חלב';

  @override
  String get sampleItemEggs => 'ביצים';

  @override
  String get sampleItemBread => 'לחם';

  @override
  String get sampleListAdded => 'רשימת הדוגמה נוספה';

  @override
  String get emptyHomeTitle => 'אין עדיין רשימות';

  @override
  String get emptyHomeBody => 'צור רשימה כדי להתחיל.';

  @override
  String get emptyHomeCta => 'צור רשימה';

  @override
  String get emptyListTitle => 'אין כאן כלום עדיין';

  @override
  String get emptyListCta => 'הוסף פריט';

  @override
  String get noResultsTitle => 'אין תוצאות';

  @override
  String noResultsMessage(Object query) {
    return 'אין פריטים שתואמים ל-\"$query\"';
  }

  @override
  String get clearSearch => 'נקה חיפוש';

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
  String get widgetSectionTitle => 'וידג\'ט מסך הבית';

  @override
  String get widgetSourceLabel => 'הווידג\'ט מציג';

  @override
  String get widgetSourceHint =>
      'הווידג\'ט מתעדכן כשפותחים את Pandoo או כשהרשימות משתנות.';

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

  @override
  String get whatsNew => 'מה חדש';

  @override
  String get copyLink => 'העתק קישור';

  @override
  String get linkCopied => 'הקישור הועתק';

  @override
  String get linkCopyFailed => 'לא ניתן להעתיק את הקישור';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
