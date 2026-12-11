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
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Ρυθμίσεις';

  @override
  String get theme => 'Θέμα';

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
  String get firstRunHeadline => 'Καλώς ήρθατε στο Pandoo';

  @override
  String get firstRunBody =>
      'Οι λίστες σας παραμένουν σε αυτή τη συσκευή. Δημιουργήστε μία παρακάτω και, στη συνέχεια, καρφιτσώστε, μετονομάστε ή διαγράψτε την από το μενού της.';

  @override
  String get firstRunCreateList => 'Δημιουργήστε την πρώτη σας λίστα';

  @override
  String get firstRunSample => 'Ξεκινήστε με μια λίστα δείγμα';

  @override
  String get sampleListName => 'Παντοπωλείο';

  @override
  String get sampleItemMilk => 'Γάλα';

  @override
  String get sampleItemEggs => 'Αυγά';

  @override
  String get sampleItemBread => 'Ψωμί';

  @override
  String get firstRunSkip => 'Παράλειψη';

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
  String get noResultsTitle => 'Δεν υπάρχουν αποτελέσματα';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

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
  String get widgetSectionTitle => 'Home-screen widget';

  @override
  String get widgetSourceLabel => 'Widget shows';

  @override
  String get widgetSourceHint =>
      'The widget updates when Pandoo opens or your lists change.';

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
}
