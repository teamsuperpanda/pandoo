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
      other: '$count உருப்படிகள்',
      one: '1 உருப்படி',
      zero: 'உருப்படிகள் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'அமைப்புகள்';

  @override
  String get theme => 'தீம்';

  @override
  String get toggleTheme => 'தீம் மாற்று';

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
  String get nameCannotBeEmpty => 'பெயர் காலியாக இருக்கக்கூடாது';

  @override
  String get pin => 'பின் செய்';

  @override
  String get unpin => 'பின் நீக்கு';

  @override
  String get animateAddButton => 'அனிமேஷன்';

  @override
  String get hapticFeedback => 'ஹாப்டிக் பின்னூட்டம்';

  @override
  String get searchItems => 'உருப்படிகளைத் தேடு...';

  @override
  String completedItemLabel(Object title) {
    return 'முடிந்தது: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'முடியவில்லை: $title';
  }

  @override
  String get reorderList => 'பட்டியலின் வரிசையை மாற்று';

  @override
  String get pinnedList => 'பின் செய்யப்பட்ட பட்டியல்';

  @override
  String get moreOptions => 'மேலும் விருப்பங்கள்';

  @override
  String get pinnedBoundaryMessage =>
      'பின் செய்யப்பட்ட பட்டியல்கள் மேலேயே இருக்கும். பின் செய்யவோ நீக்கவோ மெனுவைப் பயன்படுத்தவும்.';

  @override
  String get about => 'பற்றி';

  @override
  String versionLabel(Object version) {
    return 'பதிப்பு $version';
  }

  @override
  String get builtBy => 'Team Super Panda உருவாக்கியது';

  @override
  String get privacy => 'தனியுரிமை';

  @override
  String get privacyStatement =>
      'Pandoo அனைத்தையும் உங்கள் சாதனத்திலேயே சேமிக்கிறது. கணக்குகள் இல்லை, நெட்வொர்க் கோரிக்கைகள் இல்லை, டெலிமெட்ரி இல்லை. உங்கள் தரவு ஒருபோதும் சாதனத்தை விட்டு வெளியேறாது.';

  @override
  String get thirdPartyLicenses => 'மூன்றாம் தரப்பு உரிமங்கள்';

  @override
  String get sourceCode => 'மூலக் குறியீடு';

  @override
  String get license => 'உரிமம்';

  @override
  String get mitLicense => 'MIT உரிமம்';

  @override
  String get settingsErrorTitle => 'அமைப்பைச் சேமிக்க முடியவில்லை';

  @override
  String get settingsErrorMessage => 'மாற்றம் மாற்றப்பட்டது. மீண்டும் முயல்க.';

  @override
  String get undo => 'செயல்நீக்கு';

  @override
  String get itemDeleted => 'உருப்படி நீக்கப்பட்டது';

  @override
  String get completedItemsRemoved => 'முடிந்த உருப்படிகள் நீக்கப்பட்டன';

  @override
  String get listDeleted => 'பட்டியல் நீக்கப்பட்டது';

  @override
  String get storageErrorTitle => 'சேமிக்க முடியவில்லை';

  @override
  String get storageErrorMessage =>
      'மாற்றத்தைச் சேமிக்க முடியவில்லை. மீண்டும் முயல்க.';

  @override
  String get startupErrorTitle => 'உள்ளூர் சேமிப்பைத் திறக்க முடியவில்லை';

  @override
  String get startupErrorMessage =>
      'உங்கள் தரவு இன்னும் இந்தச் சாதனத்திலேயே உள்ளது. முதலில் மீண்டும் முயல்க. மீண்டும் முயன்றும் தொடர்ந்து தோல்வியடைந்தால், கடைசி வழியாக டயக்னோஸ்டிக்ஸை நகலெடுக்கவும் அல்லது உள்ளூர் தரவை மீட்டமைக்கவும்.';

  @override
  String get retry => 'மீண்டும் முயல்க';

  @override
  String get copyDiagnostics => 'டயக்னோஸ்டிக்ஸை நகலெடு';

  @override
  String get diagnosticsCopied => 'டயக்னோஸ்டிக்ஸ் நகலெடுக்கப்பட்டது';

  @override
  String get resetLocalData => 'உள்ளூர் தரவை மீட்டமை';

  @override
  String get resetConfirmTitle => 'உள்ளூர் தரவை மீட்டமைக்கவா?';

  @override
  String get resetConfirmMessage =>
      'இது இந்தச் சாதனத்தில் உள்ள ஒவ்வொரு பட்டியலையும் அமைப்பையும் நீக்கும், மேலும் மீளச் செய்ய முடியாது. தரவை மீட்டெடுக்க உதவி தேவைப்பட்டால், முதலில் டயக்னோஸ்டிக்ஸை நகலெடுக்கவும்.';

  @override
  String get nameTooLong =>
      'பெயர் 80 எழுத்துகள் அல்லது குறைவாக இருக்க வேண்டும்';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உருப்படிகளைப் படிக்க முடியவில்லை',
      one: '1 உருப்படியைப் படிக்க முடியவில்லை',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'முழு தரவுக் கோப்பையும் படிக்க முடியவில்லை';

  @override
  String get exportRawData => 'மூலத் தரவை ஏற்றுமதி செய்';

  @override
  String rawDataSaved(String path) {
    return 'மூலத் தரவு $path இல் சேமிக்கப்பட்டது';
  }

  @override
  String get rawDataExportFailed =>
      'மூலத் தரவைச் சேமிக்க முடியவில்லை. மீண்டும் முயல்க.';

  @override
  String get deepLinkNotFoundTitle => 'இணைப்பைத் திறக்க முடியவில்லை';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\" என்ற பட்டியல் இல்லை';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'அந்த உருப்படி இப்போது \"$name\" இல் இல்லை';
  }

  @override
  String get deepLinkInvalid => 'இது Pandoo இணைப்பு அல்ல';

  @override
  String get backup => 'காப்புப்பிரதி';

  @override
  String get storageUsed => 'பயன்படுத்தப்பட்ட சேமிப்பு';

  @override
  String get exportBackup => 'காப்புப்பிரதியை ஏற்றுமதி செய்';

  @override
  String get backupSavedTitle => 'காப்புப்பிரதி சேமிக்கப்பட்டது';

  @override
  String backupSavedMessage(Object path) {
    return '$path இல் சேமிக்கப்பட்டது';
  }

  @override
  String get backupFailedMessage =>
      'காப்புப்பிரதியை எழுத முடியவில்லை. மீண்டும் முயல்க.';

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
  String get allArchivedTitle =>
      'அனைத்து உருப்படிகளும் காப்பகப்படுத்தப்பட்டுள்ளன';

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
  String get onboardingTitle1 => 'Pandoo-க்கு வரவேற்கிறோம்';

  @override
  String get onboardingBody1 =>
      'பணிகளின் பட்டியல்களுக்கான இலவச, தனிப்பட்ட செயலி. கணக்கு இல்லை, கிளவுட் இல்லை.';

  @override
  String get onboardingTitle2 =>
      'உங்கள் பட்டியல்கள் இந்தச் சாதனத்திலேயே இருக்கும்';

  @override
  String get onboardingBody2 =>
      'எல்லாம் உள்ளூரில் சேமிக்கப்படும். எப்போது வேண்டுமானாலும் காப்புப்பிரதியை ஏற்றுமதி செய்யுங்கள்.';

  @override
  String get onboardingTitle3 => 'பொருட்களை வேகமாகக் கண்டறியுங்கள்';

  @override
  String get onboardingBody3 =>
      'பட்டியல்கள் மற்றும் குறிச்சொற்களால் ஒழுங்குபடுத்துங்கள். பட்டியலை மேலே வைக்க பின் செய்யுங்கள்.';

  @override
  String get onboardingNext => 'அடுத்து';

  @override
  String get onboardingStart => 'தொடங்குங்கள்';

  @override
  String get onboardingSample => 'மாதிரி பட்டியலுடன் தொடங்கு';

  @override
  String get onboardingSkip => 'தவிர்';

  @override
  String get onboardingSwipeHint => 'மேலும் பார்க்க ஸ்வைப் செய்யுங்கள்';

  @override
  String get sampleListName => 'மளிகை';

  @override
  String get sampleItemMilk => 'பால்';

  @override
  String get sampleItemEggs => 'முட்டை';

  @override
  String get sampleItemBread => 'ரொட்டி';

  @override
  String get sampleListAdded => 'மாதிரி பட்டியல் சேர்க்கப்பட்டது';

  @override
  String get emptyHomeTitle => 'இன்னும் பட்டியல்கள் இல்லை';

  @override
  String get emptyHomeBody => 'தொடங்க ஒரு பட்டியலை உருவாக்கு.';

  @override
  String get emptyHomeCta => 'பட்டியலை உருவாக்கு';

  @override
  String get emptyListTitle => 'இங்கே இன்னும் எதுவும் இல்லை';

  @override
  String get emptyListCta => 'உருப்படியைச் சேர்';

  @override
  String get noResultsTitle => 'முடிவுகள் இல்லை';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\" உடன் பொருந்தும் உருப்படிகள் இல்லை';
  }

  @override
  String get clearSearch => 'தேடலை அழி';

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
  String get widgetSectionTitle => 'முகப்புத் திரை விட்ஜெட்';

  @override
  String get widgetSourceLabel => 'விட்ஜெட் காட்டுவது';

  @override
  String get widgetSourceHint =>
      'Pandoo திறக்கும்போதோ உங்கள் பட்டியல்கள் மாறும்போதோ விட்ஜெட் புதுப்பிக்கப்படும்.';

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

  @override
  String get whatsNew => 'புதிதாக என்ன';

  @override
  String get copyLink => 'இணைப்பை நகலெடு';

  @override
  String get linkCopied => 'இணைப்பு நகலெடுக்கப்பட்டது';

  @override
  String get linkCopyFailed => 'இணைப்பை நகலெடுக்க முடியவில்லை';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
