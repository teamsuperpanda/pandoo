// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Burmese (`my`).
class AppLocalizationsMy extends AppLocalizations {
  AppLocalizationsMy([String locale = 'my']) : super(locale);

  @override
  String get appTitle => 'ပန်ဒူး';

  @override
  String get renameList => 'စာရင်းအမည်ပြောင်းရန်';

  @override
  String get listName => 'စာရင်းအမည်';

  @override
  String get cancel => 'ပယ်ဖျက်ရန်';

  @override
  String get rename => 'အမည်ပြောင်းရန်';

  @override
  String get delete => 'ဖျက်ရန်';

  @override
  String get deleteList => 'စာရင်းဖျက်ရန်';

  @override
  String deleteConfirmation(Object listTitle) {
    return '\"$listTitle\" ကို ဖျက်ရန် သေချာပါသလား?';
  }

  @override
  String get cleanCompleted => 'ပြီးဆုံးသွားသောအရာများကို ရှင်းလင်းရန်';

  @override
  String get cleanConfirmation =>
      'ဤစာရင်းမှ ပြီးဆုံးသွားသောအရာအားလုံးကို ဖယ်ရှားမလား?';

  @override
  String get clean => 'ရှင်းလင်းရန်';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'အရာ $count ခု',
      one: 'အရာ 1 ခု',
      zero: 'အရာ မရှိပါ',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'ဆက်တင်များ';

  @override
  String get theme => 'အပြင်အဆင်';

  @override
  String get toggleTheme => 'အပြင်အဆင် ပြောင်းရန်';

  @override
  String get system => 'စနစ်';

  @override
  String get light => 'အလင်း';

  @override
  String get dark => 'အမှောင်';

  @override
  String get close => 'ပိတ်ရန်';

  @override
  String get listExists => 'စာရင်းရှိပြီးသားဖြစ်သည်';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' ရှိပြီးသားဖြစ်သည်';
  }

  @override
  String get addNewList => 'စာရင်းအသစ်ထည့်ရန်...';

  @override
  String get addNewItem => 'အရာအသစ်ထည့်ရန်...';

  @override
  String get language => 'ဘာသာစကား';

  @override
  String get nameCannotBeEmpty => 'အမည် ဗလာမဖြစ်ရပါ';

  @override
  String get pin => 'ပင်ထိုးရန်';

  @override
  String get unpin => 'ပင်ဖြုတ်ရန်';

  @override
  String get animateAddButton => 'အန်နီမေးရှင်း';

  @override
  String get hapticFeedback => 'ထိတွေ့မှု တုံ့ပြန်ချက်';

  @override
  String get searchItems => 'အရာများရှာဖွေရန်...';

  @override
  String completedItemLabel(Object title) {
    return 'ပြီးစီး: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'မပြီးစီး: $title';
  }

  @override
  String get reorderList => 'စာရင်းကို အစီအစဉ်ပြန်ချိန်ရန်';

  @override
  String get pinnedList => 'ပင်ထိုးထားသော စာရင်း';

  @override
  String get moreOptions => 'နောက်ထပ်ရွေးချယ်စရာများ';

  @override
  String get pinnedBoundaryMessage =>
      'ပင်ထိုးထားသော စာရင်းများသည် အပေါ်ဆုံးတွင် ရှိနေပါသည်။ ပင်ထိုးရန် သို့မဟုတ် ပင်ဖြုတ်ရန် မီနူးကို အသုံးပြုပါ။';

  @override
  String get about => 'အကြောင်း';

  @override
  String versionLabel(Object version) {
    return 'ဗားရှင်း $version';
  }

  @override
  String get builtBy => 'Team Super Panda မှ ဖန်တီးသည်';

  @override
  String get privacy => 'ကိုယ်ရေးအချက်အလက်';

  @override
  String get privacyStatement =>
      'Pandoo သည် အားလုံးကို ဤစက်ပစ္စည်းပေါ်တွင် သိမ်းဆည်းထားသည်။ အကောင့်မရှိ၊ ကွန်ရက်တောင်းဆိုမှုမရှိ၊ တယ်လီမီတာလည်း မရှိပါ။ သင့်ဒေတာသည် စက်ပစ္စည်းမှ ဘယ်တော့မှ ထွက်ခွာမည်မဟုတ်ပါ။';

  @override
  String get thirdPartyLicenses => 'တတိယပါတီ လိုင်စင်များ';

  @override
  String get sourceCode => 'ရင်းမြစ်ကုဒ်';

  @override
  String get license => 'လိုင်စင်';

  @override
  String get mitLicense => 'MIT လိုင်စင်';

  @override
  String get settingsErrorTitle => 'ဆက်တင်ကို သိမ်းဆည်း၍ မရပါ';

  @override
  String get settingsErrorMessage =>
      'ပြောင်းလဲမှုကို နောက်ပြန်ပြောင်းလိုက်ပါပြီ။ ထပ်စမ်းကြည့်ပါ။';

  @override
  String get undo => 'ပြန်လုပ်ရန်';

  @override
  String get itemDeleted => 'အရာကို ဖျက်ပြီးပါပြီ';

  @override
  String get completedItemsRemoved =>
      'ပြီးဆုံးသွားသော အရာများကို ဖယ်ရှားပြီးပါပြီ';

  @override
  String get listDeleted => 'စာရင်းကို ဖျက်ပြီးပါပြီ';

  @override
  String get storageErrorTitle => 'သိမ်းဆည်း၍ မရပါ';

  @override
  String get storageErrorMessage =>
      'ပြောင်းလဲမှုကို သိမ်းဆည်း၍ မရပါ။ ထပ်စမ်းကြည့်ပါ။';

  @override
  String get startupErrorTitle => 'စက်တွင်းသိုလှောင်မှုကို ဖွင့်၍ မရပါ';

  @override
  String get startupErrorMessage =>
      'သင့်ဒေတာသည် ဤစက်ပစ္စည်းပေါ်တွင် ရှိနေဆဲပါ။ ဦးစွာ ထပ်စမ်းကြည့်ပါ။ ထပ်ခါတလဲလဲ စမ်းကြည့်သော်လည်း မအောင်မြင်ပါက နောက်ဆုံးနည်းလမ်းအဖြစ် ဒိုင်ယာဂနော့စတစ်များကို ကူးယူပါ သို့မဟုတ် စက်တွင်းဒေတာကို ပြန်လည်သတ်မှတ်ပါ။';

  @override
  String get retry => 'ထပ်စမ်းကြည့်ရန်';

  @override
  String get copyDiagnostics => 'ဒိုင်ယာဂနော့စတစ်များကို ကူးယူရန်';

  @override
  String get diagnosticsCopied => 'ဒိုင်ယာဂနော့စတစ်များ ကူးယူပြီးပါပြီ';

  @override
  String get resetLocalData => 'စက်တွင်းဒေတာကို ပြန်လည်သတ်မှတ်ရန်';

  @override
  String get resetConfirmTitle => 'စက်တွင်းဒေတာကို ပြန်လည်သတ်မှတ်မလား?';

  @override
  String get resetConfirmMessage =>
      'ဤလုပ်ဆောင်ချက်သည် ဤစက်ပစ္စည်းပေါ်ရှိ စာရင်းအားလုံးနှင့် ဆက်တင်အားလုံးကို ဖျက်ပစ်မည်ဖြစ်ပြီး ပြန်လည်မရယူနိုင်ပါ။ ဒေတာပြန်လည်ရယူရန် အကူအညီလိုပါက ဦးစွာ ဒိုင်ယာဂနော့စတစ်များကို ကူးယူထားပါ။';

  @override
  String get nameTooLong => 'အမည်သည် စာလုံး 80 လုံး သို့မဟုတ် ထိုထက်နည်းရမည်';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'အရာ $count ခုကို ဖတ်၍ မရပါ',
      one: 'အရာ 1 ခုကို ဖတ်၍ မရပါ',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'ဒေတာဖိုင်တစ်ခုလုံးကို ဖတ်၍ မရပါ';

  @override
  String get exportRawData => 'အကြမ်းဒေတာ တင်ပို့ရန်';

  @override
  String rawDataSaved(String path) {
    return 'အကြမ်းဒေတာကို $path သို့ သိမ်းဆည်းပြီးပါပြီ';
  }

  @override
  String get rawDataExportFailed =>
      'အကြမ်းဒေတာကို သိမ်းဆည်း၍ မရပါ။ ထပ်စမ်းကြည့်ပါ။';

  @override
  String get deepLinkNotFoundTitle => 'လင့်ခ်ကို ဖွင့်၍ မရပါ';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\" အမည်ရှိ စာရင်း မရှိပါ';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'ထိုအရာသည် \"$name\" တွင် မရှိတော့ပါ';
  }

  @override
  String get deepLinkInvalid => '၎င်းသည် Pandoo လင့်ခ် မဟုတ်ပါ';

  @override
  String get backup => 'အရန်သိမ်းဆည်းမှု';

  @override
  String get storageUsed => 'အသုံးပြုထားသော သိုလှောင်မှု';

  @override
  String get exportBackup => 'အရန်ကူးချက် တင်ပို့ရန်';

  @override
  String get backupSavedTitle => 'အရန်ကူးချက် သိမ်းဆည်းပြီးပါပြီ';

  @override
  String backupSavedMessage(Object path) {
    return '$path သို့ သိမ်းဆည်းပြီးပါပြီ';
  }

  @override
  String get backupFailedMessage => 'အရန်ကူးချက်ကို ရေး၍ မရပါ။ ထပ်စမ်းကြည့်ပါ။';

  @override
  String get importBackup => 'အရန်မိတ္တူ တင်သွင်းရန်';

  @override
  String get importPreviewTitle => 'အရန်မိတ္တူ တင်သွင်းရန်';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'ဤအရန်မိတ္တူတွင် စာရင်း $lists ခုနှင့် ပစ္စည်း $items ခု ရှိသည်။\nစာရင်း $newLists ခုသည် အသစ်ဖြစ်ပြီး $replacedLists ခု ရှိပြီးဖြစ်သည်။\nပစ္စည်း $newItems ခုသည် အသစ်ဖြစ်ပြီး $replacedItems ခု ရှိပြီးဖြစ်သည်။';
  }

  @override
  String get importReplaceHint =>
      'အစားထိုးခြင်းသည် လက်ရှိစာရင်းအားလုံးကို ဖျက်ပစ်သည်။ ဦးစွာ အရန်မိတ္တူကို သိမ်းဆည်းသည်။';

  @override
  String get importMerge => 'ပေါင်းစည်းရန်';

  @override
  String get importReplace => 'အားလုံး အစားထိုးရန်';

  @override
  String get importCompleteTitle => 'တင်သွင်းမှု ပြီးစီးသည်';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'စာရင်း $lists ခုနှင့် ပစ္စည်း $items ခုကို တင်သွင်းပြီးပါပြီ။';
  }

  @override
  String get importFailedTitle => 'တင်သွင်းမှု မအောင်မြင်ပါ';

  @override
  String get importFailedMessage =>
      'အရန်ကူးချက်ကို တင်သွင်း၍ မရပါ။ သင့်စာရင်းများ မပြောင်းလဲပါ။ ထပ်စမ်းကြည့်ပါ။';

  @override
  String get importRestoreFailedMessage =>
      'တင်သွင်းမှု မအောင်မြင်ဘဲ ယခင်စာရင်းများကို ပြန်လည်မရယူနိုင်ပါ။ ဤတင်သွင်းမှုမတိုင်မီ Pandoo သိမ်းဆည်းထားသော အရန်ကူးချက်ကို တင်သွင်းပါ။';

  @override
  String get exportCalendar => 'ပြက္ခဒိန် တင်ပို့ရန်';

  @override
  String get exportCsv => 'CSV တင်ပို့ရန်';

  @override
  String get csvFailedMessage => 'ဖိုင်ကို ရေးသား၍ မရပါ။ ထပ်စမ်းကြည့်ပါ။';

  @override
  String get csvShareFailedMessage => 'ဖိုင်ကို မျှဝေ၍ မရပါ။ ထပ်စမ်းကြည့်ပါ။';

  @override
  String get encryptExport => 'အရန်သိမ်းဆည်းမှုကို ကုဒ်ဝှက်ပါ';

  @override
  String get encryptExportWarning =>
      'ပျောက်ဆုံးသွားသော စကားဝှက်ကို ပြန်လည်ရယူရန် နည်းလမ်းမရှိပါ။ မေ့သွားပါက အရန်သိမ်းဆည်းမှုကို ဖွင့်၍မရပါ။';

  @override
  String get passphrase => 'စကားဝှက်';

  @override
  String get confirmPassphrase => 'စကားဝှက်ကို အတည်ပြုပါ';

  @override
  String get passphraseMismatch => 'စကားဝှက်များ မကိုက်ညီပါ။';

  @override
  String get archive => 'မော်ကွန်း';

  @override
  String get archiveEmpty => 'မော်ကွန်းတင်ထားသော အရာများ မရှိပါ';

  @override
  String get allArchivedTitle => 'အရာများအားလုံး မော်ကွန်းတင်ထားပါသည်';

  @override
  String get restore => 'ပြန်လည်ရယူရန်';

  @override
  String get permanentDelete => 'အပြီးအပိုင် ဖျက်ပါ';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" ကို အပြီးအပိုင် ဖျက်မလား။ ဤလုပ်ဆောင်ချက်ကို ပြန်လည်မရနိုင်ပါ။';
  }

  @override
  String listProgress(int completed, int total) {
    return '$total ခုအနက် $completed ခု ပြီးစီးပါပြီ';
  }

  @override
  String get onboardingTitle1 => 'Pandoo မှ ကြိုဆိုပါတယ်';

  @override
  String get onboardingBody1 =>
      'အခမဲ့ဖြစ်ပြီး ကိုယ်ပိုင်သော အလုပ်စာရင်းအက်ပ်ဖြစ်သည်။ အကောင့်မရှိ၊ ကလောက်မရှိ။';

  @override
  String get onboardingTitle2 =>
      'သင့်စာရင်းများသည် ဤစက်ပစ္စည်းပေါ်တွင် ရှိနေပါသည်';

  @override
  String get onboardingBody2 =>
      'အားလုံးကို စက်တွင်းတွင် သိမ်းဆည်းထားသည်။ အချိန်မရွေး အရန်ကူးချက် တင်ပို့နိုင်သည်။';

  @override
  String get onboardingTitle3 => 'အရာများကို လျင်မြန်စွာ ရှာပါ';

  @override
  String get onboardingBody3 =>
      'စာရင်းများနှင့် တဂ်များဖြင့် စီစဉ်ပါ။ စာရင်းကို အပေါ်တွင် ထားရန် ပင်ထိုးပါ။';

  @override
  String get onboardingNext => 'နောက်တစ်ခု';

  @override
  String get onboardingStart => 'စတင်ရန်';

  @override
  String get onboardingSample => 'နမူနာစာရင်းဖြင့် စတင်ပါ';

  @override
  String get onboardingSkip => 'ကျော်မည်';

  @override
  String get onboardingSwipeHint => 'ပိုမိုကြည့်ရှုရန် ပွတ်ဆွဲပါ';

  @override
  String get sampleListName => 'ကုန်ခြောက်';

  @override
  String get sampleItemMilk => 'နို့';

  @override
  String get sampleItemEggs => 'ကြက်ဥ';

  @override
  String get sampleItemBread => 'ပေါင်မုန့်';

  @override
  String get sampleListAdded => 'နမူနာစာရင်း ထည့်ပြီးပါပြီ';

  @override
  String get emptyHomeTitle => 'စာရင်း မရှိသေးပါ';

  @override
  String get emptyHomeBody => 'စတင်ရန် စာရင်းတစ်ခု ဖန်တီးပါ။';

  @override
  String get emptyHomeCta => 'စာရင်းဖန်တီးရန်';

  @override
  String get emptyListTitle => 'ဤနေရာတွင် ဘာမှမရှိသေးပါ';

  @override
  String get emptyListCta => 'အရာထည့်ရန်';

  @override
  String get noResultsTitle => 'ရလဒ်များ မရှိပါ';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\" နှင့် ကိုက်ညီသော အရာ မရှိပါ';
  }

  @override
  String get clearSearch => 'ရှာဖွေမှုကို ရှင်းလင်းရန်';

  @override
  String get dueDate => 'သတ်မှတ်ရက်';

  @override
  String get dueTime => 'သတ်မှတ်ချိန်';

  @override
  String get clearDueDate => 'သတ်မှတ်ရက် ရှင်းလင်းရန်';

  @override
  String get sortByDueDate => 'သတ်မှတ်ရက်အလိုက် စီရန်';

  @override
  String get showArchived => 'သိမ်းဆည်းထားသည်များကို ပြရန်';

  @override
  String get accentGreen => 'အစိမ်း';

  @override
  String get accentBlue => 'အပြာ';

  @override
  String get accentPurple => 'ခရမ်းရောင်';

  @override
  String get accentOrange => 'လိမ္မော်';

  @override
  String get priority => 'ဦးစားပေး';

  @override
  String get priorityNone => 'မရှိ';

  @override
  String get priorityLow => 'နိမ့်';

  @override
  String get priorityMedium => 'အလယ်အလတ်';

  @override
  String get priorityHigh => 'မြင့်';

  @override
  String get sortByPriority => 'ဦးစားပေးအလိုက် စီရန်';

  @override
  String get note => 'မှတ်စု';

  @override
  String get searchIncludeNotes => 'မှတ်စုများတွင် ရှာဖွေ';

  @override
  String get dragToReorder => 'အစီအစဉ်ပြန်ချိန်ရန် ဆွဲပါ';

  @override
  String get tags => 'တဂ်များ';

  @override
  String get addTagsHint => 'တဂ်များကို ကော်မာဖြင့် ခွဲ၍ ထည့်ပါ';

  @override
  String get noTagsYet => 'တဂ်များ မရှိသေးပါ';

  @override
  String get notificationPermissionTitle =>
      'သတ်မှတ်ရက်သတိပေးချက်များကို ဖွင့်ပါ';

  @override
  String get notificationPermissionMessage =>
      'အချိန်ပါသော အကြောင်းအရာတစ်ခု၏ အချိန်ရောက်သောအခါ Pandoo က သင့်ကို သတိပေးနိုင်သည်။ သတိပေးချက်များသည် ဤစက်ပစ္စည်းပေါ်တွင်သာ ရှိသည်။';

  @override
  String get notificationPermissionAction => 'အသိပေးချက်များကို ဖွင့်ပါ';

  @override
  String get agendaTitle => 'ယနေ့နှင့် လာမည့်';

  @override
  String get todayTab => 'ယနေ့';

  @override
  String get upcomingTab => 'လာမည့်';

  @override
  String get nothingDueToday => 'ယနေ့ ဘာမှမရှိပါ';

  @override
  String get noUpcomingItems => 'လာမည့်အရာများ မရှိပါ';

  @override
  String get quickAddTitle => 'အမြန်ထည့်ရန်';

  @override
  String get quickAddHint => 'လုပ်ငန်း၊ ဥပမာ မနက်ဖြန် 17:00';

  @override
  String get quickAddList => 'စာရင်း';

  @override
  String get quickAddNoDate => 'ရက်စွဲမရှိ';

  @override
  String get quickAddSave => 'ထည့်ရန်';

  @override
  String get customizeList => 'စာရင်းကို စိတ်ကြိုက်ပြင်ဆင်ရန်';

  @override
  String get listIcon => 'အိုင်ကွန်';

  @override
  String get listColor => 'အရောင်';

  @override
  String get listDefault => 'မူလ';

  @override
  String get save => 'သိမ်းရန်';

  @override
  String get addSubtask => 'ခွဲတာဝန် ထည့်ရန်';

  @override
  String get completeSubtasksTitle => 'ခွဲတာဝန်များ ပြီးစီးမည်လား။';

  @override
  String get completeSubtasksAll => 'ခွဲတာဝန်များ ပြီးစီးရန်';

  @override
  String get completeOnlyItem => 'ဤအရာသာ';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ခွဲတာဝန် $count ခုလည်း ဖျက်ပါမည်။',
      one: 'ခွဲတာဝန် 1 ခုလည်း ဖျက်ပါမည်။',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'မူလစာမျက်နှာ ဝစ်ဂျက်';

  @override
  String get widgetSourceLabel => 'ဝစ်ဂျက်က ပြသသည်မှာ';

  @override
  String get widgetSourceHint =>
      'Pandoo ဖွင့်သည့်အခါ သို့မဟုတ် သင့်စာရင်းများ ပြောင်းလဲသည့်အခါ ဝစ်ဂျက် အပ်ဒိတ်ဖြစ်သည်။';

  @override
  String get repeat => 'ထပ်ကျော့ရန်';

  @override
  String get repeatEvery => 'တိုင်း';

  @override
  String get repeatDaily => 'နေ့စဉ်';

  @override
  String get repeatWeekly => 'အပတ်စဉ်';

  @override
  String get repeatMonthly => 'လစဉ်';

  @override
  String get repeatYearly => 'နှစ်စဉ်';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ရက်တိုင်း',
      one: 'နေ့တိုင်း',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ပတ်တိုင်း',
      one: 'အပတ်တိုင်း',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count လတိုင်း',
      one: 'လတိုင်း',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count နှစ်တိုင်း',
      one: 'နှစ်တိုင်း',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'အသစ်များ';

  @override
  String get copyLink => 'လင့်ခ်ကို ကူးယူရန်';

  @override
  String get linkCopied => 'လင့်ခ်ကို ကူးယူပြီးပါပြီ';

  @override
  String get linkCopyFailed => 'လင့်ခ်ကို ကူးယူ၍ မရပါ';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
