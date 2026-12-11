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
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'ဆက်တင်များ';

  @override
  String get theme => 'အပြင်အဆင်';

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
  String get firstRunHeadline => 'Pandoo မှ ကြိုဆိုပါတယ်';

  @override
  String get firstRunBody =>
      'သင့်စာရင်းများသည် ဤစက်ပစ္စည်းပေါ်တွင် ရှိနေပါသည်။ အောက်တွင် တစ်ခုဖန်တီးပြီး ၎င်း၏မီနူးမှ ပင်ထိုးခြင်း၊ အမည်ပြောင်းခြင်း သို့မဟုတ် ဖျက်ခြင်း ပြုလုပ်နိုင်ပါသည်။';

  @override
  String get firstRunCreateList => 'ပထမဆုံးစာရင်း ဖန်တီးပါ';

  @override
  String get firstRunSample => 'နမူနာစာရင်းဖြင့် စတင်ပါ';

  @override
  String get sampleListName => 'ကုန်ခြောက်';

  @override
  String get sampleItemMilk => 'နို့';

  @override
  String get sampleItemEggs => 'ကြက်ဥ';

  @override
  String get sampleItemBread => 'ပေါင်မုန့်';

  @override
  String get firstRunSkip => 'ကျော်မည်';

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
  String get noResultsTitle => 'ရလဒ်များ မရှိပါ';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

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
  String get widgetSectionTitle => 'Home-screen widget';

  @override
  String get widgetSourceLabel => 'Widget shows';

  @override
  String get widgetSourceHint =>
      'The widget updates when Pandoo opens or your lists change.';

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
}
