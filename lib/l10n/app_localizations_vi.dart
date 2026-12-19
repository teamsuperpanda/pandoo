// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Đổi Tên Danh Sách';

  @override
  String get listName => 'Tên Danh Sách';

  @override
  String get cancel => 'Hủy';

  @override
  String get rename => 'Đổi Tên';

  @override
  String get delete => 'Xóa';

  @override
  String get deleteList => 'Xóa Danh Sách';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Bạn có chắc chắn muốn xóa \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Xóa Mục Đã Hoàn Thành';

  @override
  String get cleanConfirmation =>
      'Xóa tất cả các mục đã hoàn thành khỏi danh sách này?';

  @override
  String get clean => 'Xóa';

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
  String get settings => 'Cài Đặt';

  @override
  String get theme => 'Giao Diện';

  @override
  String get system => 'Hệ Thống';

  @override
  String get light => 'Sáng';

  @override
  String get dark => 'Tối';

  @override
  String get close => 'Đóng';

  @override
  String get listExists => 'Danh Sách Đã Tồn Tại';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' đã tồn tại';
  }

  @override
  String get addNewList => 'Thêm danh sách mới...';

  @override
  String get addNewItem => 'Thêm mục mới...';

  @override
  String get language => 'Ngôn ngữ';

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
  String get importBackup => 'Nhập bản sao lưu';

  @override
  String get importPreviewTitle => 'Nhập bản sao lưu';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Bản sao lưu này có $lists danh sách và $items mục.\n$newLists danh sách là mới và $replacedLists đã tồn tại.\n$newItems mục là mới và $replacedItems đã tồn tại.';
  }

  @override
  String get importReplaceHint =>
      'Thay thế sẽ xóa mọi danh sách hiện tại. Một bản sao lưu được lưu trước.';

  @override
  String get importMerge => 'Hợp nhất';

  @override
  String get importReplace => 'Thay thế tất cả';

  @override
  String get importCompleteTitle => 'Nhập hoàn tất';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Đã nhập $lists danh sách và $items mục.';
  }

  @override
  String get importFailedTitle => 'Nhập thất bại';

  @override
  String get importFailedMessage =>
      'Không thể nhập bản sao lưu. Danh sách của bạn không bị thay đổi. Hãy thử lại.';

  @override
  String get importRestoreFailedMessage =>
      'Nhập thất bại và không thể khôi phục danh sách trước đó. Hãy nhập bản sao lưu mà Pandoo đã lưu trước lần nhập này.';

  @override
  String get exportCalendar => 'Xuất lịch';

  @override
  String get exportCsv => 'Xuất CSV';

  @override
  String get csvFailedMessage => 'Không thể ghi tệp. Thử lại.';

  @override
  String get csvShareFailedMessage => 'Không thể chia sẻ tệp. Thử lại.';

  @override
  String get encryptExport => 'Mã hóa bản sao lưu';

  @override
  String get encryptExportWarning =>
      'Không có cách nào khôi phục cụm mật khẩu đã mất. Nếu quên, bạn sẽ không thể mở bản sao lưu.';

  @override
  String get passphrase => 'Cụm mật khẩu';

  @override
  String get confirmPassphrase => 'Xác nhận cụm mật khẩu';

  @override
  String get passphraseMismatch => 'Cụm mật khẩu không khớp.';

  @override
  String get archive => 'Lưu trữ';

  @override
  String get archiveEmpty => 'Không có mục nào được lưu trữ';

  @override
  String get restore => 'Khôi phục';

  @override
  String get permanentDelete => 'Xóa vĩnh viễn';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Xóa vĩnh viễn \"$listTitle\"? Không thể hoàn tác thao tác này.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Đã hoàn thành $completed/$total';
  }

  @override
  String get firstRunHeadline => 'Chào mừng đến với Pandoo';

  @override
  String get firstRunBody =>
      'Danh sách của bạn ở lại trên thiết bị này. Tạo một danh sách bên dưới, sau đó ghim, đổi tên hoặc xóa từ menu của nó.';

  @override
  String get firstRunCreateList => 'Tạo danh sách đầu tiên của bạn';

  @override
  String get firstRunSample => 'Bắt đầu với danh sách mẫu';

  @override
  String get sampleListName => 'Tạp hóa';

  @override
  String get sampleItemMilk => 'Sữa';

  @override
  String get sampleItemEggs => 'Trứng';

  @override
  String get sampleItemBread => 'Bánh mì';

  @override
  String get firstRunSkip => 'Bỏ qua';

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
  String get noResultsTitle => 'Không có kết quả';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Ngày đến hạn';

  @override
  String get dueTime => 'Giờ đến hạn';

  @override
  String get clearDueDate => 'Xóa ngày đến hạn';

  @override
  String get sortByDueDate => 'Sắp xếp theo ngày đến hạn';

  @override
  String get showArchived => 'Hiển thị mục đã lưu trữ';

  @override
  String get accentGreen => 'Xanh lá';

  @override
  String get accentBlue => 'Xanh dương';

  @override
  String get accentPurple => 'Tím';

  @override
  String get accentOrange => 'Cam';

  @override
  String get priority => 'Mức ưu tiên';

  @override
  String get priorityNone => 'Không có';

  @override
  String get priorityLow => 'Thấp';

  @override
  String get priorityMedium => 'Trung bình';

  @override
  String get priorityHigh => 'Cao';

  @override
  String get sortByPriority => 'Sắp xếp theo mức ưu tiên';

  @override
  String get note => 'Ghi chú';

  @override
  String get searchIncludeNotes => 'Tìm trong ghi chú';

  @override
  String get dragToReorder => 'Kéo để sắp xếp lại';

  @override
  String get tags => 'Thẻ';

  @override
  String get addTagsHint => 'Thêm thẻ, phân tách bằng dấu phẩy';

  @override
  String get noTagsYet => 'Chưa có thẻ nào';

  @override
  String get notificationPermissionTitle => 'Bật nhắc nhở ngày đến hạn';

  @override
  String get notificationPermissionMessage =>
      'Pandoo có thể nhắc bạn khi đến giờ của một mục có giờ cụ thể. Nhắc nhở chỉ lưu trên thiết bị này.';

  @override
  String get notificationPermissionAction => 'Bật thông báo';

  @override
  String get agendaTitle => 'Hôm nay và sắp tới';

  @override
  String get todayTab => 'Hôm nay';

  @override
  String get upcomingTab => 'Sắp tới';

  @override
  String get nothingDueToday => 'Hôm nay không có gì';

  @override
  String get noUpcomingItems => 'Không có mục sắp tới';

  @override
  String get quickAddTitle => 'Thêm nhanh';

  @override
  String get quickAddHint => 'Nhiệm vụ, vd. mai 17:00';

  @override
  String get quickAddList => 'Danh sách';

  @override
  String get quickAddNoDate => 'Không có ngày';

  @override
  String get quickAddSave => 'Thêm';

  @override
  String get customizeList => 'Tùy chỉnh danh sách';

  @override
  String get listIcon => 'Biểu tượng';

  @override
  String get listColor => 'Màu';

  @override
  String get listDefault => 'Mặc định';

  @override
  String get save => 'Lưu';

  @override
  String get addSubtask => 'Thêm tác vụ con';

  @override
  String get completeSubtasksTitle => 'Hoàn thành các tác vụ con?';

  @override
  String get completeSubtasksAll => 'Hoàn thành tác vụ con';

  @override
  String get completeOnlyItem => 'Chỉ mục này';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tác vụ con cũng sẽ bị xóa.',
      one: '1 tác vụ con cũng sẽ bị xóa.',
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
  String get repeat => 'Lặp lại';

  @override
  String get repeatEvery => 'Mỗi';

  @override
  String get repeatDaily => 'Hàng ngày';

  @override
  String get repeatWeekly => 'Hàng tuần';

  @override
  String get repeatMonthly => 'Hàng tháng';

  @override
  String get repeatYearly => 'Hàng năm';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mỗi $count ngày',
      one: 'Hàng ngày',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mỗi $count tuần',
      one: 'Hàng tuần',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mỗi $count tháng',
      one: 'Hàng tháng',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mỗi $count năm',
      one: 'Hàng năm',
    );
    return '$_temp0';
  }
}
