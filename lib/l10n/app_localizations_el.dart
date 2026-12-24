// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get appTitle => 'Πάντου';

  @override
  String get renameList => 'Μετονομασία Λίστας';

  @override
  String get listName => 'Όνομα Λίστας';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get rename => 'Μετονομασία';

  @override
  String get delete => 'Διαγραφή';

  @override
  String get deleteList => 'Διαγραφή Λίστας';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Είστε σίγουροι ότι θέλετε να διαγράψετε το \"$listTitle\";';
  }

  @override
  String get cleanCompleted => 'Εκκαθάριση Ολοκληρωμένων Στοιχείων';

  @override
  String get cleanConfirmation =>
      'Αφαίρεση όλων των ολοκληρωμένων στοιχείων από αυτή τη λίστα;';

  @override
  String get clean => 'Εκκαθάριση';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count στοιχεία',
      one: '1 στοιχείο',
      zero: 'Κανένα στοιχείο',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Ρυθμίσεις';

  @override
  String get theme => 'Θέμα';

  @override
  String get toggleTheme => 'Εναλλαγή Θέματος';

  @override
  String get system => 'Σύστημα';

  @override
  String get light => 'Φωτεινό';

  @override
  String get dark => 'Σκοτεινό';

  @override
  String get close => 'Κλείσιμο';

  @override
  String get listExists => 'Η Λίστα Υπάρχει Ήδη';

  @override
  String listExistsMessage(Object name) {
    return 'Το \'$name\' υπάρχει ήδη';
  }

  @override
  String get addNewList => 'Προσθήκη νέας λίστας...';

  @override
  String get addNewItem => 'Προσθήκη νέου στοιχείου...';

  @override
  String get language => 'Γλώσσα';

  @override
  String get nameCannotBeEmpty => 'Το όνομα δεν μπορεί να είναι κενό';

  @override
  String get pin => 'Καρφίτσωμα';

  @override
  String get unpin => 'Ξεκαρφίτσωμα';

  @override
  String get animateAddButton => 'Κίνηση';

  @override
  String get hapticFeedback => 'Απτική απόκριση';

  @override
  String get searchItems => 'Αναζήτηση στοιχείων...';

  @override
  String completedItemLabel(Object title) {
    return 'Ολοκληρωμένο: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Μη ολοκληρωμένο: $title';
  }

  @override
  String get reorderList => 'Αναδιάταξη λίστας';

  @override
  String get pinnedList => 'Καρφιτσωμένη λίστα';

  @override
  String get moreOptions => 'Περισσότερες επιλογές';

  @override
  String get pinnedBoundaryMessage =>
      'Οι καρφιτσωμένες λίστες μένουν στην κορυφή. Χρησιμοποιήστε το μενού για καρφίτσωμα ή ξεκαρφίτσωμα.';

  @override
  String get about => 'Σχετικά';

  @override
  String versionLabel(Object version) {
    return 'Έκδοση $version';
  }

  @override
  String get builtBy => 'Δημιουργήθηκε από Team Super Panda';

  @override
  String get privacy => 'Απόρρητο';

  @override
  String get privacyStatement =>
      'Το Pandoo αποθηκεύει τα πάντα στη συσκευή σας. Δεν υπάρχουν λογαριασμοί, αιτήματα δικτύου ή τηλεμετρία. Τα δεδομένα σας δεν φεύγουν ποτέ από τη συσκευή.';

  @override
  String get thirdPartyLicenses => 'Άδειες τρίτων';

  @override
  String get sourceCode => 'Πηγαίος κώδικας';

  @override
  String get license => 'Άδεια';

  @override
  String get mitLicense => 'Άδεια MIT';

  @override
  String get settingsErrorTitle => 'Δεν ήταν δυνατή η αποθήκευση της ρύθμισης';

  @override
  String get settingsErrorMessage => 'Η αλλαγή αναιρέθηκε. Δοκιμάστε ξανά.';

  @override
  String get undo => 'Αναίρεση';

  @override
  String get itemDeleted => 'Το στοιχείο διαγράφηκε';

  @override
  String get completedItemsRemoved => 'Τα ολοκληρωμένα στοιχεία αφαιρέθηκαν';

  @override
  String get listDeleted => 'Η λίστα διαγράφηκε';

  @override
  String get storageErrorTitle => 'Δεν ήταν δυνατή η αποθήκευση';

  @override
  String get storageErrorMessage =>
      'Δεν ήταν δυνατή η αποθήκευση της αλλαγής. Δοκιμάστε ξανά.';

  @override
  String get startupErrorTitle =>
      'Δεν ήταν δυνατό το άνοιγμα του τοπικού χώρου αποθήκευσης';

  @override
  String get startupErrorMessage =>
      'Τα δεδομένα σας βρίσκονται ακόμη σε αυτή τη συσκευή. Δοκιμάστε πρώτα ξανά. Αν οι επαναλήψεις συνεχίζουν να αποτυγχάνουν, αντιγράψτε τα διαγνωστικά ή ως τελευταία λύση επαναφέρετε τα τοπικά δεδομένα.';

  @override
  String get retry => 'Επανάληψη';

  @override
  String get copyDiagnostics => 'Αντιγραφή διαγνωστικών';

  @override
  String get diagnosticsCopied => 'Τα διαγνωστικά αντιγράφηκαν';

  @override
  String get resetLocalData => 'Επαναφορά τοπικών δεδομένων';

  @override
  String get resetConfirmTitle => 'Επαναφορά τοπικών δεδομένων;';

  @override
  String get resetConfirmMessage =>
      'Αυτό διαγράφει κάθε λίστα και ρύθμιση σε αυτή τη συσκευή και δεν μπορεί να αναιρεθεί. Αντιγράψτε πρώτα τα διαγνωστικά αν θέλετε βοήθεια για την ανάκτηση των δεδομένων.';

  @override
  String get nameTooLong =>
      'Το όνομα πρέπει να έχει 80 χαρακτήρες ή λιγότερους';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count στοιχεία δεν ήταν δυνατό να διαβαστούν',
      one: '1 στοιχείο δεν ήταν δυνατό να διαβαστεί',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox =>
      'Δεν ήταν δυνατή η ανάγνωση ολόκληρου του αρχείου δεδομένων';

  @override
  String get exportRawData => 'Εξαγωγή μη επεξεργασμένων δεδομένων';

  @override
  String rawDataSaved(String path) {
    return 'Τα μη επεξεργασμένα δεδομένα αποθηκεύτηκαν στο $path';
  }

  @override
  String get rawDataExportFailed =>
      'Δεν ήταν δυνατή η αποθήκευση των μη επεξεργασμένων δεδομένων. Δοκιμάστε ξανά.';

  @override
  String get deepLinkNotFoundTitle =>
      'Δεν ήταν δυνατό το άνοιγμα του συνδέσμου';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Δεν υπάρχει λίστα με όνομα \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Το στοιχείο δεν βρίσκεται πλέον στη λίστα \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Αυτός δεν είναι σύνδεσμος του Pandoo';

  @override
  String get backup => 'Αντίγραφο ασφαλείας';

  @override
  String get storageUsed => 'Χρησιμοποιούμενος χώρος';

  @override
  String get exportBackup => 'Εξαγωγή αντιγράφου ασφαλείας';

  @override
  String get backupSavedTitle => 'Το αντίγραφο ασφαλείας αποθηκεύτηκε';

  @override
  String backupSavedMessage(Object path) {
    return 'Αποθηκεύτηκε στο $path';
  }

  @override
  String get backupFailedMessage =>
      'Δεν ήταν δυνατή η εγγραφή του αντιγράφου ασφαλείας. Δοκιμάστε ξανά.';

  @override
  String get importBackup => 'Εισαγωγή αντιγράφου ασφαλείας';

  @override
  String get importPreviewTitle => 'Εισαγωγή αντιγράφου ασφαλείας';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Αυτό το αντίγραφο ασφαλείας έχει $lists λίστες και $items στοιχεία.\n$newLists λίστες είναι νέες και $replacedLists υπάρχουν ήδη.\n$newItems στοιχεία είναι νέα και $replacedItems υπάρχουν ήδη.';
  }

  @override
  String get importReplaceHint =>
      'Η αντικατάσταση διαγράφει όλες τις τρέχουσες λίστες. Πρώτα αποθηκεύεται ένα αντίγραφο ασφαλείας.';

  @override
  String get importMerge => 'Συγχώνευση';

  @override
  String get importReplace => 'Αντικατάσταση όλων';

  @override
  String get importCompleteTitle => 'Η εισαγωγή ολοκληρώθηκε';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Εισήχθησαν $lists λίστες και $items στοιχεία.';
  }

  @override
  String get importFailedTitle => 'Η εισαγωγή απέτυχε';

  @override
  String get importFailedMessage =>
      'Δεν ήταν δυνατή η εισαγωγή του αντιγράφου ασφαλείας. Οι λίστες σας δεν άλλαξαν. Δοκιμάστε ξανά.';

  @override
  String get importRestoreFailedMessage =>
      'Η εισαγωγή απέτυχε και οι προηγούμενες λίστες σας δεν μπόρεσαν να επαναφερθούν. Εισαγάγετε το αντίγραφο ασφαλείας που αποθήκευσε το Pandoo πριν από αυτήν την εισαγωγή.';

  @override
  String get exportCalendar => 'Εξαγωγή ημερολογίου';

  @override
  String get exportCsv => 'Εξαγωγή CSV';

  @override
  String get csvFailedMessage =>
      'Δεν ήταν δυνατή η εγγραφή του αρχείου. Δοκιμάστε ξανά.';

  @override
  String get csvShareFailedMessage =>
      'Δεν ήταν δυνατή η κοινοποίηση του αρχείου. Δοκιμάστε ξανά.';

  @override
  String get encryptExport => 'Κρυπτογράφηση αντιγράφου';

  @override
  String get encryptExportWarning =>
      'Δεν υπάρχει τρόπος ανάκτησης χαμένης φράσης πρόσβασης. Αν την ξεχάσετε, το αντίγραφο δεν θα ανοίγει.';

  @override
  String get passphrase => 'Φράση πρόσβασης';

  @override
  String get confirmPassphrase => 'Επιβεβαίωση φράσης πρόσβασης';

  @override
  String get passphraseMismatch => 'Οι φράσεις πρόσβασης δεν ταιριάζουν.';

  @override
  String get archive => 'Αρχείο';

  @override
  String get archiveEmpty => 'Δεν υπάρχουν αρχειοθετημένα στοιχεία';

  @override
  String get allArchivedTitle => 'Όλα τα στοιχεία είναι αρχειοθετημένα';

  @override
  String get restore => 'Επαναφορά';

  @override
  String get permanentDelete => 'Οριστική διαγραφή';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Να διαγραφεί οριστικά το \"$listTitle\"; Αυτό δεν μπορεί να αναιρεθεί.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed από $total ολοκληρωμένα';
  }

  @override
  String get onboardingTitle1 => 'Καλώς ήρθατε στο Pandoo';

  @override
  String get onboardingBody1 =>
      'Μια δωρεάν, ιδιωτική εφαρμογή λιστών εργασιών. Χωρίς λογαριασμό και χωρίς σύννεφο.';

  @override
  String get onboardingTitle2 => 'Οι λίστες σας παραμένουν σε αυτή τη συσκευή';

  @override
  String get onboardingBody2 =>
      'Τα πάντα αποθηκεύονται τοπικά. Εξάγετε αντίγραφο ασφαλείας όποτε θέλετε.';

  @override
  String get onboardingTitle3 => 'Βρείτε τα πάντα γρήγορα';

  @override
  String get onboardingBody3 =>
      'Οργανώστε με λίστες και ετικέτες. Καρφιτσώστε μια λίστα για να μένει στην κορυφή.';

  @override
  String get onboardingNext => 'Επόμενο';

  @override
  String get onboardingStart => 'Ξεκινήστε';

  @override
  String get onboardingSample => 'Ξεκινήστε με μια λίστα δείγμα';

  @override
  String get onboardingSkip => 'Παράλειψη';

  @override
  String get onboardingSwipeHint => 'Σύρετε για να δείτε περισσότερα';

  @override
  String get sampleListName => 'Παντοπωλείο';

  @override
  String get sampleItemMilk => 'Γάλα';

  @override
  String get sampleItemEggs => 'Αυγά';

  @override
  String get sampleItemBread => 'Ψωμί';

  @override
  String get sampleListAdded => 'Προστέθηκε λίστα δείγμα';

  @override
  String get emptyHomeTitle => 'Δεν υπάρχουν λίστες ακόμη';

  @override
  String get emptyHomeBody => 'Δημιουργήστε μια λίστα για να ξεκινήσετε.';

  @override
  String get emptyHomeCta => 'Δημιουργία λίστας';

  @override
  String get emptyListTitle => 'Δεν υπάρχει τίποτα ακόμη';

  @override
  String get emptyListCta => 'Προσθήκη στοιχείου';

  @override
  String get noResultsTitle => 'Δεν υπάρχουν αποτελέσματα';

  @override
  String noResultsMessage(Object query) {
    return 'Κανένα στοιχείο δεν ταιριάζει με \"$query\"';
  }

  @override
  String get clearSearch => 'Εκκαθάριση αναζήτησης';

  @override
  String get dueDate => 'Ημερομηνία λήξης';

  @override
  String get dueTime => 'Ώρα λήξης';

  @override
  String get clearDueDate => 'Εκκαθάριση ημερομηνίας λήξης';

  @override
  String get sortByDueDate => 'Ταξινόμηση κατά ημερομηνία λήξης';

  @override
  String get showArchived => 'Εμφάνιση αρχειοθετημένων';

  @override
  String get accentGreen => 'Πράσινο';

  @override
  String get accentBlue => 'Μπλε';

  @override
  String get accentPurple => 'Μοβ';

  @override
  String get accentOrange => 'Πορτοκάλι';

  @override
  String get priority => 'Προτεραιότητα';

  @override
  String get priorityNone => 'Καμία';

  @override
  String get priorityLow => 'Χαμηλή';

  @override
  String get priorityMedium => 'Μεσαία';

  @override
  String get priorityHigh => 'Υψηλή';

  @override
  String get sortByPriority => 'Ταξινόμηση κατά προτεραιότητα';

  @override
  String get note => 'Σημείωση';

  @override
  String get searchIncludeNotes => 'Αναζήτηση στις σημειώσεις';

  @override
  String get dragToReorder => 'Σύρετε για αναδιάταξη';

  @override
  String get tags => 'Ετικέτες';

  @override
  String get addTagsHint => 'Προσθέστε ετικέτες χωρισμένες με κόμματα';

  @override
  String get noTagsYet => 'Δεν υπάρχουν ετικέτες ακόμη';

  @override
  String get notificationPermissionTitle =>
      'Ενεργοποίηση υπενθυμίσεων προθεσμίας';

  @override
  String get notificationPermissionMessage =>
      'Το Pandoo μπορεί να σας υπενθυμίσει όταν φτάνει η ώρα ενός στοιχείου με ώρα. Οι υπενθυμίσεις παραμένουν σε αυτή τη συσκευή.';

  @override
  String get notificationPermissionAction => 'Ενεργοποίηση ειδοποιήσεων';

  @override
  String get agendaTitle => 'Σήμερα και επερχόμενα';

  @override
  String get todayTab => 'Σήμερα';

  @override
  String get upcomingTab => 'Επερχόμενα';

  @override
  String get nothingDueToday => 'Τίποτα για σήμερα';

  @override
  String get noUpcomingItems => 'Κανένα επερχόμενο στοιχείο';

  @override
  String get quickAddTitle => 'Γρήγορη προσθήκη';

  @override
  String get quickAddHint => 'Εργασία, π.χ. αύριο 17:00';

  @override
  String get quickAddList => 'Λίστα';

  @override
  String get quickAddNoDate => 'Χωρίς ημερομηνία';

  @override
  String get quickAddSave => 'Προσθήκη';

  @override
  String get customizeList => 'Προσαρμογή λίστας';

  @override
  String get listIcon => 'Εικονίδιο';

  @override
  String get listColor => 'Χρώμα';

  @override
  String get listDefault => 'Προεπιλογή';

  @override
  String get save => 'Αποθήκευση';

  @override
  String get addSubtask => 'Προσθήκη υποεργασίας';

  @override
  String get completeSubtasksTitle => 'Ολοκλήρωση υποεργασιών;';

  @override
  String get completeSubtasksAll => 'Ολοκλήρωση υποεργασιών';

  @override
  String get completeOnlyItem => 'Μόνο αυτό το στοιχείο';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count υποεργασίες θα διαγραφούν επίσης.',
      one: '1 υποεργασία θα διαγραφεί επίσης.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Γραφικό στοιχείο αρχικής οθόνης';

  @override
  String get widgetSourceLabel => 'Το γραφικό στοιχείο εμφανίζει';

  @override
  String get widgetSourceHint =>
      'Το γραφικό στοιχείο ενημερώνεται όταν ανοίγει το Pandoo ή όταν αλλάζουν οι λίστες σας.';

  @override
  String get repeat => 'Επανάληψη';

  @override
  String get repeatEvery => 'Κάθε';

  @override
  String get repeatDaily => 'Καθημερινά';

  @override
  String get repeatWeekly => 'Εβδομαδιαία';

  @override
  String get repeatMonthly => 'Μηνιαία';

  @override
  String get repeatYearly => 'Ετήσια';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Κάθε $count ημέρες',
      one: 'Κάθε μέρα',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Κάθε $count εβδομάδες',
      one: 'Κάθε εβδομάδα',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Κάθε $count μήνες',
      one: 'Κάθε μήνα',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Κάθε $count χρόνια',
      one: 'Κάθε χρόνο',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Τι νέο υπάρχει';

  @override
  String get copyLink => 'Αντιγραφή συνδέσμου';

  @override
  String get linkCopied => 'Ο σύνδεσμος αντιγράφηκε';

  @override
  String get linkCopyFailed => 'Δεν ήταν δυνατή η αντιγραφή του συνδέσμου';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
