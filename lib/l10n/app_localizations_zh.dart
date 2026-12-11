// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => '重命名列表';

  @override
  String get listName => '列表名称';

  @override
  String get cancel => '取消';

  @override
  String get rename => '重命名';

  @override
  String get delete => '删除';

  @override
  String get deleteList => '删除列表';

  @override
  String deleteConfirmation(Object listTitle) {
    return '确定要删除 \"$listTitle\" 吗？';
  }

  @override
  String get cleanCompleted => '清除已完成项目';

  @override
  String get cleanConfirmation => '是否删除此列表中的所有已完成项目？';

  @override
  String get clean => '清除';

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
  String get settings => '设置';

  @override
  String get theme => '主题';

  @override
  String get system => '系统';

  @override
  String get light => '浅色';

  @override
  String get dark => '深色';

  @override
  String get close => '关闭';

  @override
  String get listExists => '列表已存在';

  @override
  String listExistsMessage(Object name) {
    return '\"$name\" 已存在';
  }

  @override
  String get addNewList => '添加新列表...';

  @override
  String get addNewItem => '添加新项目...';

  @override
  String get language => '语言';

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
  String get importBackup => '导入备份';

  @override
  String get importPreviewTitle => '导入备份';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return '此备份包含 $lists 个列表和 $items 个项目。\n$newLists 个列表是新的，$replacedLists 个已存在。\n$newItems 个项目是新的，$replacedItems 个已存在。';
  }

  @override
  String get importReplaceHint => '替换会删除所有当前列表。系统会先保存一份备份。';

  @override
  String get importMerge => '合并';

  @override
  String get importReplace => '全部替换';

  @override
  String get importCompleteTitle => '导入完成';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '已导入 $lists 个列表和 $items 个项目。';
  }

  @override
  String get importFailedTitle => '导入失败';

  @override
  String get importFailedMessage => '无法导入备份。你的列表未被更改。请重试。';

  @override
  String get importRestoreFailedMessage =>
      '导入失败，之前的列表无法恢复。请导入 Pandoo 在本次导入前保存的备份。';

  @override
  String get exportCalendar => '导出日历';

  @override
  String get exportCsv => '导出 CSV';

  @override
  String get csvFailedMessage => '无法写入文件。请重试。';

  @override
  String get csvShareFailedMessage => '无法分享文件。请重试。';

  @override
  String get encryptExport => '加密备份';

  @override
  String get encryptExportWarning => '丢失的密码短语无法恢复。如果忘记，将无法打开备份。';

  @override
  String get passphrase => '密码短语';

  @override
  String get confirmPassphrase => '确认密码短语';

  @override
  String get passphraseMismatch => '密码短语不一致。';

  @override
  String get archive => '归档';

  @override
  String get archiveEmpty => '没有已归档的项目';

  @override
  String get restore => '恢复';

  @override
  String get permanentDelete => '永久删除';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '永久删除“$listTitle”？此操作无法撤销。';
  }

  @override
  String listProgress(int completed, int total) {
    return '已完成 $completed/$total';
  }

  @override
  String get firstRunHeadline => '欢迎使用 Pandoo';

  @override
  String get firstRunBody => '你的列表保存在此设备上。在下方创建列表，然后可从其菜单中置顶、重命名或删除。';

  @override
  String get firstRunCreateList => '创建你的第一个列表';

  @override
  String get firstRunSample => '从示例列表开始';

  @override
  String get sampleListName => '杂货';

  @override
  String get sampleItemMilk => '牛奶';

  @override
  String get sampleItemEggs => '鸡蛋';

  @override
  String get sampleItemBread => '面包';

  @override
  String get firstRunSkip => '跳过';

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
  String get noResultsTitle => '无结果';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => '截止日期';

  @override
  String get dueTime => '截止时间';

  @override
  String get clearDueDate => '清除截止日期';

  @override
  String get sortByDueDate => '按截止日期排序';

  @override
  String get showArchived => '显示已归档';

  @override
  String get accentGreen => '绿色';

  @override
  String get accentBlue => '蓝色';

  @override
  String get accentPurple => '紫色';

  @override
  String get accentOrange => '橙色';

  @override
  String get priority => '优先级';

  @override
  String get priorityNone => '无';

  @override
  String get priorityLow => '低';

  @override
  String get priorityMedium => '中';

  @override
  String get priorityHigh => '高';

  @override
  String get sortByPriority => '按优先级排序';

  @override
  String get note => '备注';

  @override
  String get searchIncludeNotes => '搜索备注';

  @override
  String get dragToReorder => '拖动以重新排序';

  @override
  String get tags => '标签';

  @override
  String get addTagsHint => '添加标签，用逗号分隔';

  @override
  String get noTagsYet => '还没有标签';

  @override
  String get notificationPermissionTitle => '开启到期提醒';

  @override
  String get notificationPermissionMessage =>
      '当带有时间的项目到期时，Pandoo 可以提醒您。提醒仅保存在此设备上。';

  @override
  String get notificationPermissionAction => '开启通知';

  @override
  String get agendaTitle => '今天和即将到来';

  @override
  String get todayTab => '今天';

  @override
  String get upcomingTab => '即将到来';

  @override
  String get nothingDueToday => '今天没有到期事项';

  @override
  String get noUpcomingItems => '没有即将到来的事项';

  @override
  String get quickAddTitle => '快速添加';

  @override
  String get quickAddHint => '任务，例如明天 17:00';

  @override
  String get quickAddList => '列表';

  @override
  String get quickAddNoDate => '无日期';

  @override
  String get quickAddSave => '添加';

  @override
  String get customizeList => '自定义列表';

  @override
  String get listIcon => '图标';

  @override
  String get listColor => '颜色';

  @override
  String get listDefault => '默认';

  @override
  String get save => '保存';

  @override
  String get addSubtask => '添加子任务';

  @override
  String get completeSubtasksTitle => '完成子任务？';

  @override
  String get completeSubtasksAll => '完成子任务';

  @override
  String get completeOnlyItem => '仅此项目';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个子任务也将被删除。',
      one: '1 个子任务也将被删除。',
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
  String get repeat => '重复';

  @override
  String get repeatEvery => '每';

  @override
  String get repeatDaily => '每天';

  @override
  String get repeatWeekly => '每周';

  @override
  String get repeatMonthly => '每月';

  @override
  String get repeatYearly => '每年';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每 $count 天',
      one: '每天',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每 $count 周',
      one: '每周',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每 $count 个月',
      one: '每月',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每 $count 年',
      one: '每年',
    );
    return '$_temp0';
  }
}

/// The translations for Chinese, as used in China (`zh_CN`).
class AppLocalizationsZhCn extends AppLocalizationsZh {
  AppLocalizationsZhCn() : super('zh_CN');

  @override
  String get appTitle => '潘都';

  @override
  String get renameList => '重命名列表';

  @override
  String get listName => '列表名称';

  @override
  String get cancel => '取消';

  @override
  String get rename => '重命名';

  @override
  String get delete => '删除';

  @override
  String get deleteList => '删除列表';

  @override
  String deleteConfirmation(Object listTitle) {
    return '您确定要删除\"$listTitle\"吗？';
  }

  @override
  String get cleanCompleted => '清除已完成项目';

  @override
  String get cleanConfirmation => '从此列表中删除所有已完成的项目？';

  @override
  String get clean => '清除';

  @override
  String get settings => '设置';

  @override
  String get theme => '主题';

  @override
  String get system => '系统';

  @override
  String get light => '浅色';

  @override
  String get dark => '深色';

  @override
  String get close => '关闭';

  @override
  String get listExists => '列表已存在';

  @override
  String listExistsMessage(Object name) {
    return '\"$name\"已存在';
  }

  @override
  String get addNewList => '添加新列表...';

  @override
  String get addNewItem => '添加新项目...';

  @override
  String get language => '语言';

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
  String get importBackup => '导入备份';

  @override
  String get importPreviewTitle => '导入备份';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return '此备份包含 $lists 个列表和 $items 个项目。\n$newLists 个列表是新的，$replacedLists 个已存在。\n$newItems 个项目是新的，$replacedItems 个已存在。';
  }

  @override
  String get importReplaceHint => '替换会删除所有当前列表。系统会先保存一份备份。';

  @override
  String get importMerge => '合并';

  @override
  String get importReplace => '全部替换';

  @override
  String get importCompleteTitle => '导入完成';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '已导入 $lists 个列表和 $items 个项目。';
  }

  @override
  String get importFailedTitle => '导入失败';

  @override
  String get importFailedMessage => '无法导入备份。你的列表未被更改。请重试。';

  @override
  String get importRestoreFailedMessage =>
      '导入失败，之前的列表无法恢复。请导入 Pandoo 在本次导入前保存的备份。';

  @override
  String get exportCalendar => '导出日历';

  @override
  String get exportCsv => '导出 CSV';

  @override
  String get csvFailedMessage => '无法写入文件。请重试。';

  @override
  String get csvShareFailedMessage => '无法分享文件。请重试。';

  @override
  String get encryptExport => '加密备份';

  @override
  String get encryptExportWarning => '丢失的密码短语无法恢复。如果忘记，将无法打开备份。';

  @override
  String get passphrase => '密码短语';

  @override
  String get confirmPassphrase => '确认密码短语';

  @override
  String get passphraseMismatch => '密码短语不一致。';

  @override
  String get archive => '归档';

  @override
  String get archiveEmpty => '没有已归档的项目';

  @override
  String get restore => '恢复';

  @override
  String get permanentDelete => '永久删除';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '永久删除“$listTitle”？此操作无法撤销。';
  }

  @override
  String listProgress(int completed, int total) {
    return '已完成 $completed/$total';
  }

  @override
  String get firstRunHeadline => '欢迎使用 Pandoo';

  @override
  String get firstRunBody => '你的列表保存在此设备上。在下方创建列表，然后可从其菜单中置顶、重命名或删除。';

  @override
  String get firstRunCreateList => '创建你的第一个列表';

  @override
  String get firstRunSample => '从示例列表开始';

  @override
  String get sampleListName => '杂货';

  @override
  String get sampleItemMilk => '牛奶';

  @override
  String get sampleItemEggs => '鸡蛋';

  @override
  String get sampleItemBread => '面包';

  @override
  String get firstRunSkip => '跳过';

  @override
  String get noResultsTitle => '无结果';

  @override
  String get dueDate => '截止日期';

  @override
  String get dueTime => '截止时间';

  @override
  String get clearDueDate => '清除截止日期';

  @override
  String get sortByDueDate => '按截止日期排序';

  @override
  String get showArchived => '显示已归档';

  @override
  String get accentGreen => '绿色';

  @override
  String get accentBlue => '蓝色';

  @override
  String get accentPurple => '紫色';

  @override
  String get accentOrange => '橙色';

  @override
  String get priority => '优先级';

  @override
  String get priorityNone => '无';

  @override
  String get priorityLow => '低';

  @override
  String get priorityMedium => '中';

  @override
  String get priorityHigh => '高';

  @override
  String get sortByPriority => '按优先级排序';

  @override
  String get note => '备注';

  @override
  String get searchIncludeNotes => '搜索备注';

  @override
  String get dragToReorder => '拖动以重新排序';

  @override
  String get tags => '标签';

  @override
  String get addTagsHint => '添加标签，用逗号分隔';

  @override
  String get noTagsYet => '还没有标签';

  @override
  String get notificationPermissionTitle => '开启到期提醒';

  @override
  String get notificationPermissionMessage =>
      '当带有时间的项目到期时，Pandoo 可以提醒您。提醒仅保存在此设备上。';

  @override
  String get notificationPermissionAction => '开启通知';

  @override
  String get agendaTitle => '今天和即将到来';

  @override
  String get todayTab => '今天';

  @override
  String get upcomingTab => '即将到来';

  @override
  String get nothingDueToday => '今天没有到期事项';

  @override
  String get noUpcomingItems => '没有即将到来的事项';

  @override
  String get quickAddTitle => '快速添加';

  @override
  String get quickAddHint => '任务，例如明天 17:00';

  @override
  String get quickAddList => '列表';

  @override
  String get quickAddNoDate => '无日期';

  @override
  String get quickAddSave => '添加';

  @override
  String get customizeList => '自定义列表';

  @override
  String get listIcon => '图标';

  @override
  String get listColor => '颜色';

  @override
  String get listDefault => '默认';

  @override
  String get save => '保存';

  @override
  String get addSubtask => '添加子任务';

  @override
  String get completeSubtasksTitle => '完成子任务？';

  @override
  String get completeSubtasksAll => '完成子任务';

  @override
  String get completeOnlyItem => '仅此项目';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个子任务也将被删除。',
      one: '1 个子任务也将被删除。',
    );
    return '$_temp0';
  }

  @override
  String get repeat => '重复';

  @override
  String get repeatEvery => '每';

  @override
  String get repeatDaily => '每天';

  @override
  String get repeatWeekly => '每周';

  @override
  String get repeatMonthly => '每月';

  @override
  String get repeatYearly => '每年';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每 $count 天',
      one: '每天',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每 $count 周',
      one: '每周',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每 $count 个月',
      one: '每月',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每 $count 年',
      one: '每年',
    );
    return '$_temp0';
  }
}

/// The translations for Chinese, as used in Hong Kong (`zh_HK`).
class AppLocalizationsZhHk extends AppLocalizationsZh {
  AppLocalizationsZhHk() : super('zh_HK');

  @override
  String get appTitle => '潘都';

  @override
  String get renameList => '重命名清單';

  @override
  String get listName => '清單名稱';

  @override
  String get cancel => '取消';

  @override
  String get rename => '重命名';

  @override
  String get delete => '刪除';

  @override
  String get deleteList => '刪除清單';

  @override
  String deleteConfirmation(Object listTitle) {
    return '你確定要刪除「$listTitle」嗎？';
  }

  @override
  String get cleanCompleted => '清除已完成項目';

  @override
  String get cleanConfirmation => '從此清單中移除所有已完成的項目？';

  @override
  String get clean => '清除';

  @override
  String get settings => '設定';

  @override
  String get theme => '主題';

  @override
  String get system => '系統';

  @override
  String get light => '淺色';

  @override
  String get dark => '深色';

  @override
  String get close => '關閉';

  @override
  String get listExists => '清單已存在';

  @override
  String listExistsMessage(Object name) {
    return '「$name」已存在';
  }

  @override
  String get addNewList => '新增清單...';

  @override
  String get addNewItem => '新增項目...';

  @override
  String get language => '語言';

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
  String get importBackup => '匯入備份';

  @override
  String get importPreviewTitle => '匯入備份';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return '此備份包含 $lists 個清單和 $items 個項目。\n$newLists 個清單是新的，$replacedLists 個已存在。\n$newItems 個項目是新的，$replacedItems 個已存在。';
  }

  @override
  String get importReplaceHint => '取代會刪除所有目前清單。系統會先儲存一份備份。';

  @override
  String get importMerge => '合併';

  @override
  String get importReplace => '全部取代';

  @override
  String get importCompleteTitle => '匯入完成';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '已匯入 $lists 個清單和 $items 個項目。';
  }

  @override
  String get importFailedTitle => '匯入失敗';

  @override
  String get importFailedMessage => '無法匯入備份。你的清單未被變更。請再試一次。';

  @override
  String get importRestoreFailedMessage =>
      '匯入失敗，先前的清單無法復原。請匯入 Pandoo 在本次匯入前儲存的備份。';

  @override
  String get exportCalendar => '匯出日曆';

  @override
  String get exportCsv => '匯出 CSV';

  @override
  String get csvFailedMessage => '無法寫入檔案。請再試一次。';

  @override
  String get csvShareFailedMessage => '無法分享檔案。請再試一次。';

  @override
  String get encryptExport => '加密備份';

  @override
  String get encryptExportWarning => '遺失的密碼片語無法復原。如果忘記，將無法開啟備份。';

  @override
  String get passphrase => '密碼片語';

  @override
  String get confirmPassphrase => '確認密碼片語';

  @override
  String get passphraseMismatch => '密碼片語不一致。';

  @override
  String get archive => '封存';

  @override
  String get archiveEmpty => '沒有已封存的項目';

  @override
  String get restore => '還原';

  @override
  String get permanentDelete => '永久刪除';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '永久刪除「$listTitle」？此操作無法復原。';
  }

  @override
  String listProgress(int completed, int total) {
    return '已完成 $completed / $total';
  }

  @override
  String get firstRunHeadline => '歡迎使用 Pandoo';

  @override
  String get firstRunBody => '你的清單保存在此裝置上。在下方建立清單，然後可從其選單中置頂、重新命名或刪除。';

  @override
  String get firstRunCreateList => '建立你的第一個清單';

  @override
  String get firstRunSample => '從範例清單開始';

  @override
  String get sampleListName => '雜貨';

  @override
  String get sampleItemMilk => '牛奶';

  @override
  String get sampleItemEggs => '雞蛋';

  @override
  String get sampleItemBread => '麵包';

  @override
  String get firstRunSkip => '略過';

  @override
  String get noResultsTitle => '沒有結果';

  @override
  String get dueDate => '截止日期';

  @override
  String get dueTime => '截止時間';

  @override
  String get clearDueDate => '清除截止日期';

  @override
  String get sortByDueDate => '按截止日期排序';

  @override
  String get showArchived => '顯示已封存';

  @override
  String get accentGreen => '綠色';

  @override
  String get accentBlue => '藍色';

  @override
  String get accentPurple => '紫色';

  @override
  String get accentOrange => '橙色';

  @override
  String get priority => '優先級';

  @override
  String get priorityNone => '無';

  @override
  String get priorityLow => '低';

  @override
  String get priorityMedium => '中';

  @override
  String get priorityHigh => '高';

  @override
  String get sortByPriority => '按優先級排序';

  @override
  String get note => '備註';

  @override
  String get searchIncludeNotes => '搜尋備註';

  @override
  String get dragToReorder => '拖曳以重新排序';

  @override
  String get tags => '標籤';

  @override
  String get addTagsHint => '新增標籤，以逗號分隔';

  @override
  String get noTagsYet => '還沒有標籤';

  @override
  String get notificationPermissionTitle => '開啟到期提醒';

  @override
  String get notificationPermissionMessage =>
      '當有時間的項目到期時，Pandoo 可以提醒你。提醒只會保留在此裝置上。';

  @override
  String get notificationPermissionAction => '開啟通知';

  @override
  String get agendaTitle => '今天和即將到來';

  @override
  String get todayTab => '今天';

  @override
  String get upcomingTab => '即將到來';

  @override
  String get nothingDueToday => '今天沒有到期事項';

  @override
  String get noUpcomingItems => '沒有即將到來的事項';

  @override
  String get quickAddTitle => '快速新增';

  @override
  String get quickAddHint => '任務，例如明天 17:00';

  @override
  String get quickAddList => '列表';

  @override
  String get quickAddNoDate => '無日期';

  @override
  String get quickAddSave => '新增';

  @override
  String get customizeList => '自訂列表';

  @override
  String get listIcon => '圖示';

  @override
  String get listColor => '顏色';

  @override
  String get listDefault => '預設';

  @override
  String get save => '儲存';

  @override
  String get addSubtask => '新增子任務';

  @override
  String get completeSubtasksTitle => '完成子任務？';

  @override
  String get completeSubtasksAll => '完成子任務';

  @override
  String get completeOnlyItem => '僅此項目';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個子任務也會被刪除。',
      one: '1 個子任務也會被刪除。',
    );
    return '$_temp0';
  }

  @override
  String get repeat => '重複';

  @override
  String get repeatEvery => '每';

  @override
  String get repeatDaily => '每日';

  @override
  String get repeatWeekly => '每週';

  @override
  String get repeatMonthly => '每月';

  @override
  String get repeatYearly => '每年';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每 $count 天',
      one: '每日',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每 $count 週',
      one: '每週',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每 $count 個月',
      one: '每月',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每 $count 年',
      one: '每年',
    );
    return '$_temp0';
  }
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get appTitle => '潘都';

  @override
  String get renameList => '重新命名清單';

  @override
  String get listName => '清單名稱';

  @override
  String get cancel => '取消';

  @override
  String get rename => '重新命名';

  @override
  String get delete => '刪除';

  @override
  String get deleteList => '刪除清單';

  @override
  String deleteConfirmation(Object listTitle) {
    return '您確定要刪除\"$listTitle\"嗎？';
  }

  @override
  String get cleanCompleted => '清除已完成項目';

  @override
  String get cleanConfirmation => '從此清單中移除所有已完成的項目？';

  @override
  String get clean => '清除';

  @override
  String get settings => '設定';

  @override
  String get theme => '主題';

  @override
  String get system => '系統';

  @override
  String get light => '淺色';

  @override
  String get dark => '深色';

  @override
  String get close => '關閉';

  @override
  String get listExists => '清單已存在';

  @override
  String listExistsMessage(Object name) {
    return '\"$name\"已存在';
  }

  @override
  String get addNewList => '新增清單...';

  @override
  String get addNewItem => '新增項目...';

  @override
  String get language => '語言';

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
  String get importBackup => '匯入備份';

  @override
  String get importPreviewTitle => '匯入備份';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return '此備份包含 $lists 個清單和 $items 個項目。\n$newLists 個清單是新的，$replacedLists 個已存在。\n$newItems 個項目是新的，$replacedItems 個已存在。';
  }

  @override
  String get importReplaceHint => '取代會刪除所有目前清單。系統會先儲存一份備份。';

  @override
  String get importMerge => '合併';

  @override
  String get importReplace => '全部取代';

  @override
  String get importCompleteTitle => '匯入完成';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '已匯入 $lists 個清單和 $items 個項目。';
  }

  @override
  String get importFailedTitle => '匯入失敗';

  @override
  String get importFailedMessage => '無法匯入備份。你的清單未被變更。請再試一次。';

  @override
  String get importRestoreFailedMessage =>
      '匯入失敗，先前的清單無法復原。請匯入 Pandoo 在本次匯入前儲存的備份。';

  @override
  String get exportCalendar => '匯出日曆';

  @override
  String get exportCsv => '匯出 CSV';

  @override
  String get csvFailedMessage => '無法寫入檔案。請再試一次。';

  @override
  String get csvShareFailedMessage => '無法分享檔案。請再試一次。';

  @override
  String get encryptExport => '加密備份';

  @override
  String get encryptExportWarning => '遺失的密碼片語無法復原。如果忘記，將無法開啟備份。';

  @override
  String get passphrase => '密碼片語';

  @override
  String get confirmPassphrase => '確認密碼片語';

  @override
  String get passphraseMismatch => '密碼片語不一致。';

  @override
  String get archive => '封存';

  @override
  String get archiveEmpty => '沒有已封存的項目';

  @override
  String get restore => '還原';

  @override
  String get permanentDelete => '永久刪除';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '永久刪除「$listTitle」？此操作無法復原。';
  }

  @override
  String listProgress(int completed, int total) {
    return '已完成 $completed / $total';
  }

  @override
  String get firstRunHeadline => '歡迎使用 Pandoo';

  @override
  String get firstRunBody => '你的清單保存在此裝置上。在下方建立清單，然後可從其選單中置頂、重新命名或刪除。';

  @override
  String get firstRunCreateList => '建立你的第一個清單';

  @override
  String get firstRunSample => '從範例清單開始';

  @override
  String get sampleListName => '雜貨';

  @override
  String get sampleItemMilk => '牛奶';

  @override
  String get sampleItemEggs => '雞蛋';

  @override
  String get sampleItemBread => '麵包';

  @override
  String get firstRunSkip => '略過';

  @override
  String get noResultsTitle => '沒有結果';

  @override
  String get dueDate => '截止日期';

  @override
  String get dueTime => '截止時間';

  @override
  String get clearDueDate => '清除截止日期';

  @override
  String get sortByDueDate => '依截止日期排序';

  @override
  String get showArchived => '顯示已封存';

  @override
  String get accentGreen => '綠色';

  @override
  String get accentBlue => '藍色';

  @override
  String get accentPurple => '紫色';

  @override
  String get accentOrange => '橙色';

  @override
  String get priority => '優先順序';

  @override
  String get priorityNone => '無';

  @override
  String get priorityLow => '低';

  @override
  String get priorityMedium => '中';

  @override
  String get priorityHigh => '高';

  @override
  String get sortByPriority => '依優先順序排序';

  @override
  String get note => '備註';

  @override
  String get searchIncludeNotes => '搜尋備註';

  @override
  String get dragToReorder => '拖曳以重新排序';

  @override
  String get tags => '標籤';

  @override
  String get addTagsHint => '新增標籤，以逗號分隔';

  @override
  String get noTagsYet => '還沒有標籤';

  @override
  String get notificationPermissionTitle => '開啟到期提醒';

  @override
  String get notificationPermissionMessage =>
      '當有時間的項目到期時，Pandoo 可以提醒你。提醒只會保留在此裝置上。';

  @override
  String get notificationPermissionAction => '開啟通知';

  @override
  String get agendaTitle => '今天和即將到來';

  @override
  String get todayTab => '今天';

  @override
  String get upcomingTab => '即將到來';

  @override
  String get nothingDueToday => '今天沒有到期事項';

  @override
  String get noUpcomingItems => '沒有即將到來的事項';

  @override
  String get quickAddTitle => '快速新增';

  @override
  String get quickAddHint => '任務，例如明天 17:00';

  @override
  String get quickAddList => '列表';

  @override
  String get quickAddNoDate => '無日期';

  @override
  String get quickAddSave => '新增';

  @override
  String get customizeList => '自訂清單';

  @override
  String get listIcon => '圖示';

  @override
  String get listColor => '顏色';

  @override
  String get listDefault => '預設';

  @override
  String get save => '儲存';

  @override
  String get addSubtask => '新增子任務';

  @override
  String get completeSubtasksTitle => '完成子任務？';

  @override
  String get completeSubtasksAll => '完成子任務';

  @override
  String get completeOnlyItem => '僅此項目';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個子任務也會被刪除。',
      one: '1 個子任務也會被刪除。',
    );
    return '$_temp0';
  }

  @override
  String get repeat => '重複';

  @override
  String get repeatEvery => '每';

  @override
  String get repeatDaily => '每日';

  @override
  String get repeatWeekly => '每週';

  @override
  String get repeatMonthly => '每月';

  @override
  String get repeatYearly => '每年';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每 $count 天',
      one: '每日',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每 $count 週',
      one: '每週',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每 $count 個月',
      one: '每月',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每 $count 年',
      one: '每年',
    );
    return '$_temp0';
  }
}
