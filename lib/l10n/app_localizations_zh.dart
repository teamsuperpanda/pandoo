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
      other: '$count 个项目',
      one: '1 个项目',
      zero: '无项目',
    );
    return '$_temp0';
  }

  @override
  String get settings => '设置';

  @override
  String get theme => '主题';

  @override
  String get toggleTheme => '切换主题';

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
  String get nameCannotBeEmpty => '名称不能为空';

  @override
  String get pin => '置顶';

  @override
  String get unpin => '取消置顶';

  @override
  String get animateAddButton => '动画';

  @override
  String get hapticFeedback => '触感反馈';

  @override
  String get searchItems => '搜索项目...';

  @override
  String completedItemLabel(Object title) {
    return '已完成：$title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return '未完成：$title';
  }

  @override
  String get reorderList => '重新排序列表';

  @override
  String get pinnedList => '已置顶列表';

  @override
  String get moreOptions => '更多选项';

  @override
  String get pinnedBoundaryMessage => '置顶的列表始终位于顶部。使用菜单来置顶或取消置顶。';

  @override
  String get about => '关于';

  @override
  String versionLabel(Object version) {
    return '版本 $version';
  }

  @override
  String get builtBy => '由 Team Super Panda 开发';

  @override
  String get privacy => '隐私';

  @override
  String get privacyStatement =>
      'Pandoo 将所有数据保存在你的设备上。没有账户、没有网络请求，也没有遥测。你的数据永远不会离开此设备。';

  @override
  String get thirdPartyLicenses => '第三方许可证';

  @override
  String get sourceCode => '源代码';

  @override
  String get license => '许可证';

  @override
  String get mitLicense => 'MIT 许可证';

  @override
  String get settingsErrorTitle => '无法保存设置';

  @override
  String get settingsErrorMessage => '更改已还原。请重试。';

  @override
  String get undo => '撤销';

  @override
  String get itemDeleted => '项目已删除';

  @override
  String get completedItemsRemoved => '已移除已完成项目';

  @override
  String get listDeleted => '列表已删除';

  @override
  String get storageErrorTitle => '无法保存';

  @override
  String get storageErrorMessage => '无法保存更改。请重试。';

  @override
  String get startupErrorTitle => '无法打开本地存储';

  @override
  String get startupErrorMessage =>
      '你的数据仍在此设备上。请先重试。如果重试持续失败，可复制诊断信息或重置本地数据作为最后手段。';

  @override
  String get retry => '重试';

  @override
  String get copyDiagnostics => '复制诊断信息';

  @override
  String get diagnosticsCopied => '已复制诊断信息';

  @override
  String get resetLocalData => '重置本地数据';

  @override
  String get resetConfirmTitle => '重置本地数据？';

  @override
  String get resetConfirmMessage =>
      '这会删除此设备上的所有列表和设置，且无法撤销。如果你需要帮助恢复数据，请先复制诊断信息。';

  @override
  String get nameTooLong => '名称不能超过 80 个字符';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个项目无法读取',
      one: '1 个项目无法读取',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => '无法读取整个数据文件';

  @override
  String get exportRawData => '导出原始数据';

  @override
  String rawDataSaved(String path) {
    return '原始数据已保存至 $path';
  }

  @override
  String get rawDataExportFailed => '无法保存原始数据。请重试。';

  @override
  String get deepLinkNotFoundTitle => '无法打开链接';

  @override
  String deepLinkListNotFound(Object name) {
    return '没有名为“$name”的列表';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return '该项目已不在“$name”中';
  }

  @override
  String get deepLinkInvalid => '这不是 Pandoo 链接';

  @override
  String get backup => '备份';

  @override
  String get storageUsed => '已用存储空间';

  @override
  String get exportBackup => '导出备份';

  @override
  String get backupSavedTitle => '备份已保存';

  @override
  String backupSavedMessage(Object path) {
    return '已保存至 $path';
  }

  @override
  String get backupFailedMessage => '无法写入备份。请重试。';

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
  String get allArchivedTitle => '所有项目已归档';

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
  String get onboardingTitle1 => '欢迎使用 Pandoo';

  @override
  String get onboardingBody1 => '一款免费、私密的任务清单应用。无需账户，也无需云端。';

  @override
  String get onboardingTitle2 => '你的列表保存在此设备上';

  @override
  String get onboardingBody2 => '所有内容都存储在本地。可随时导出备份。';

  @override
  String get onboardingTitle3 => '快速找到内容';

  @override
  String get onboardingBody3 => '用列表和标签来整理。置顶列表即可让它保持在顶部。';

  @override
  String get onboardingNext => '下一步';

  @override
  String get onboardingStart => '开始使用';

  @override
  String get onboardingSample => '从示例列表开始';

  @override
  String get onboardingSkip => '跳过';

  @override
  String get onboardingSwipeHint => '滑动查看更多';

  @override
  String get sampleListName => '杂货';

  @override
  String get sampleItemMilk => '牛奶';

  @override
  String get sampleItemEggs => '鸡蛋';

  @override
  String get sampleItemBread => '面包';

  @override
  String get sampleListAdded => '已添加示例列表';

  @override
  String get emptyHomeTitle => '还没有列表';

  @override
  String get emptyHomeBody => '创建一个列表即可开始。';

  @override
  String get emptyHomeCta => '创建列表';

  @override
  String get emptyListTitle => '这里还没有内容';

  @override
  String get emptyListCta => '添加项目';

  @override
  String get noResultsTitle => '无结果';

  @override
  String noResultsMessage(Object query) {
    return '没有与“$query”匹配的项目';
  }

  @override
  String get clearSearch => '清除搜索';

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
  String get widgetSectionTitle => '主屏幕小组件';

  @override
  String get widgetSourceLabel => '小组件显示';

  @override
  String get widgetSourceHint => '小组件会在打开 Pandoo 或列表发生变化时更新。';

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

  @override
  String get whatsNew => '有什么新内容';

  @override
  String get copyLink => '复制链接';

  @override
  String get linkCopied => '已复制链接';

  @override
  String get linkCopyFailed => '无法复制链接';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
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
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个项目',
      one: '1 个项目',
      zero: '无项目',
    );
    return '$_temp0';
  }

  @override
  String get settings => '设置';

  @override
  String get theme => '主题';

  @override
  String get toggleTheme => '切换主题';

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
  String get nameCannotBeEmpty => '名称不能为空';

  @override
  String get pin => '置顶';

  @override
  String get unpin => '取消置顶';

  @override
  String get animateAddButton => '动画';

  @override
  String get hapticFeedback => '触感反馈';

  @override
  String get searchItems => '搜索项目...';

  @override
  String completedItemLabel(Object title) {
    return '已完成：$title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return '未完成：$title';
  }

  @override
  String get reorderList => '重新排序列表';

  @override
  String get pinnedList => '已置顶列表';

  @override
  String get moreOptions => '更多选项';

  @override
  String get pinnedBoundaryMessage => '置顶的列表始终位于顶部。使用菜单来置顶或取消置顶。';

  @override
  String get about => '关于';

  @override
  String versionLabel(Object version) {
    return '版本 $version';
  }

  @override
  String get builtBy => '由 Team Super Panda 开发';

  @override
  String get privacy => '隐私';

  @override
  String get privacyStatement =>
      'Pandoo 将所有数据保存在你的设备上。没有账户、没有网络请求，也没有遥测。你的数据永远不会离开此设备。';

  @override
  String get thirdPartyLicenses => '第三方许可证';

  @override
  String get sourceCode => '源代码';

  @override
  String get license => '许可证';

  @override
  String get mitLicense => 'MIT 许可证';

  @override
  String get settingsErrorTitle => '无法保存设置';

  @override
  String get settingsErrorMessage => '更改已还原。请重试。';

  @override
  String get undo => '撤销';

  @override
  String get itemDeleted => '项目已删除';

  @override
  String get completedItemsRemoved => '已移除已完成项目';

  @override
  String get listDeleted => '列表已删除';

  @override
  String get storageErrorTitle => '无法保存';

  @override
  String get storageErrorMessage => '无法保存更改。请重试。';

  @override
  String get startupErrorTitle => '无法打开本地存储';

  @override
  String get startupErrorMessage =>
      '你的数据仍在此设备上。请先重试。如果重试持续失败，可复制诊断信息或重置本地数据作为最后手段。';

  @override
  String get retry => '重试';

  @override
  String get copyDiagnostics => '复制诊断信息';

  @override
  String get diagnosticsCopied => '已复制诊断信息';

  @override
  String get resetLocalData => '重置本地数据';

  @override
  String get resetConfirmTitle => '重置本地数据？';

  @override
  String get resetConfirmMessage =>
      '这会删除此设备上的所有列表和设置，且无法撤销。如果你需要帮助恢复数据，请先复制诊断信息。';

  @override
  String get nameTooLong => '名称不能超过 80 个字符';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个项目无法读取',
      one: '1 个项目无法读取',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => '无法读取整个数据文件';

  @override
  String get exportRawData => '导出原始数据';

  @override
  String rawDataSaved(String path) {
    return '原始数据已保存至 $path';
  }

  @override
  String get rawDataExportFailed => '无法保存原始数据。请重试。';

  @override
  String get deepLinkNotFoundTitle => '无法打开链接';

  @override
  String deepLinkListNotFound(Object name) {
    return '没有名为“$name”的列表';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return '该项目已不在“$name”中';
  }

  @override
  String get deepLinkInvalid => '这不是 Pandoo 链接';

  @override
  String get backup => '备份';

  @override
  String get storageUsed => '已用存储空间';

  @override
  String get exportBackup => '导出备份';

  @override
  String get backupSavedTitle => '备份已保存';

  @override
  String backupSavedMessage(Object path) {
    return '已保存至 $path';
  }

  @override
  String get backupFailedMessage => '无法写入备份。请重试。';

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
  String get allArchivedTitle => '所有项目已归档';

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
  String get onboardingTitle1 => '欢迎使用 Pandoo';

  @override
  String get onboardingBody1 => '一款免费、私密的任务清单应用。无需账户，也无需云端。';

  @override
  String get onboardingTitle2 => '你的列表保存在此设备上';

  @override
  String get onboardingBody2 => '所有内容都存储在本地。可随时导出备份。';

  @override
  String get onboardingTitle3 => '快速找到内容';

  @override
  String get onboardingBody3 => '用列表和标签来整理。置顶列表即可让它保持在顶部。';

  @override
  String get onboardingNext => '下一步';

  @override
  String get onboardingStart => '开始使用';

  @override
  String get onboardingSample => '从示例列表开始';

  @override
  String get onboardingSkip => '跳过';

  @override
  String get onboardingSwipeHint => '滑动查看更多';

  @override
  String get sampleListName => '杂货';

  @override
  String get sampleItemMilk => '牛奶';

  @override
  String get sampleItemEggs => '鸡蛋';

  @override
  String get sampleItemBread => '面包';

  @override
  String get sampleListAdded => '已添加示例列表';

  @override
  String get emptyHomeTitle => '还没有列表';

  @override
  String get emptyHomeBody => '创建一个列表即可开始。';

  @override
  String get emptyHomeCta => '创建列表';

  @override
  String get emptyListTitle => '这里还没有内容';

  @override
  String get emptyListCta => '添加项目';

  @override
  String get noResultsTitle => '无结果';

  @override
  String noResultsMessage(Object query) {
    return '没有与“$query”匹配的项目';
  }

  @override
  String get clearSearch => '清除搜索';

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
  String get widgetSectionTitle => '主屏幕小组件';

  @override
  String get widgetSourceLabel => '小组件显示';

  @override
  String get widgetSourceHint => '小组件会在打开 Pandoo 或列表发生变化时更新。';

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

  @override
  String get whatsNew => '有什么新内容';

  @override
  String get copyLink => '复制链接';

  @override
  String get linkCopied => '已复制链接';

  @override
  String get linkCopyFailed => '无法复制链接';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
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
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目',
      one: '1 個項目',
      zero: '無項目',
    );
    return '$_temp0';
  }

  @override
  String get settings => '設定';

  @override
  String get theme => '主題';

  @override
  String get toggleTheme => '切換主題';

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
  String get nameCannotBeEmpty => '名稱不可為空';

  @override
  String get pin => '置頂';

  @override
  String get unpin => '取消置頂';

  @override
  String get animateAddButton => '動畫';

  @override
  String get hapticFeedback => '觸感回饋';

  @override
  String get searchItems => '搜尋項目...';

  @override
  String completedItemLabel(Object title) {
    return '已完成：$title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return '未完成：$title';
  }

  @override
  String get reorderList => '重新排序清單';

  @override
  String get pinnedList => '已置頂清單';

  @override
  String get moreOptions => '更多選項';

  @override
  String get pinnedBoundaryMessage => '置頂的清單會保持在最上方。使用選單來置頂或取消置頂。';

  @override
  String get about => '關於';

  @override
  String versionLabel(Object version) {
    return '版本 $version';
  }

  @override
  String get builtBy => '由 Team Super Panda 開發';

  @override
  String get privacy => '私隱';

  @override
  String get privacyStatement =>
      'Pandoo 會將所有資料儲存在你的裝置上。沒有帳戶、沒有網絡請求，也沒有遙測。你的資料永遠不會離開此裝置。';

  @override
  String get thirdPartyLicenses => '第三方授權';

  @override
  String get sourceCode => '原始碼';

  @override
  String get license => '授權';

  @override
  String get mitLicense => 'MIT 授權';

  @override
  String get settingsErrorTitle => '無法儲存設定';

  @override
  String get settingsErrorMessage => '變更已還原。請再試一次。';

  @override
  String get undo => '復原';

  @override
  String get itemDeleted => '項目已刪除';

  @override
  String get completedItemsRemoved => '已移除已完成項目';

  @override
  String get listDeleted => '清單已刪除';

  @override
  String get storageErrorTitle => '無法儲存';

  @override
  String get storageErrorMessage => '無法儲存變更。請再試一次。';

  @override
  String get startupErrorTitle => '無法開啟本機儲存空間';

  @override
  String get startupErrorMessage =>
      '你的資料仍在此裝置上。請先再試一次。如果重試持續失敗，可複製診斷資料或重設本機資料作為最後手段。';

  @override
  String get retry => '再試一次';

  @override
  String get copyDiagnostics => '複製診斷資料';

  @override
  String get diagnosticsCopied => '已複製診斷資料';

  @override
  String get resetLocalData => '重設本機資料';

  @override
  String get resetConfirmTitle => '重設本機資料？';

  @override
  String get resetConfirmMessage =>
      '這會刪除此裝置上的所有清單和設定，且無法復原。如果你需要協助救援資料，請先複製診斷資料。';

  @override
  String get nameTooLong => '名稱不可超過 80 個字元';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目無法讀取',
      one: '1 個項目無法讀取',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => '無法讀取整個資料檔案';

  @override
  String get exportRawData => '匯出原始資料';

  @override
  String rawDataSaved(String path) {
    return '原始資料已儲存至 $path';
  }

  @override
  String get rawDataExportFailed => '無法儲存原始資料。請再試一次。';

  @override
  String get deepLinkNotFoundTitle => '無法開啟連結';

  @override
  String deepLinkListNotFound(Object name) {
    return '沒有名為「$name」的清單';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return '該項目已不在「$name」中';
  }

  @override
  String get deepLinkInvalid => '這不是 Pandoo 連結';

  @override
  String get backup => '備份';

  @override
  String get storageUsed => '已用儲存空間';

  @override
  String get exportBackup => '匯出備份';

  @override
  String get backupSavedTitle => '備份已儲存';

  @override
  String backupSavedMessage(Object path) {
    return '已儲存至 $path';
  }

  @override
  String get backupFailedMessage => '無法寫入備份。請再試一次。';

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
  String get allArchivedTitle => '所有項目已封存';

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
  String get onboardingTitle1 => '歡迎使用 Pandoo';

  @override
  String get onboardingBody1 => '一款免費且私密的待辦清單應用程式。無需帳戶，也無需雲端。';

  @override
  String get onboardingTitle2 => '你的清單保存在此裝置上';

  @override
  String get onboardingBody2 => '所有內容都儲存在裝置上。可隨時匯出備份。';

  @override
  String get onboardingTitle3 => '快速找到內容';

  @override
  String get onboardingBody3 => '使用清單和標籤整理。將清單置頂即可保持在最上方。';

  @override
  String get onboardingNext => '下一步';

  @override
  String get onboardingStart => '開始使用';

  @override
  String get onboardingSample => '從範例清單開始';

  @override
  String get onboardingSkip => '略過';

  @override
  String get onboardingSwipeHint => '滑動查看更多';

  @override
  String get sampleListName => '雜貨';

  @override
  String get sampleItemMilk => '牛奶';

  @override
  String get sampleItemEggs => '雞蛋';

  @override
  String get sampleItemBread => '麵包';

  @override
  String get sampleListAdded => '已新增範例清單';

  @override
  String get emptyHomeTitle => '還沒有清單';

  @override
  String get emptyHomeBody => '建立清單即可開始。';

  @override
  String get emptyHomeCta => '建立清單';

  @override
  String get emptyListTitle => '這裡還沒有內容';

  @override
  String get emptyListCta => '新增項目';

  @override
  String get noResultsTitle => '沒有結果';

  @override
  String noResultsMessage(Object query) {
    return '沒有符合「$query」的項目';
  }

  @override
  String get clearSearch => '清除搜尋';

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
  String get widgetSectionTitle => '主畫面小工具';

  @override
  String get widgetSourceLabel => '小工具顯示';

  @override
  String get widgetSourceHint => '小工具會在開啟 Pandoo 或清單變更時更新。';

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

  @override
  String get whatsNew => '有什麼新內容';

  @override
  String get copyLink => '複製連結';

  @override
  String get linkCopied => '已複製連結';

  @override
  String get linkCopyFailed => '無法複製連結';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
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
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目',
      one: '1 個項目',
      zero: '無項目',
    );
    return '$_temp0';
  }

  @override
  String get settings => '設定';

  @override
  String get theme => '主題';

  @override
  String get toggleTheme => '切換主題';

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
  String get nameCannotBeEmpty => '名稱不可為空';

  @override
  String get pin => '置頂';

  @override
  String get unpin => '取消置頂';

  @override
  String get animateAddButton => '動畫';

  @override
  String get hapticFeedback => '觸感回饋';

  @override
  String get searchItems => '搜尋項目...';

  @override
  String completedItemLabel(Object title) {
    return '已完成：$title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return '未完成：$title';
  }

  @override
  String get reorderList => '重新排序清單';

  @override
  String get pinnedList => '已置頂清單';

  @override
  String get moreOptions => '更多選項';

  @override
  String get pinnedBoundaryMessage => '置頂的清單會保持在最上方。使用選單來置頂或取消置頂。';

  @override
  String get about => '關於';

  @override
  String versionLabel(Object version) {
    return '版本 $version';
  }

  @override
  String get builtBy => '由 Team Super Panda 開發';

  @override
  String get privacy => '隱私';

  @override
  String get privacyStatement =>
      'Pandoo 會將所有資料儲存在你的裝置上。沒有帳戶、沒有網路請求，也沒有遙測。你的資料永遠不會離開此裝置。';

  @override
  String get thirdPartyLicenses => '第三方授權';

  @override
  String get sourceCode => '原始碼';

  @override
  String get license => '授權';

  @override
  String get mitLicense => 'MIT 授權';

  @override
  String get settingsErrorTitle => '無法儲存設定';

  @override
  String get settingsErrorMessage => '變更已還原。請再試一次。';

  @override
  String get undo => '復原';

  @override
  String get itemDeleted => '項目已刪除';

  @override
  String get completedItemsRemoved => '已移除已完成項目';

  @override
  String get listDeleted => '清單已刪除';

  @override
  String get storageErrorTitle => '無法儲存';

  @override
  String get storageErrorMessage => '無法儲存變更。請再試一次。';

  @override
  String get startupErrorTitle => '無法開啟本機儲存空間';

  @override
  String get startupErrorMessage =>
      '你的資料仍在此裝置上。請先再試一次。如果重試持續失敗，可複製診斷資料或重設本機資料作為最後手段。';

  @override
  String get retry => '再試一次';

  @override
  String get copyDiagnostics => '複製診斷資料';

  @override
  String get diagnosticsCopied => '已複製診斷資料';

  @override
  String get resetLocalData => '重設本機資料';

  @override
  String get resetConfirmTitle => '重設本機資料？';

  @override
  String get resetConfirmMessage =>
      '這會刪除此裝置上的所有清單和設定，且無法復原。如果你需要協助救援資料，請先複製診斷資料。';

  @override
  String get nameTooLong => '名稱不可超過 80 個字元';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目無法讀取',
      one: '1 個項目無法讀取',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => '無法讀取整個資料檔案';

  @override
  String get exportRawData => '匯出原始資料';

  @override
  String rawDataSaved(String path) {
    return '原始資料已儲存至 $path';
  }

  @override
  String get rawDataExportFailed => '無法儲存原始資料。請再試一次。';

  @override
  String get deepLinkNotFoundTitle => '無法開啟連結';

  @override
  String deepLinkListNotFound(Object name) {
    return '沒有名為「$name」的清單';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return '該項目已不在「$name」中';
  }

  @override
  String get deepLinkInvalid => '這不是 Pandoo 連結';

  @override
  String get backup => '備份';

  @override
  String get storageUsed => '已用儲存空間';

  @override
  String get exportBackup => '匯出備份';

  @override
  String get backupSavedTitle => '備份已儲存';

  @override
  String backupSavedMessage(Object path) {
    return '已儲存至 $path';
  }

  @override
  String get backupFailedMessage => '無法寫入備份。請再試一次。';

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
  String get allArchivedTitle => '所有項目已封存';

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
  String get onboardingTitle1 => '歡迎使用 Pandoo';

  @override
  String get onboardingBody1 => '一款免費且私密的待辦清單應用程式。無需帳戶，也無需雲端。';

  @override
  String get onboardingTitle2 => '你的清單保存在此裝置上';

  @override
  String get onboardingBody2 => '所有內容都儲存在裝置上。可隨時匯出備份。';

  @override
  String get onboardingTitle3 => '快速找到內容';

  @override
  String get onboardingBody3 => '使用清單和標籤整理。將清單置頂即可保持在最上方。';

  @override
  String get onboardingNext => '下一步';

  @override
  String get onboardingStart => '開始使用';

  @override
  String get onboardingSample => '從範例清單開始';

  @override
  String get onboardingSkip => '略過';

  @override
  String get onboardingSwipeHint => '滑動查看更多';

  @override
  String get sampleListName => '雜貨';

  @override
  String get sampleItemMilk => '牛奶';

  @override
  String get sampleItemEggs => '雞蛋';

  @override
  String get sampleItemBread => '麵包';

  @override
  String get sampleListAdded => '已新增範例清單';

  @override
  String get emptyHomeTitle => '還沒有清單';

  @override
  String get emptyHomeBody => '建立清單即可開始。';

  @override
  String get emptyHomeCta => '建立清單';

  @override
  String get emptyListTitle => '這裡還沒有內容';

  @override
  String get emptyListCta => '新增項目';

  @override
  String get noResultsTitle => '沒有結果';

  @override
  String noResultsMessage(Object query) {
    return '沒有符合「$query」的項目';
  }

  @override
  String get clearSearch => '清除搜尋';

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
  String get widgetSectionTitle => '主畫面小工具';

  @override
  String get widgetSourceLabel => '小工具顯示';

  @override
  String get widgetSourceHint => '小工具會在開啟 Pandoo 或清單變更時更新。';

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

  @override
  String get whatsNew => '有什麼新內容';

  @override
  String get copyLink => '複製連結';

  @override
  String get linkCopied => '已複製連結';

  @override
  String get linkCopyFailed => '無法複製連結';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
