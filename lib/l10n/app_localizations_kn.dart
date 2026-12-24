// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get appTitle => 'ಪಾಂಡೂ';

  @override
  String get renameList => 'ಪಟ್ಟಿ ಹೆಸರನ್ನು ಬದಲಾಯಿಸಿ';

  @override
  String get listName => 'ಪಟ್ಟಿಯ ಹೆಸರು';

  @override
  String get cancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get rename => 'ಮರುಹೆಸರಿಸಿ';

  @override
  String get delete => 'ಅಳಿಸಿ';

  @override
  String get deleteList => 'ಪಟ್ಟಿಯನ್ನು ಅಳಿಸಿ';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'ನೀವು ಖಚಿತವಾಗಿ \"$listTitle\" ಅನ್ನು ಅಳಿಸಲು ಬಯಸುವಿರಾ?';
  }

  @override
  String get cleanCompleted => 'ಪೂರ್ಣಗೊಂಡ ಐಟಂಗಳನ್ನು ತೆರವುಗೊಳಿಸಿ';

  @override
  String get cleanConfirmation =>
      'ಈ ಪಟ್ಟಿಯಿಂದ ಎಲ್ಲಾ ಪೂರ್ಣಗೊಂಡ ಐಟಂಗಳನ್ನು ತೆಗೆದುಹಾಕುವುದೇ?';

  @override
  String get clean => 'ತೆರವುಗೊಳಿಸಿ';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಐಟಂಗಳು',
      one: '1 ಐಟಂ',
      zero: 'ಐಟಂಗಳಿಲ್ಲ',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get theme => 'ಥೀಮ್';

  @override
  String get toggleTheme => 'ಥೀಮ್ ಬದಲಾಯಿಸಿ';

  @override
  String get system => 'ಸಿಸ್ಟಮ್';

  @override
  String get light => 'ಬೆಳಕಿನ';

  @override
  String get dark => 'ಗಾಢ';

  @override
  String get close => 'ಮುಚ್ಚಿ';

  @override
  String get listExists => 'ಪಟ್ಟಿ ಈಗಾಗಲೇ ಅಸ್ತಿತ್ವದಲ್ಲಿದೆ';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' ಈಗಾಗಲೇ ಅಸ್ತಿತ್ವದಲ್ಲಿದೆ';
  }

  @override
  String get addNewList => 'ಹೊಸ ಪಟ್ಟಿಯನ್ನು ಸೇರಿಸಿ...';

  @override
  String get addNewItem => 'ಹೊಸ ಐಟಂ ಸೇರಿಸಿ...';

  @override
  String get language => 'ಭಾಷೆ';

  @override
  String get nameCannotBeEmpty => 'ಹೆಸರು ಖಾಲಿ ಇರಬಾರದು';

  @override
  String get pin => 'ಪಿನ್ ಮಾಡಿ';

  @override
  String get unpin => 'ಅನ್‌ಪಿನ್ ಮಾಡಿ';

  @override
  String get animateAddButton => 'ಆನಿಮೇಷನ್';

  @override
  String get hapticFeedback => 'ಹ್ಯಾಪ್ಟಿಕ್ ಪ್ರತಿಕ್ರಿಯೆ';

  @override
  String get searchItems => 'ಐಟಂಗಳನ್ನು ಹುಡುಕಿ...';

  @override
  String completedItemLabel(Object title) {
    return 'ಪೂರ್ಣಗೊಂಡಿದೆ: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'ಪೂರ್ಣಗೊಂಡಿಲ್ಲ: $title';
  }

  @override
  String get reorderList => 'ಪಟ್ಟಿಯ ಕ್ರಮವನ್ನು ಬದಲಾಯಿಸಿ';

  @override
  String get pinnedList => 'ಪಿನ್ ಮಾಡಿದ ಪಟ್ಟಿ';

  @override
  String get moreOptions => 'ಹೆಚ್ಚಿನ ಆಯ್ಕೆಗಳು';

  @override
  String get pinnedBoundaryMessage =>
      'ಪಿನ್ ಮಾಡಿದ ಪಟ್ಟಿಗಳು ಮೇಲ್ಭಾಗದಲ್ಲಿ ಉಳಿಯುತ್ತವೆ. ಪಿನ್ ಅಥವಾ ಅನ್‌ಪಿನ್ ಮಾಡಲು ಮೆನು ಬಳಸಿ.';

  @override
  String get about => 'ಕುರಿತು';

  @override
  String versionLabel(Object version) {
    return 'ಆವೃತ್ತಿ $version';
  }

  @override
  String get builtBy => 'Team Super Panda ನಿರ್ಮಿಸಿದೆ';

  @override
  String get privacy => 'ಗೋಪ್ಯತೆ';

  @override
  String get privacyStatement =>
      'Pandoo ಎಲ್ಲವನ್ನೂ ನಿಮ್ಮ ಸಾಧನದಲ್ಲೇ ಸಂಗ್ರಹಿಸುತ್ತದೆ. ಖಾತೆಗಳಿಲ್ಲ, ನೆಟ್‌ವರ್ಕ್ ವಿನಂತಿಗಳಿಲ್ಲ ಮತ್ತು ಟೆಲಿಮೆಟ್ರಿಯಿಲ್ಲ. ನಿಮ್ಮ ಡೇಟಾ ಎಂದಿಗೂ ಸಾಧನವನ್ನು ಬಿಡುವುದಿಲ್ಲ.';

  @override
  String get thirdPartyLicenses => 'ಮೂರನೇ ಪಕ್ಷದ ಪರವಾನಗಿಗಳು';

  @override
  String get sourceCode => 'ಮೂಲ ಕೋಡ್';

  @override
  String get license => 'ಪರವಾನಗಿ';

  @override
  String get mitLicense => 'MIT ಪರವಾನಗಿ';

  @override
  String get settingsErrorTitle => 'ಸೆಟ್ಟಿಂಗ್ ಉಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String get settingsErrorMessage =>
      'ಬದಲಾವಣೆಯನ್ನು ಹಿಂತಿರುಗಿಸಲಾಗಿದೆ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get undo => 'ರದ್ದುಗೊಳಿಸಿ';

  @override
  String get itemDeleted => 'ಐಟಂ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get completedItemsRemoved => 'ಪೂರ್ಣಗೊಂಡ ಐಟಂಗಳನ್ನು ತೆಗೆದುಹಾಕಲಾಗಿದೆ';

  @override
  String get listDeleted => 'ಪಟ್ಟಿ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get storageErrorTitle => 'ಉಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String get storageErrorMessage =>
      'ಬದಲಾವಣೆಯನ್ನು ಉಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get startupErrorTitle => 'ಸ್ಥಳೀಯ ಸಂಗ್ರಹಣೆಯನ್ನು ತೆರೆಯಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String get startupErrorMessage =>
      'ನಿಮ್ಮ ಡೇಟಾ ಇನ್ನೂ ಈ ಸಾಧನದಲ್ಲೇ ಇದೆ. ಮೊದಲು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ. ಪ್ರಯತ್ನಿಸುತ್ತಲೇ ವಿಫಲವಾದರೆ, ಕೊನೆಯ ಉಪಾಯವಾಗಿ ಡಯಾಗ್ನೋಸ್ಟಿಕ್ಸ್ ನಕಲಿಸಿ ಅಥವಾ ಸ್ಥಳೀಯ ಡೇಟಾವನ್ನು ಮರುಹೊಂದಿಸಿ.';

  @override
  String get retry => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get copyDiagnostics => 'ಡಯಾಗ್ನೋಸ್ಟಿಕ್ಸ್ ನಕಲಿಸಿ';

  @override
  String get diagnosticsCopied => 'ಡಯಾಗ್ನೋಸ್ಟಿಕ್ಸ್ ನಕಲಿಸಲಾಗಿದೆ';

  @override
  String get resetLocalData => 'ಸ್ಥಳೀಯ ಡೇಟಾವನ್ನು ಮರುಹೊಂದಿಸಿ';

  @override
  String get resetConfirmTitle => 'ಸ್ಥಳೀಯ ಡೇಟಾವನ್ನು ಮರುಹೊಂದಿಸುವುದೇ?';

  @override
  String get resetConfirmMessage =>
      'ಇದು ಈ ಸಾಧನದ ಎಲ್ಲಾ ಪಟ್ಟಿಗಳು ಮತ್ತು ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಅಳಿಸುತ್ತದೆ ಮತ್ತು ರದ್ದುಗೊಳಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ. ಡೇಟಾ ಮರಳಿ ಪಡೆಯಲು ಸಹಾಯ ಬೇಕಿದ್ದರೆ, ಮೊದಲು ಡಯಾಗ್ನೋಸ್ಟಿಕ್ಸ್ ನಕಲಿಸಿ.';

  @override
  String get nameTooLong => 'ಹೆಸರು 80 ಅಕ್ಷರಗಳು ಅಥವಾ ಕಡಿಮೆ ಇರಬೇಕು';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಐಟಂಗಳನ್ನು ಓದಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ',
      one: '1 ಐಟಂ ಓದಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'ಇಡೀ ಡೇಟಾ ಫೈಲ್ ಓದಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String get exportRawData => 'ಕಚ್ಚಾ ಡೇಟಾ ರಫ್ತು ಮಾಡಿ';

  @override
  String rawDataSaved(String path) {
    return 'ಕಚ್ಚಾ ಡೇಟಾವನ್ನು $path ಗೆ ಉಳಿಸಲಾಗಿದೆ';
  }

  @override
  String get rawDataExportFailed =>
      'ಕಚ್ಚಾ ಡೇಟಾವನ್ನು ಉಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get deepLinkNotFoundTitle => 'ಲಿಂಕ್ ತೆರೆಯಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\" ಎಂಬ ಪಟ್ಟಿ ಇಲ್ಲ';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'ಆ ಐಟಂ ಈಗ \"$name\" ನಲ್ಲಿ ಇಲ್ಲ';
  }

  @override
  String get deepLinkInvalid => 'ಇದು Pandoo ಲಿಂಕ್ ಅಲ್ಲ';

  @override
  String get backup => 'ಬ್ಯಾಕಪ್';

  @override
  String get storageUsed => 'ಬಳಸಿದ ಸಂಗ್ರಹಣೆ';

  @override
  String get exportBackup => 'ಬ್ಯಾಕಪ್ ರಫ್ತು ಮಾಡಿ';

  @override
  String get backupSavedTitle => 'ಬ್ಯಾಕಪ್ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String backupSavedMessage(Object path) {
    return '$path ಗೆ ಉಳಿಸಲಾಗಿದೆ';
  }

  @override
  String get backupFailedMessage =>
      'ಬ್ಯಾಕಪ್ ಬರೆಯಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get importBackup => 'ಬ್ಯಾಕಪ್ ಆಮದು ಮಾಡಿ';

  @override
  String get importPreviewTitle => 'ಬ್ಯಾಕಪ್ ಆಮದು ಮಾಡಿ';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'ಈ ಬ್ಯಾಕಪ್ನಲ್ಲಿ $lists ಪಟ್ಟಿಗಳು ಮತ್ತು $items ಐಟಂಗಳು ಇವೆ.\n$newLists ಪಟ್ಟಿಗಳು ಹೊಸದು ಮತ್ತು $replacedLists ಈಗಾಗಲೇ ಇವೆ.\n$newItems ಐಟಂಗಳು ಹೊಸದು ಮತ್ತು $replacedItems ಈಗಾಗಲೇ ಇವೆ.';
  }

  @override
  String get importReplaceHint =>
      'ಬದಲಾಯಿಸುವುದು ಎಲ್ಲಾ ಪ್ರಸ್ತುತ ಪಟ್ಟಿಗಳನ್ನು ಅಳಿಸುತ್ತದೆ. ಮೊದಲು ಬ್ಯಾಕಪ್ ಉಳಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get importMerge => 'ವಿಲೀನ ಮಾಡಿ';

  @override
  String get importReplace => 'ಎಲ್ಲವನ್ನೂ ಬದಲಾಯಿಸಿ';

  @override
  String get importCompleteTitle => 'ಆಮದು ಪೂರ್ಣಗೊಂಡಿದೆ';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists ಪಟ್ಟಿಗಳು ಮತ್ತು $items ಐಟಂಗಳನ್ನು ಆಮದು ಮಾಡಲಾಗಿದೆ.';
  }

  @override
  String get importFailedTitle => 'ಆಮದು ವಿಫಲವಾಗಿದೆ';

  @override
  String get importFailedMessage =>
      'ಬ್ಯಾಕಪ್ ಆಮದು ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ನಿಮ್ಮ ಪಟ್ಟಿಗಳು ಬದಲಾಗಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get importRestoreFailedMessage =>
      'ಆಮದು ವಿಫಲವಾಯಿತು ಮತ್ತು ನಿಮ್ಮ ಹಿಂದಿನ ಪಟ್ಟಿಗಳನ್ನು ಮರುಸ್ಥಾಪಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಈ ಆಮದಿಗೆ ಮೊದಲು Pandoo ಉಳಿಸಿದ ಬ್ಯಾಕಪ್ ಅನ್ನು ಆಮದು ಮಾಡಿ.';

  @override
  String get exportCalendar => 'ಕ್ಯಾಲೆಂಡರ್ ರಫ್ತು ಮಾಡಿ';

  @override
  String get exportCsv => 'CSV ರಫ್ತು ಮಾಡಿ';

  @override
  String get csvFailedMessage => 'ಫೈಲ್ ಬರೆಯಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get csvShareFailedMessage =>
      'ಫೈಲ್ ಹಂಚಿಕೊಳ್ಳಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get encryptExport => 'ಬ್ಯಾಕಪ್ ಎನ್ಕ್ರಿಪ್ಟ್ ಮಾಡಿ';

  @override
  String get encryptExportWarning =>
      'ಕಳೆದುಹೋದ ಪಾಸ್‌ಫ್ರೇಸ್ ಮರುಪಡೆಯಲು ಯಾವುದೇ ದಾರಿಯಿಲ್ಲ. ಅದನ್ನು ಮರೆತರೆ, ಬ್ಯಾಕಪ್ ತೆರೆಯಲು ಸಾಧ್ಯವಿಲ್ಲ.';

  @override
  String get passphrase => 'ಪಾಸ್‌ಫ್ರೇಸ್';

  @override
  String get confirmPassphrase => 'ಪಾಸ್‌ಫ್ರೇಸ್ ದೃಢೀಕರಿಸಿ';

  @override
  String get passphraseMismatch => 'ಪಾಸ್‌ಫ್ರೇಸ್‌ಗಳು ಹೊಂದಿಕೆಯಾಗುತ್ತಿಲ್ಲ.';

  @override
  String get archive => 'ಆರ್ಕೈವ್';

  @override
  String get archiveEmpty => 'ಆರ್ಕೈವ್ ಮಾಡಿದ ಐಟಂಗಳಿಲ್ಲ';

  @override
  String get allArchivedTitle => 'ಎಲ್ಲಾ ಐಟಂಗಳನ್ನು ಆರ್ಕೈವ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String get restore => 'ಮರುಸ್ಥಾಪಿಸಿ';

  @override
  String get permanentDelete => 'ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಿ';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" ಅನ್ನು ಶಾಶ್ವತವಾಗಿ ಅಳಿಸುವುದೇ? ಇದನ್ನು ರದ್ದುಗೊಳಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$totalರಲ್ಲಿ $completed ಪೂರ್ಣಗೊಂಡಿದೆ';
  }

  @override
  String get onboardingTitle1 => 'Pandoo ಗೆ ಸ್ವಾಗತ';

  @override
  String get onboardingBody1 =>
      'ಕಾರ್ಯಗಳ ಪಟ್ಟಿಗಳಿಗಾಗಿ ಉಚಿತ ಮತ್ತು ಖಾಸಗಿ ಆ್ಯಪ್. ಖಾತೆ ಇಲ್ಲ ಮತ್ತು ಕ್ಲೌಡ್ ಇಲ್ಲ.';

  @override
  String get onboardingTitle2 => 'ನಿಮ್ಮ ಪಟ್ಟಿಗಳು ಈ ಸಾಧನದಲ್ಲೇ ಉಳಿಯುತ್ತವೆ';

  @override
  String get onboardingBody2 =>
      'ಎಲ್ಲವೂ ಸ್ಥಳೀಯವಾಗಿ ಸಂಗ್ರಹವಾಗುತ್ತದೆ. ಬೇಕಿದ್ದಾಗ ಬ್ಯಾಕಪ್ ರಫ್ತು ಮಾಡಿ.';

  @override
  String get onboardingTitle3 => 'ವಸ್ತುಗಳನ್ನು ಬೇಗ ಹುಡುಕಿ';

  @override
  String get onboardingBody3 =>
      'ಪಟ್ಟಿಗಳು ಮತ್ತು ಟ್ಯಾಗ್‌ಗಳಿಂದ ಸಂಘಟಿಸಿ. ಪಟ್ಟಿಯನ್ನು ಮೇಲಿಡಲು ಪಿನ್ ಮಾಡಿ.';

  @override
  String get onboardingNext => 'ಮುಂದೆ';

  @override
  String get onboardingStart => 'ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get onboardingSample => 'ಮಾದರಿ ಪಟ್ಟಿಯೊಂದಿಗೆ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get onboardingSkip => 'ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get onboardingSwipeHint => 'ಇನ್ನಷ್ಟು ನೋಡಲು ಸ್ವೈಪ್ ಮಾಡಿ';

  @override
  String get sampleListName => 'ದಿನಸಿ';

  @override
  String get sampleItemMilk => 'ಹಾಲು';

  @override
  String get sampleItemEggs => 'ಮೊಟ್ಟೆ';

  @override
  String get sampleItemBread => 'ಬ್ರೆಡ್';

  @override
  String get sampleListAdded => 'ಮಾದರಿ ಪಟ್ಟಿ ಸೇರಿಸಲಾಗಿದೆ';

  @override
  String get emptyHomeTitle => 'ಇನ್ನೂ ಪಟ್ಟಿಗಳಿಲ್ಲ';

  @override
  String get emptyHomeBody => 'ಪ್ರಾರಂಭಿಸಲು ಒಂದು ಪಟ್ಟಿ ರಚಿಸಿ.';

  @override
  String get emptyHomeCta => 'ಪಟ್ಟಿ ರಚಿಸಿ';

  @override
  String get emptyListTitle => 'ಇಲ್ಲಿ ಇನ್ನೂ ಏನೂ ಇಲ್ಲ';

  @override
  String get emptyListCta => 'ಐಟಂ ಸೇರಿಸಿ';

  @override
  String get noResultsTitle => 'ಫಲಿತಾಂಶಗಳಿಲ್ಲ';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\" ಗೆ ಹೊಂದುವ ಐಟಂಗಳಿಲ್ಲ';
  }

  @override
  String get clearSearch => 'ಹುಡುಕಾಟ ತೆರವುಗೊಳಿಸಿ';

  @override
  String get dueDate => 'ಗಡುವು';

  @override
  String get dueTime => 'ಗಡುವಿನ ಸಮಯ';

  @override
  String get clearDueDate => 'ಗಡುವು ತೆರವುಗೊಳಿಸಿ';

  @override
  String get sortByDueDate => 'ಗಡುವಿನ ಪ್ರಕಾರ ವಿಂಗಡಿಸಿ';

  @override
  String get showArchived => 'ಆರ್ಕೈವ್ ಮಾಡಿದವುಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get accentGreen => 'ಹಸಿರು';

  @override
  String get accentBlue => 'ನೀಲಿ';

  @override
  String get accentPurple => 'ನೇರಳೆ';

  @override
  String get accentOrange => 'ಕಿತ್ತಳೆ';

  @override
  String get priority => 'ಆದ್ಯತೆ';

  @override
  String get priorityNone => 'ಯಾವುದೂ ಇಲ್ಲ';

  @override
  String get priorityLow => 'ಕಡಿಮೆ';

  @override
  String get priorityMedium => 'ಮಧ್ಯಮ';

  @override
  String get priorityHigh => 'ಹೆಚ್ಚು';

  @override
  String get sortByPriority => 'ಆದ್ಯತೆಯ ಪ್ರಕಾರ ವಿಂಗಡಿಸಿ';

  @override
  String get note => 'ಟಿಪ್ಪಣಿ';

  @override
  String get searchIncludeNotes => 'ಟಿಪ್ಪಣಿಗಳಲ್ಲಿ ಹುಡುಕಿ';

  @override
  String get dragToReorder => 'ಮರುಕ್ರಮಗೊಳಿಸಲು ಎಳೆಯಿರಿ';

  @override
  String get tags => 'ಟ್ಯಾಗ್‌ಗಳು';

  @override
  String get addTagsHint => 'ಅಲ್ಪವಿರಾಮಗಳಿಂದ ಬೇರ್ಪಡಿಸಿ ಟ್ಯಾಗ್‌ಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get noTagsYet => 'ಇನ್ನೂ ಯಾವುದೇ ಟ್ಯಾಗ್ ಇಲ್ಲ';

  @override
  String get notificationPermissionTitle =>
      'ಬಾಕಿ ದಿನಾಂಕದ ಜ್ಞಾಪನೆಗಳನ್ನು ಆನ್ ಮಾಡಿ';

  @override
  String get notificationPermissionMessage =>
      'ಸಮಯವಿರುವ ಐಟಂನ ಸಮಯ ಬಂದಾಗ Pandoo ನಿಮಗೆ ಜ್ಞಾಪಿಸಬಹುದು. ಜ್ಞಾಪನೆಗಳು ಈ ಸಾಧನದಲ್ಲೇ ಉಳಿಯುತ್ತವೆ.';

  @override
  String get notificationPermissionAction => 'ಅಧಿಸೂಚನೆಗಳನ್ನು ಆನ್ ಮಾಡಿ';

  @override
  String get agendaTitle => 'ಇಂದು ಮತ್ತು ಮುಂಬರುವ';

  @override
  String get todayTab => 'ಇಂದು';

  @override
  String get upcomingTab => 'ಮುಂಬರುವ';

  @override
  String get nothingDueToday => 'ಇಂದು ಏನೂ ಬಾಕಿ ಇಲ್ಲ';

  @override
  String get noUpcomingItems => 'ಮುಂಬರುವ ಐಟಂಗಳಿಲ್ಲ';

  @override
  String get quickAddTitle => 'ತ್ವರಿತ ಸೇರಿಸಿ';

  @override
  String get quickAddHint => 'ಕಾರ್ಯ, ಉದಾ. ನಾಳೆ 17:00';

  @override
  String get quickAddList => 'ಪಟ್ಟಿ';

  @override
  String get quickAddNoDate => 'ದಿನಾಂಕವಿಲ್ಲ';

  @override
  String get quickAddSave => 'ಸೇರಿಸಿ';

  @override
  String get customizeList => 'ಪಟ್ಟಿಯನ್ನು ಕಸ್ಟಮೈಸ್ ಮಾಡಿ';

  @override
  String get listIcon => 'ಐಕಾನ್';

  @override
  String get listColor => 'ಬಣ್ಣ';

  @override
  String get listDefault => 'ಡೀಫಾಲ್ಟ್';

  @override
  String get save => 'ಉಳಿಸಿ';

  @override
  String get addSubtask => 'ಉಪಕಾರ್ಯ ಸೇರಿಸಿ';

  @override
  String get completeSubtasksTitle => 'ಉಪಕಾರ್ಯಗಳನ್ನು ಪೂರ್ಣಗೊಳಿಸುವುದೇ?';

  @override
  String get completeSubtasksAll => 'ಉಪಕಾರ್ಯಗಳನ್ನು ಪೂರ್ಣಗೊಳಿಸಿ';

  @override
  String get completeOnlyItem => 'ಈ ಐಟಂ ಮಾತ್ರ';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಉಪಕಾರ್ಯಗಳೂ ಅಳಿಸಲ್ಪಡುತ್ತವೆ.',
      one: '1 ಉಪಕಾರ್ಯವೂ ಅಳಿಸಲ್ಪಡುತ್ತದೆ.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'ಹೋಮ್-ಸ್ಕ್ರೀನ್ ವಿಜೆಟ್';

  @override
  String get widgetSourceLabel => 'ವಿಜೆಟ್ ತೋರಿಸುತ್ತದೆ';

  @override
  String get widgetSourceHint =>
      'Pandoo ತೆರೆದಾಗ ಅಥವಾ ನಿಮ್ಮ ಪಟ್ಟಿಗಳು ಬದಲಾದಾಗ ವಿಜೆಟ್ ನವೀಕರಣಗೊಳ್ಳುತ್ತದೆ.';

  @override
  String get repeat => 'ಪುನರಾವರ್ತಿಸಿ';

  @override
  String get repeatEvery => 'ಪ್ರತಿ';

  @override
  String get repeatDaily => 'ದೈನಂದಿನ';

  @override
  String get repeatWeekly => 'ಸಾಪ್ತಾಹಿಕ';

  @override
  String get repeatMonthly => 'ಮಾಸಿಕ';

  @override
  String get repeatYearly => 'ವಾರ್ಷಿಕ';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಪ್ರತಿ $count ದಿನಗಳಿಗೆ',
      one: 'ಪ್ರತಿದಿನ',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಪ್ರತಿ $count ವಾರಗಳಿಗೆ',
      one: 'ಪ್ರತಿ ವಾರ',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಪ್ರತಿ $count ತಿಂಗಳುಗಳಿಗೆ',
      one: 'ಪ್ರತಿ ತಿಂಗಳು',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಪ್ರತಿ $count ವರ್ಷಗಳಿಗೆ',
      one: 'ಪ್ರತಿ ವರ್ಷ',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'ಹೊಸದೇನು';

  @override
  String get copyLink => 'ಲಿಂಕ್ ನಕಲಿಸಿ';

  @override
  String get linkCopied => 'ಲಿಂಕ್ ನಕಲಿಸಲಾಗಿದೆ';

  @override
  String get linkCopyFailed => 'ಲಿಂಕ್ ನಕಲಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
