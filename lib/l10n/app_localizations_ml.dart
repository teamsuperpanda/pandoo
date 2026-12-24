// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get appTitle => 'പാണ്ഡു';

  @override
  String get renameList => 'ലിസ്റ്റിന്റെ പേര് മാറ്റുക';

  @override
  String get listName => 'ലിസ്റ്റിന്റെ പേര്';

  @override
  String get cancel => 'റദ്ദാക്കുക';

  @override
  String get rename => 'പേര് മാറ്റുക';

  @override
  String get delete => 'ഇല്ലാതാക്കുക';

  @override
  String get deleteList => 'ലിസ്റ്റ് ഇല്ലാതാക്കുക';

  @override
  String deleteConfirmation(Object listTitle) {
    return '\"$listTitle\" ഇല്ലാതാക്കണമെന്ന് തീർച്ചയാണോ?';
  }

  @override
  String get cleanCompleted => 'പൂർത്തിയായ ഇനങ്ങൾ മായ്ക്കുക';

  @override
  String get cleanConfirmation =>
      'ഈ ലിസ്റ്റിൽ നിന്ന് എല്ലാ പൂർത്തിയായ ഇനങ്ങളും നീക്കം ചെയ്യണോ?';

  @override
  String get clean => 'മായ്ക്കുക';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഇനങ്ങൾ',
      one: '1 ഇനം',
      zero: 'ഇനങ്ങളില്ല',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get theme => 'തീം';

  @override
  String get toggleTheme => 'തീം മാറ്റുക';

  @override
  String get system => 'സിസ്റ്റം';

  @override
  String get light => 'വെളിച്ചം';

  @override
  String get dark => 'ഇരുട്ട്';

  @override
  String get close => 'അടയ്ക്കുക';

  @override
  String get listExists => 'ലിസ്റ്റ് നിലവിലുണ്ട്';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' നിലവിലുണ്ട്';
  }

  @override
  String get addNewList => 'പുതിയ ലിസ്റ്റ് ചേർക്കുക...';

  @override
  String get addNewItem => 'പുതിയ ഇനം ചേർക്കുക...';

  @override
  String get language => 'ഭാഷ';

  @override
  String get nameCannotBeEmpty => 'പേര് ശൂന്യമാകാൻ പാടില്ല';

  @override
  String get pin => 'പിൻ ചെയ്യുക';

  @override
  String get unpin => 'അൺപിൻ ചെയ്യുക';

  @override
  String get animateAddButton => 'ആനിമേഷൻ';

  @override
  String get hapticFeedback => 'ഹാപ്റ്റിക് ഫീഡ്ബാക്ക്';

  @override
  String get searchItems => 'ഇനങ്ങൾ തിരയുക...';

  @override
  String completedItemLabel(Object title) {
    return 'പൂർത്തിയായി: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'പൂർത്തിയായിട്ടില്ല: $title';
  }

  @override
  String get reorderList => 'ലിസ്റ്റിന്റെ ക്രമം മാറ്റുക';

  @override
  String get pinnedList => 'പിൻ ചെയ്ത ലിസ്റ്റ്';

  @override
  String get moreOptions => 'കൂടുതൽ ഓപ്ഷനുകൾ';

  @override
  String get pinnedBoundaryMessage =>
      'പിൻ ചെയ്ത ലിസ്റ്റുകൾ ഏറ്റവും മുകളിൽ നിൽക്കും. പിൻ ചെയ്യാനോ അൺപിൻ ചെയ്യാനോ മെനു ഉപയോഗിക്കുക.';

  @override
  String get about => 'കുറിച്ച്';

  @override
  String versionLabel(Object version) {
    return 'പതിപ്പ് $version';
  }

  @override
  String get builtBy => 'Team Super Panda നിർമ്മിച്ചത്';

  @override
  String get privacy => 'സ്വകാര്യത';

  @override
  String get privacyStatement =>
      'Pandoo എല്ലാം നിങ്ങളുടെ ഉപകരണത്തിൽ തന്നെ സൂക്ഷിക്കുന്നു. അക്കൗണ്ടുകളില്ല, നെറ്റ്‌വർക്ക് അഭ്യർത്ഥനകളില്ല, ടെലിമെട്രിയുമില്ല. നിങ്ങളുടെ ഡാറ്റ ഒരിക്കലും ഉപകരണം വിടുന്നില്ല.';

  @override
  String get thirdPartyLicenses => 'മൂന്നാം കക്ഷി ലൈസൻസുകൾ';

  @override
  String get sourceCode => 'സോഴ്സ് കോഡ്';

  @override
  String get license => 'ലൈസൻസ്';

  @override
  String get mitLicense => 'MIT ലൈസൻസ്';

  @override
  String get settingsErrorTitle => 'ക്രമീകരണം സേവ് ചെയ്യാനായില്ല';

  @override
  String get settingsErrorMessage => 'മാറ്റം പഴയപടിയാക്കി. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get undo => 'പഴയപടിയാക്കുക';

  @override
  String get itemDeleted => 'ഇനം ഇല്ലാതാക്കി';

  @override
  String get completedItemsRemoved => 'പൂർത്തിയായ ഇനങ്ങൾ നീക്കി';

  @override
  String get listDeleted => 'ലിസ്റ്റ് ഇല്ലാതാക്കി';

  @override
  String get storageErrorTitle => 'സേവ് ചെയ്യാനായില്ല';

  @override
  String get storageErrorMessage =>
      'മാറ്റം സേവ് ചെയ്യാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get startupErrorTitle => 'ലോക്കൽ സ്റ്റോറേജ് തുറക്കാനായില്ല';

  @override
  String get startupErrorMessage =>
      'നിങ്ങളുടെ ഡാറ്റ ഇപ്പോഴും ഈ ഉപകരണത്തിൽ തന്നെയുണ്ട്. ആദ്യം വീണ്ടും ശ്രമിക്കുക. വീണ്ടും ശ്രമിച്ചിട്ടും പരാജയപ്പെടുന്നെങ്കിൽ, അവസാന മാർഗമായി ഡയഗ്നോസ്റ്റിക്സ് പകർത്തുക അല്ലെങ്കിൽ ലോക്കൽ ഡാറ്റ റീസെറ്റ് ചെയ്യുക.';

  @override
  String get retry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get copyDiagnostics => 'ഡയഗ്നോസ്റ്റിക്സ് പകർത്തുക';

  @override
  String get diagnosticsCopied => 'ഡയഗ്നോസ്റ്റിക്സ് പകർത്തി';

  @override
  String get resetLocalData => 'ലോക്കൽ ഡാറ്റ റീസെറ്റ് ചെയ്യുക';

  @override
  String get resetConfirmTitle => 'ലോക്കൽ ഡാറ്റ റീസെറ്റ് ചെയ്യണോ?';

  @override
  String get resetConfirmMessage =>
      'ഇത് ഈ ഉപകരണത്തിലെ എല്ലാ ലിസ്റ്റുകളും ക്രമീകരണങ്ങളും ഇല്ലാതാക്കും, പഴയപടിയാക്കാനാകില്ല. ഡാറ്റ വീണ്ടെടുക്കാൻ സഹായം വേണമെങ്കിൽ ആദ്യം ഡയഗ്നോസ്റ്റിക്സ് പകർത്തുക.';

  @override
  String get nameTooLong => 'പേര് 80 അക്ഷരങ്ങളോ അതിൽ കുറവോ ആയിരിക്കണം';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഇനങ്ങൾ വായിക്കാനായില്ല',
      one: '1 ഇനം വായിക്കാനായില്ല',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'മുഴുവൻ ഡാറ്റ ഫയലും വായിക്കാനായില്ല';

  @override
  String get exportRawData => 'അസംസ്കൃത ഡാറ്റ കയറ്റുമതി ചെയ്യുക';

  @override
  String rawDataSaved(String path) {
    return 'അസംസ്കൃത ഡാറ്റ $path എന്നിടത്ത് സേവ് ചെയ്തു';
  }

  @override
  String get rawDataExportFailed =>
      'അസംസ്കൃത ഡാറ്റ സേവ് ചെയ്യാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get deepLinkNotFoundTitle => 'ലിങ്ക് തുറക്കാനായില്ല';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\" എന്ന ലിസ്റ്റ് ഇല്ല';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'ആ ഇനം ഇപ്പോൾ \"$name\" എന്നതിൽ ഇല്ല';
  }

  @override
  String get deepLinkInvalid => 'ഇത് Pandoo ലിങ്ക് അല്ല';

  @override
  String get backup => 'ബാക്കപ്പ്';

  @override
  String get storageUsed => 'ഉപയോഗിച്ച സംഭരണം';

  @override
  String get exportBackup => 'ബാക്കപ്പ് കയറ്റുമതി ചെയ്യുക';

  @override
  String get backupSavedTitle => 'ബാക്കപ്പ് സേവ് ചെയ്തു';

  @override
  String backupSavedMessage(Object path) {
    return '$path എന്നിടത്ത് സേവ് ചെയ്തു';
  }

  @override
  String get backupFailedMessage =>
      'ബാക്കപ്പ് എഴുതാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get importBackup => 'ബാക്കപ്പ് ഇറക്കുമതി ചെയ്യുക';

  @override
  String get importPreviewTitle => 'ബാക്കപ്പ് ഇറക്കുമതി ചെയ്യുക';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'ഈ ബാക്കപ്പിൽ $lists ലിസ്റ്റുകളും $items ഇനങ്ങളും ഉണ്ട്.\n$newLists ലിസ്റ്റുകൾ പുതിയതാണ്, $replacedLists ഇതിനകം ഉണ്ട്.\n$newItems ഇനങ്ങൾ പുതിയതാണ്, $replacedItems ഇതിനകം ഉണ്ട്.';
  }

  @override
  String get importReplaceHint =>
      'മാറ്റിസ്ഥാപിക്കുന്നത് നിലവിലുള്ള എല്ലാ ലിസ്റ്റുകളും ഇല്ലാതാക്കും. ആദ്യം ഒരു ബാക്കപ്പ് സേവ് ചെയ്യും.';

  @override
  String get importMerge => 'ലയിപ്പിക്കുക';

  @override
  String get importReplace => 'എല്ലാം മാറ്റിസ്ഥാപിക്കുക';

  @override
  String get importCompleteTitle => 'ഇറക്കുമതി പൂർത്തിയായി';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists ലിസ്റ്റുകളും $items ഇനങ്ങളും ഇറക്കുമതി ചെയ്തു.';
  }

  @override
  String get importFailedTitle => 'ഇറക്കുമതി പരാജയപ്പെട്ടു';

  @override
  String get importFailedMessage =>
      'ബാക്കപ്പ് ഇറക്കുമതി ചെയ്യാനായില്ല. നിങ്ങളുടെ ലിസ്റ്റുകൾ മാറ്റിയിട്ടില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get importRestoreFailedMessage =>
      'ഇറക്കുമതി പരാജയപ്പെട്ടു, മുൻ ലിസ്റ്റുകൾ പുനഃസ്ഥാപിക്കാനായില്ല. ഈ ഇറക്കുമതിക്ക് മുമ്പ് Pandoo സംരക്ഷിച്ച ബാക്കപ്പ് ഇറക്കുമതി ചെയ്യുക.';

  @override
  String get exportCalendar => 'കലണ്ടർ കയറ്റുമതി ചെയ്യുക';

  @override
  String get exportCsv => 'CSV എക്‌സ്‌പോർട്ട് ചെയ്യുക';

  @override
  String get csvFailedMessage => 'ഫയൽ എഴുതാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get csvShareFailedMessage => 'ഫയൽ പങ്കിടാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get encryptExport => 'ബാക്ക്അപ്പ് എൻക്രിപ്റ്റ് ചെയ്യുക';

  @override
  String get encryptExportWarning =>
      'നഷ്ടപ്പെട്ട പാസ്ഫ്രേസ് വീണ്ടെടുക്കാൻ മാർഗമില്ല. അത് മറന്നാൽ ബാക്ക്അപ്പ് തുറക്കാൻ കഴിയില്ല.';

  @override
  String get passphrase => 'പാസ്ഫ്രേസ്';

  @override
  String get confirmPassphrase => 'പാസ്ഫ്രേസ് സ്ഥിരീകരിക്കുക';

  @override
  String get passphraseMismatch => 'പാസ്ഫ്രേസുകൾ പൊരുത്തപ്പെടുന്നില്ല.';

  @override
  String get archive => 'ആർക്കൈവ്';

  @override
  String get archiveEmpty => 'ആർക്കൈവ് ചെയ്ത ഇനങ്ങളൊന്നുമില്ല';

  @override
  String get allArchivedTitle => 'എല്ലാ ഇനങ്ങളും ആർക്കൈവ് ചെയ്തു';

  @override
  String get restore => 'പുനഃസ്ഥാപിക്കുക';

  @override
  String get permanentDelete => 'ശാശ്വതമായി ഇല്ലാതാക്കുക';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" ശാശ്വതമായി ഇല്ലാതാക്കണോ? ഇത് പഴയപടിയാക്കാനാകില്ല.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$total-ൽ $completed പൂർത്തിയായി';
  }

  @override
  String get onboardingTitle1 => 'Pandoo-ലേക്ക് സ്വാഗതം';

  @override
  String get onboardingBody1 =>
      'ടാസ്ക് ലിസ്റ്റുകൾക്കായി സൗജന്യവും സ്വകാര്യവുമായ ആപ്പ്. അക്കൗണ്ടും ക്ലൗഡും ഇല്ല.';

  @override
  String get onboardingTitle2 =>
      'നിങ്ങളുടെ ലിസ്റ്റുകൾ ഈ ഉപകരണത്തിൽ തന്നെ തുടരും';

  @override
  String get onboardingBody2 =>
      'എല്ലാം പ്രാദേശികമായി സൂക്ഷിക്കുന്നു. എപ്പോൾ വേണമെങ്കിലും ബാക്കപ്പ് കയറ്റുമതി ചെയ്യുക.';

  @override
  String get onboardingTitle3 => 'കാര്യങ്ങൾ വേഗത്തിൽ കണ്ടെത്തുക';

  @override
  String get onboardingBody3 =>
      'ലിസ്റ്റുകളും ടാഗുകളും ഉപയോഗിച്ച് ക്രമീകരിക്കുക. ലിസ്റ്റ് മുകളിൽ നിർത്താൻ പിൻ ചെയ്യുക.';

  @override
  String get onboardingNext => 'അടുത്തത്';

  @override
  String get onboardingStart => 'ആരംഭിക്കുക';

  @override
  String get onboardingSample => 'മാതൃകാ ലിസ്റ്റുമായി ആരംഭിക്കുക';

  @override
  String get onboardingSkip => 'ഒഴിവാക്കുക';

  @override
  String get onboardingSwipeHint => 'കൂടുതൽ കാണാൻ സ്വൈപ്പ് ചെയ്യുക';

  @override
  String get sampleListName => 'പലചരക്ക്';

  @override
  String get sampleItemMilk => 'പാൽ';

  @override
  String get sampleItemEggs => 'മുട്ട';

  @override
  String get sampleItemBread => 'ബ്രെഡ്';

  @override
  String get sampleListAdded => 'മാതൃകാ ലിസ്റ്റ് ചേർത്തു';

  @override
  String get emptyHomeTitle => 'ഇതുവരെ ലിസ്റ്റുകളില്ല';

  @override
  String get emptyHomeBody => 'ആരംഭിക്കാൻ ഒരു ലിസ്റ്റ് സൃഷ്ടിക്കുക.';

  @override
  String get emptyHomeCta => 'ലിസ്റ്റ് സൃഷ്ടിക്കുക';

  @override
  String get emptyListTitle => 'ഇവിടെ ഇതുവരെ ഒന്നുമില്ല';

  @override
  String get emptyListCta => 'ഇനം ചേർക്കുക';

  @override
  String get noResultsTitle => 'ഫലങ്ങളില്ല';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\" മായി പൊരുത്തപ്പെടുന്ന ഇനങ്ങളില്ല';
  }

  @override
  String get clearSearch => 'തിരയൽ മായ്ക്കുക';

  @override
  String get dueDate => 'അവസാന തീയതി';

  @override
  String get dueTime => 'അവസാന സമയം';

  @override
  String get clearDueDate => 'അവസാന തീയതി മായ്ക്കുക';

  @override
  String get sortByDueDate => 'അവസാന തീയതി അനുസരിച്ച് ക്രമീകരിക്കുക';

  @override
  String get showArchived => 'ആർക്കൈവ് ചെയ്തവ കാണിക്കുക';

  @override
  String get accentGreen => 'പച്ച';

  @override
  String get accentBlue => 'നീല';

  @override
  String get accentPurple => 'പർപ്പിൾ';

  @override
  String get accentOrange => 'ഓറഞ്ച്';

  @override
  String get priority => 'മുൻഗണന';

  @override
  String get priorityNone => 'ഒന്നുമില്ല';

  @override
  String get priorityLow => 'കുറഞ്ഞത്';

  @override
  String get priorityMedium => 'ഇടത്തരം';

  @override
  String get priorityHigh => 'ഉയർന്നത്';

  @override
  String get sortByPriority => 'മുൻഗണന അനുസരിച്ച് അടുക്കുക';

  @override
  String get note => 'കുറിപ്പ്';

  @override
  String get searchIncludeNotes => 'കുറിപ്പുകളിൽ തിരയുക';

  @override
  String get dragToReorder => 'പുനഃക്രമീകരിക്കാൻ വലിച്ചിടുക';

  @override
  String get tags => 'ടാഗുകൾ';

  @override
  String get addTagsHint => 'കോമകൾ ഉപയോഗിച്ച് വേർതിരിച്ച് ടാഗുകൾ ചേർക്കുക';

  @override
  String get noTagsYet => 'ഇതുവരെ ടാഗുകളില്ല';

  @override
  String get notificationPermissionTitle =>
      'സമയപരിധി ഓർമ്മപ്പെടുത്തലുകൾ ഓണാക്കുക';

  @override
  String get notificationPermissionMessage =>
      'സമയമുള്ള ഒരു ഇനത്തിന്റെ സമയം വരുമ്പോൾ Pandoo നിങ്ങളെ ഓർമ്മിപ്പിക്കും. ഓർമ്മപ്പെടുത്തലുകൾ ഈ ഉപകരണത്തിൽ തന്നെ നിലനിൽക്കും.';

  @override
  String get notificationPermissionAction => 'അറിയിപ്പുകൾ ഓണാക്കുക';

  @override
  String get agendaTitle => 'ഇന്നും വരാനിരിക്കുന്നതും';

  @override
  String get todayTab => 'ഇന്ന്';

  @override
  String get upcomingTab => 'വരാനിരിക്കുന്നത്';

  @override
  String get nothingDueToday => 'ഇന്ന് ഒന്നും ബാക്കിയില്ല';

  @override
  String get noUpcomingItems => 'വരാനിരിക്കുന്ന ഇനങ്ങളില്ല';

  @override
  String get quickAddTitle => 'വേഗത്തിൽ ചേർക്കുക';

  @override
  String get quickAddHint => 'ജോലി, ഉദാ. നാളെ 17:00';

  @override
  String get quickAddList => 'പട്ടിക';

  @override
  String get quickAddNoDate => 'തീയതിയില്ല';

  @override
  String get quickAddSave => 'ചേർക്കുക';

  @override
  String get customizeList => 'ലിസ്റ്റ് ഇഷ്ടാനുസൃതമാക്കുക';

  @override
  String get listIcon => 'ഐക്കൺ';

  @override
  String get listColor => 'നിറം';

  @override
  String get listDefault => 'സ്ഥിരസ്ഥിതി';

  @override
  String get save => 'സംരക്ഷിക്കുക';

  @override
  String get addSubtask => 'ഉപടാസ്ക് ചേർക്കുക';

  @override
  String get completeSubtasksTitle => 'ഉപടാസ്കുകൾ പൂർത്തിയാക്കണോ?';

  @override
  String get completeSubtasksAll => 'ഉപടാസ്കുകൾ പൂർത്തിയാക്കുക';

  @override
  String get completeOnlyItem => 'ഈ ഇനം മാത്രം';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഉപടാസ്കുകളും ഇല്ലാതാക്കും.',
      one: '1 ഉപടാസ്കും ഇല്ലാതാക്കും.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'ഹോം-സ്ക്രീൻ വിജറ്റ്';

  @override
  String get widgetSourceLabel => 'വിജറ്റ് കാണിക്കുന്നത്';

  @override
  String get widgetSourceHint =>
      'Pandoo തുറക്കുമ്പോഴോ നിങ്ങളുടെ ലിസ്റ്റുകൾ മാറുമ്പോഴോ വിജറ്റ് പുതുക്കും.';

  @override
  String get repeat => 'ആവർത്തിക്കുക';

  @override
  String get repeatEvery => 'ഓരോ';

  @override
  String get repeatDaily => 'ദിവസേന';

  @override
  String get repeatWeekly => 'പ്രതിവാരം';

  @override
  String get repeatMonthly => 'പ്രതിമാസം';

  @override
  String get repeatYearly => 'പ്രതിവർഷം';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ഓരോ $count ദിവസവും',
      one: 'എല്ലാ ദിവസവും',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ഓരോ $count ആഴ്ചയും',
      one: 'എല്ലാ ആഴ്ചയും',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ഓരോ $count മാസവും',
      one: 'എല്ലാ മാസവും',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ഓരോ $count വർഷവും',
      one: 'എല്ലാ വർഷവും',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'പുതിയത്';

  @override
  String get copyLink => 'ലിങ്ക് പകർത്തുക';

  @override
  String get linkCopied => 'ലിങ്ക് പകർത്തി';

  @override
  String get linkCopyFailed => 'ലിങ്ക് പകർത്താനായില്ല';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
