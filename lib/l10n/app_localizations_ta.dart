// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'பாண்டூ';

  @override
  String get renameList => 'பட்டியலை மறுபெயரிடு';

  @override
  String get listName => 'பட்டியல் பெயர்';

  @override
  String get cancel => 'ரத்து செய்';

  @override
  String get rename => 'மறுபெயரிடு';

  @override
  String get delete => 'நீக்கு';

  @override
  String get deleteList => 'பட்டியலை நீக்கு';

  @override
  String deleteConfirmation(Object listTitle) {
    return '\"$listTitle\" ஐ நீக்க விரும்புகிறீர்களா?';
  }

  @override
  String get cleanCompleted => 'முடிந்த உருப்படிகளை அழி';

  @override
  String get cleanConfirmation =>
      'இந்த பட்டியலில் உள்ள அனைத்து முடிந்த உருப்படிகளையும் நீக்கவா?';

  @override
  String get clean => 'அழி';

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
  String get settings => 'அமைப்புகள்';

  @override
  String get theme => 'தீம்';

  @override
  String get system => 'சிஸ்டம்';

  @override
  String get light => 'வெளிச்சம்';

  @override
  String get dark => 'இருள்';

  @override
  String get close => 'மூடு';

  @override
  String get listExists => 'பட்டியல் ஏற்கனவே உள்ளது';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' ஏற்கனவே உள்ளது';
  }

  @override
  String get addNewList => 'புதிய பட்டியலைச் சேர்...';

  @override
  String get addNewItem => 'புதிய உருப்படியைச் சேர்...';

  @override
  String get language => 'மொழி';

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
  String get importBackup => 'காப்புப்பிரதியை இறக்குமதி செய்';

  @override
  String get importPreviewTitle => 'காப்புப்பிரதியை இறக்குமதி செய்';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'இந்த காப்புப்பிரதியில் $lists பட்டியல்களும் $items உருப்படிகளும் உள்ளன.\n$newLists பட்டியல்கள் புதியவை, $replacedLists ஏற்கனவே உள்ளன.\n$newItems உருப்படிகள் புதியவை, $replacedItems ஏற்கனவே உள்ளன.';
  }

  @override
  String get importReplaceHint =>
      'மாற்றீடு தற்போதைய அனைத்து பட்டியல்களையும் நீக்கும். முதலில் ஒரு காப்புப்பிரதி சேமிக்கப்படும்.';

  @override
  String get importMerge => 'இணை';

  @override
  String get importReplace => 'அனைத்தையும் மாற்று';

  @override
  String get importCompleteTitle => 'இறக்குமதி முடிந்தது';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists பட்டியல்களும் $items உருப்படிகளும் இறக்குமதி செய்யப்பட்டன.';
  }

  @override
  String get importFailedTitle => 'இறக்குமதி தோல்வியடைந்தது';

  @override
  String get importFailedMessage =>
      'காப்புப்பிரதியை இறக்குமதி செய்ய முடியவில்லை. உங்கள் பட்டியல்கள் மாற்றப்படவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get importRestoreFailedMessage =>
      'இறக்குமதி தோல்வியடைந்தது, முந்தைய பட்டியல்களை மீட்டெடுக்க முடியவில்லை. இந்த இறக்குமதிக்கு முன் Pandoo சேமித்த காப்புப்பிரதியை இறக்குமதி செய்யவும்.';

  @override
  String get exportCalendar => 'நாட்காட்டியை ஏற்றுமதி செய்';

  @override
  String get exportCsv => 'CSV ஏற்றுமதி செய்';

  @override
  String get csvFailedMessage => 'கோப்பை எழுத முடியவில்லை. மீண்டும் முயல்க.';

  @override
  String get csvShareFailedMessage =>
      'கோப்பைப் பகிர முடியவில்லை. மீண்டும் முயல்க.';

  @override
  String get encryptExport => 'காப்புப்பிரதியை மறையாக்கு';

  @override
  String get encryptExportWarning =>
      'இழந்த கடவுச்சொற்றொடரை மீட்டெடுக்க வழியில்லை. அதை மறந்துவிட்டால், காப்புப்பிரதியைத் திறக்க முடியாது.';

  @override
  String get passphrase => 'கடவுச்சொற்றொடர்';

  @override
  String get confirmPassphrase => 'கடவுச்சொற்றொடரை உறுதிப்படுத்து';

  @override
  String get passphraseMismatch => 'கடவுச்சொற்றொடர்கள் பொருந்தவில்லை.';

  @override
  String get archive => 'காப்பகம்';

  @override
  String get archiveEmpty => 'காப்பகப்படுத்தப்பட்ட உருப்படிகள் இல்லை';

  @override
  String get restore => 'மீட்டமை';

  @override
  String get permanentDelete => 'நிரந்தரமாக நீக்கு';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" நிரந்தரமாக நீக்கவா? இதை மீளச் செய்ய முடியாது.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$total இல் $completed முடிந்தது';
  }

  @override
  String get firstRunHeadline => 'Pandoo-க்கு வரவேற்கிறோம்';

  @override
  String get firstRunBody =>
      'உங்கள் பட்டியல்கள் இந்தச் சாதனத்திலேயே இருக்கும். கீழே ஒன்றை உருவாக்கி, பிறகு அதன் மெனுவிலிருந்து பின் செய்யவும், மறுபெயரிடவும் அல்லது நீக்கவும்.';

  @override
  String get firstRunCreateList => 'உங்கள் முதல் பட்டியலை உருவாக்கு';

  @override
  String get firstRunSample => 'மாதிரி பட்டியலுடன் தொடங்கு';

  @override
  String get sampleListName => 'மளிகை';

  @override
  String get sampleItemMilk => 'பால்';

  @override
  String get sampleItemEggs => 'முட்டை';

  @override
  String get sampleItemBread => 'ரொட்டி';

  @override
  String get firstRunSkip => 'தவிர்';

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
  String get noResultsTitle => 'முடிவுகள் இல்லை';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'காலக்கெடு';

  @override
  String get dueTime => 'காலக்கெடு நேரம்';

  @override
  String get clearDueDate => 'காலக்கெடுவை அழி';

  @override
  String get sortByDueDate => 'காலக்கெடு வரிசைப்படுத்து';

  @override
  String get showArchived => 'காப்பகப்படுத்தியவற்றைக் காட்டு';

  @override
  String get accentGreen => 'பச்சை';

  @override
  String get accentBlue => 'நீலம்';

  @override
  String get accentPurple => 'ஊதா';

  @override
  String get accentOrange => 'ஆரஞ்சு';

  @override
  String get priority => 'முன்னுரிமை';

  @override
  String get priorityNone => 'எதுவுமில்லை';

  @override
  String get priorityLow => 'குறைவு';

  @override
  String get priorityMedium => 'நடுத்தரம்';

  @override
  String get priorityHigh => 'அதிகம்';

  @override
  String get sortByPriority => 'முன்னுரிமை வாரியாக வரிசைப்படுத்து';

  @override
  String get note => 'குறிப்பு';

  @override
  String get searchIncludeNotes => 'குறிப்புகளில் தேடு';

  @override
  String get dragToReorder => 'மறுவரிசைப்படுத்த இழுக்கவும்';

  @override
  String get tags => 'குறிச்சொற்கள்';

  @override
  String get addTagsHint =>
      'காற்புள்ளிகளால் பிரித்து குறிச்சொற்களைச் சேர்க்கவும்';

  @override
  String get noTagsYet => 'இன்னும் குறிச்சொற்கள் இல்லை';

  @override
  String get notificationPermissionTitle =>
      'நிலுவைத் தேதி நினைவூட்டல்களை இயக்கு';

  @override
  String get notificationPermissionMessage =>
      'நேரத்துடன் கூடிய உருப்படியின் நேரம் வரும்போது Pandoo உங்களை நினைவூட்டும். நினைவூட்டல்கள் இந்தச் சாதனத்திலேயே இருக்கும்.';

  @override
  String get notificationPermissionAction => 'அறிவிப்புகளை இயக்கு';

  @override
  String get agendaTitle => 'இன்று மற்றும் வரவிருக்கும்';

  @override
  String get todayTab => 'இன்று';

  @override
  String get upcomingTab => 'வரவிருக்கும்';

  @override
  String get nothingDueToday => 'இன்று எதுவும் இல்லை';

  @override
  String get noUpcomingItems => 'வரவிருக்கும் உருப்படிகள் இல்லை';

  @override
  String get quickAddTitle => 'விரைவாகச் சேர்';

  @override
  String get quickAddHint => 'பணி, எ.கா. நாளை 17:00';

  @override
  String get quickAddList => 'பட்டியல்';

  @override
  String get quickAddNoDate => 'தேதி இல்லை';

  @override
  String get quickAddSave => 'சேர்';

  @override
  String get customizeList => 'பட்டியலைத் தனிப்பயனாக்கு';

  @override
  String get listIcon => 'ஐகான்';

  @override
  String get listColor => 'நிறம்';

  @override
  String get listDefault => 'இயல்புநிலை';

  @override
  String get save => 'சேமி';

  @override
  String get addSubtask => 'துணைப்பணியைச் சேர்';

  @override
  String get completeSubtasksTitle => 'துணைப்பணிகளை முடிக்கவா?';

  @override
  String get completeSubtasksAll => 'துணைப்பணிகளை முடி';

  @override
  String get completeOnlyItem => 'இந்த உருப்படி மட்டும்';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count துணைப்பணிகளும் நீக்கப்படும்.',
      one: '1 துணைப்பணியும் நீக்கப்படும்.',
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
  String get repeat => 'மீண்டும் செய்';

  @override
  String get repeatEvery => 'ஒவ்வொரு';

  @override
  String get repeatDaily => 'தினசரி';

  @override
  String get repeatWeekly => 'வாராந்திர';

  @override
  String get repeatMonthly => 'மாதாந்திர';

  @override
  String get repeatYearly => 'வருடாந்திர';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ஒவ்வொரு $count நாட்களும்',
      one: 'ஒவ்வொரு நாளும்',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ஒவ்வொரு $count வாரங்களும்',
      one: 'ஒவ்வொரு வாரமும்',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ஒவ்வொரு $count மாதங்களும்',
      one: 'ஒவ்வொரு மாதமும்',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ஒவ்வொரு $count ஆண்டுகளும்',
      one: 'ஒவ்வொரு ஆண்டும்',
    );
    return '$_temp0';
  }
}
