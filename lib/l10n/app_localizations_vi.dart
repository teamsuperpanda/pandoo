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
      other: '$count mục',
      one: '1 mục',
      zero: 'Không có mục nào',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Cài Đặt';

  @override
  String get theme => 'Giao Diện';

  @override
  String get toggleTheme => 'Đổi giao diện';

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
  String get nameCannotBeEmpty => 'Tên không được để trống';

  @override
  String get pin => 'Ghim';

  @override
  String get unpin => 'Bỏ ghim';

  @override
  String get animateAddButton => 'Hoạt ảnh';

  @override
  String get hapticFeedback => 'Phản hồi xúc giác';

  @override
  String get searchItems => 'Tìm mục...';

  @override
  String completedItemLabel(Object title) {
    return 'Đã hoàn thành: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Chưa hoàn thành: $title';
  }

  @override
  String get reorderList => 'Sắp xếp lại danh sách';

  @override
  String get pinnedList => 'Danh sách đã ghim';

  @override
  String get moreOptions => 'Tùy chọn khác';

  @override
  String get pinnedBoundaryMessage =>
      'Các danh sách đã ghim luôn ở trên cùng. Dùng menu để ghim hoặc bỏ ghim.';

  @override
  String get about => 'Giới thiệu';

  @override
  String versionLabel(Object version) {
    return 'Phiên bản $version';
  }

  @override
  String get builtBy => 'Được tạo bởi Team Super Panda';

  @override
  String get privacy => 'Quyền riêng tư';

  @override
  String get privacyStatement =>
      'Pandoo lưu mọi thứ trên thiết bị của bạn. Không có tài khoản, không có yêu cầu mạng và không có dữ liệu đo từ xa. Dữ liệu của bạn không bao giờ rời khỏi thiết bị.';

  @override
  String get thirdPartyLicenses => 'Giấy phép bên thứ ba';

  @override
  String get sourceCode => 'Mã nguồn';

  @override
  String get license => 'Giấy phép';

  @override
  String get mitLicense => 'Giấy phép MIT';

  @override
  String get settingsErrorTitle => 'Không thể lưu cài đặt';

  @override
  String get settingsErrorMessage => 'Thay đổi đã được hoàn tác. Thử lại.';

  @override
  String get undo => 'Hoàn tác';

  @override
  String get itemDeleted => 'Đã xóa mục';

  @override
  String get completedItemsRemoved => 'Đã xóa các mục đã hoàn thành';

  @override
  String get listDeleted => 'Đã xóa danh sách';

  @override
  String get storageErrorTitle => 'Không thể lưu';

  @override
  String get storageErrorMessage => 'Không thể lưu thay đổi. Thử lại.';

  @override
  String get startupErrorTitle => 'Không thể mở bộ nhớ trên thiết bị';

  @override
  String get startupErrorMessage =>
      'Dữ liệu của bạn vẫn còn trên thiết bị này. Hãy thử lại trước. Nếu thử lại vẫn thất bại, hãy sao chép chẩn đoán hoặc đặt lại dữ liệu cục bộ như biện pháp cuối cùng.';

  @override
  String get retry => 'Thử lại';

  @override
  String get copyDiagnostics => 'Sao chép chẩn đoán';

  @override
  String get diagnosticsCopied => 'Đã sao chép chẩn đoán';

  @override
  String get resetLocalData => 'Đặt lại dữ liệu cục bộ';

  @override
  String get resetConfirmTitle => 'Đặt lại dữ liệu cục bộ?';

  @override
  String get resetConfirmMessage =>
      'Thao tác này sẽ xóa mọi danh sách và cài đặt trên thiết bị này và không thể hoàn tác. Hãy sao chép chẩn đoán trước nếu bạn muốn được hỗ trợ khôi phục dữ liệu.';

  @override
  String get nameTooLong => 'Tên phải có 80 ký tự trở xuống';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Không thể đọc $count mục',
      one: 'Không thể đọc 1 mục',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Không thể đọc toàn bộ tệp dữ liệu';

  @override
  String get exportRawData => 'Xuất dữ liệu thô';

  @override
  String rawDataSaved(String path) {
    return 'Đã lưu dữ liệu thô vào $path';
  }

  @override
  String get rawDataExportFailed => 'Không thể lưu dữ liệu thô. Thử lại.';

  @override
  String get deepLinkNotFoundTitle => 'Không thể mở liên kết';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Không có danh sách nào tên \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Mục đó không còn trong \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Đó không phải liên kết Pandoo';

  @override
  String get backup => 'Sao lưu';

  @override
  String get storageUsed => 'Dung lượng đã dùng';

  @override
  String get exportBackup => 'Xuất bản sao lưu';

  @override
  String get backupSavedTitle => 'Đã lưu bản sao lưu';

  @override
  String backupSavedMessage(Object path) {
    return 'Đã lưu vào $path';
  }

  @override
  String get backupFailedMessage => 'Không thể ghi bản sao lưu. Thử lại.';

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
  String get allArchivedTitle => 'Tất cả mục đã được lưu trữ';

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
  String get onboardingTitle1 => 'Chào mừng đến với Pandoo';

  @override
  String get onboardingBody1 =>
      'Ứng dụng danh sách việc cần làm miễn phí và riêng tư. Không cần tài khoản, không cần đám mây.';

  @override
  String get onboardingTitle2 => 'Danh sách của bạn ở lại trên thiết bị này';

  @override
  String get onboardingBody2 =>
      'Mọi thứ được lưu trên thiết bị. Xuất bản sao lưu bất cứ khi nào bạn muốn.';

  @override
  String get onboardingTitle3 => 'Tìm mọi thứ thật nhanh';

  @override
  String get onboardingBody3 =>
      'Sắp xếp bằng danh sách và thẻ. Ghim một danh sách để giữ nó ở trên cùng.';

  @override
  String get onboardingNext => 'Tiếp theo';

  @override
  String get onboardingStart => 'Bắt đầu';

  @override
  String get onboardingSample => 'Bắt đầu với danh sách mẫu';

  @override
  String get onboardingSkip => 'Bỏ qua';

  @override
  String get onboardingSwipeHint => 'Vuốt để xem thêm';

  @override
  String get sampleListName => 'Tạp hóa';

  @override
  String get sampleItemMilk => 'Sữa';

  @override
  String get sampleItemEggs => 'Trứng';

  @override
  String get sampleItemBread => 'Bánh mì';

  @override
  String get sampleListAdded => 'Đã thêm danh sách mẫu';

  @override
  String get emptyHomeTitle => 'Chưa có danh sách nào';

  @override
  String get emptyHomeBody => 'Tạo một danh sách để bắt đầu.';

  @override
  String get emptyHomeCta => 'Tạo danh sách';

  @override
  String get emptyListTitle => 'Chưa có gì ở đây';

  @override
  String get emptyListCta => 'Thêm mục';

  @override
  String get noResultsTitle => 'Không có kết quả';

  @override
  String noResultsMessage(Object query) {
    return 'Không có mục nào khớp với \"$query\"';
  }

  @override
  String get clearSearch => 'Xóa tìm kiếm';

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
  String get widgetSectionTitle => 'Tiện ích màn hình chính';

  @override
  String get widgetSourceLabel => 'Tiện ích hiển thị';

  @override
  String get widgetSourceHint =>
      'Tiện ích cập nhật khi Pandoo mở hoặc danh sách của bạn thay đổi.';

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

  @override
  String get whatsNew => 'Có gì mới';

  @override
  String get copyLink => 'Sao chép liên kết';

  @override
  String get linkCopied => 'Đã sao chép liên kết';

  @override
  String get linkCopyFailed => 'Không thể sao chép liên kết';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
