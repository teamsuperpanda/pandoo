// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'แพนดู';

  @override
  String get renameList => 'เปลี่ยนชื่อรายการ';

  @override
  String get listName => 'ชื่อรายการ';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get rename => 'เปลี่ยนชื่อ';

  @override
  String get delete => 'ลบ';

  @override
  String get deleteList => 'ลบรายการ';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'ล้างรายการที่เสร็จสิ้น';

  @override
  String get cleanConfirmation => 'ลบรายการที่เสร็จสิ้นทั้งหมดจากรายการนี้?';

  @override
  String get clean => 'ล้าง';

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
  String get settings => 'การตั้งค่า';

  @override
  String get theme => 'ธีม';

  @override
  String get system => 'ระบบ';

  @override
  String get light => 'สว่าง';

  @override
  String get dark => 'มืด';

  @override
  String get close => 'ปิด';

  @override
  String get listExists => 'มีรายการนี้อยู่แล้ว';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' มีอยู่แล้ว';
  }

  @override
  String get addNewList => 'เพิ่มรายการใหม่...';

  @override
  String get addNewItem => 'เพิ่มรายการใหม่...';

  @override
  String get language => 'ภาษา';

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
  String get importBackup => 'นำเข้าข้อมูลสำรอง';

  @override
  String get importPreviewTitle => 'นำเข้าข้อมูลสำรอง';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'ข้อมูลสำรองนี้มี $lists รายการ และ $items รายการย่อย\n$newLists รายการเป็นรายการใหม่ และ $replacedLists มีอยู่แล้ว\n$newItems รายการย่อยเป็นรายการใหม่ และ $replacedItems มีอยู่แล้ว';
  }

  @override
  String get importReplaceHint =>
      'การแทนที่จะลบรายการปัจจุบันทั้งหมด ระบบจะบันทึกข้อมูลสำรองก่อน';

  @override
  String get importMerge => 'รวม';

  @override
  String get importReplace => 'แทนที่ทั้งหมด';

  @override
  String get importCompleteTitle => 'นำเข้าเสร็จสิ้น';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'นำเข้า $lists รายการ และ $items รายการย่อยแล้ว';
  }

  @override
  String get importFailedTitle => 'การนำเข้าล้มเหลว';

  @override
  String get importFailedMessage =>
      'นำเข้าข้อมูลสำรองไม่สำเร็จ รายการของคุณไม่ถูกเปลี่ยนแปลง ลองอีกครั้ง';

  @override
  String get importRestoreFailedMessage =>
      'การนำเข้าล้มเหลวและไม่สามารถกู้คืนรายการก่อนหน้าได้ นำเข้าข้อมูลสำรองที่ Pandoo บันทึกไว้ก่อนการนำเข้านี้';

  @override
  String get exportCalendar => 'ส่งออกปฏิทิน';

  @override
  String get exportCsv => 'ส่งออก CSV';

  @override
  String get csvFailedMessage => 'ไม่สามารถเขียนไฟล์ได้ ลองอีกครั้ง';

  @override
  String get csvShareFailedMessage => 'ไม่สามารถแชร์ไฟล์ได้ ลองอีกครั้ง';

  @override
  String get encryptExport => 'เข้ารหัสสำรองข้อมูล';

  @override
  String get encryptExportWarning =>
      'ไม่มีวิธีกู้คืนวลีรหัสผ่านที่สูญหาย หากลืม จะไม่สามารถเปิดไฟล์สำรองได้';

  @override
  String get passphrase => 'วลีรหัสผ่าน';

  @override
  String get confirmPassphrase => 'ยืนยันวลีรหัสผ่าน';

  @override
  String get passphraseMismatch => 'วลีรหัสผ่านไม่ตรงกัน';

  @override
  String get archive => 'คลังเก็บ';

  @override
  String get archiveEmpty => 'ไม่มีรายการที่เก็บถาวร';

  @override
  String get restore => 'กู้คืน';

  @override
  String get permanentDelete => 'ลบถาวร';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'ลบ \"$listTitle\" อย่างถาวรหรือไม่? การกระทำนี้ไม่สามารถย้อนกลับได้';
  }

  @override
  String listProgress(int completed, int total) {
    return 'เสร็จสิ้น $completed จาก $total';
  }

  @override
  String get firstRunHeadline => 'ยินดีต้อนรับสู่ Pandoo';

  @override
  String get firstRunBody =>
      'รายการของคุณจะอยู่ในอุปกรณ์นี้ สร้างรายการด้านล่าง แล้วปักหมุด เปลี่ยนชื่อ หรือลบได้จากเมนู';

  @override
  String get firstRunCreateList => 'สร้างรายการแรกของคุณ';

  @override
  String get firstRunSample => 'เริ่มด้วยรายการตัวอย่าง';

  @override
  String get sampleListName => 'ของชำ';

  @override
  String get sampleItemMilk => 'นม';

  @override
  String get sampleItemEggs => 'ไข่';

  @override
  String get sampleItemBread => 'ขนมปัง';

  @override
  String get firstRunSkip => 'ข้าม';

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
  String get noResultsTitle => 'ไม่พบผลลัพธ์';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'กำหนดส่ง';

  @override
  String get dueTime => 'เวลากำหนดส่ง';

  @override
  String get clearDueDate => 'ล้างกำหนดส่ง';

  @override
  String get sortByDueDate => 'เรียงตามกำหนดส่ง';

  @override
  String get showArchived => 'แสดงรายการที่เก็บถาวร';

  @override
  String get accentGreen => 'เขียว';

  @override
  String get accentBlue => 'น้ำเงิน';

  @override
  String get accentPurple => 'ม่วง';

  @override
  String get accentOrange => 'ส้ม';

  @override
  String get priority => 'ลำดับความสำคัญ';

  @override
  String get priorityNone => 'ไม่มี';

  @override
  String get priorityLow => 'ต่ำ';

  @override
  String get priorityMedium => 'ปานกลาง';

  @override
  String get priorityHigh => 'สูง';

  @override
  String get sortByPriority => 'เรียงตามลำดับความสำคัญ';

  @override
  String get note => 'บันทึก';

  @override
  String get searchIncludeNotes => 'ค้นหาในบันทึก';

  @override
  String get dragToReorder => 'ลากเพื่อจัดลำดับใหม่';

  @override
  String get tags => 'แท็ก';

  @override
  String get addTagsHint => 'เพิ่มแท็กโดยคั่นด้วยจุลภาค';

  @override
  String get noTagsYet => 'ยังไม่มีแท็ก';

  @override
  String get notificationPermissionTitle => 'เปิดการเตือนวันครบกำหนด';

  @override
  String get notificationPermissionMessage =>
      'Pandoo สามารถเตือนคุณเมื่อถึงเวลาของรายการที่มีเวลา การเตือนจะอยู่บนอุปกรณ์นี้เท่านั้น';

  @override
  String get notificationPermissionAction => 'เปิดการแจ้งเตือน';

  @override
  String get agendaTitle => 'วันนี้และกำลังจะมาถึง';

  @override
  String get todayTab => 'วันนี้';

  @override
  String get upcomingTab => 'กำลังจะมาถึง';

  @override
  String get nothingDueToday => 'ไม่มีรายการครบกำหนดวันนี้';

  @override
  String get noUpcomingItems => 'ไม่มีรายการที่จะมาถึง';

  @override
  String get quickAddTitle => 'เพิ่มด่วน';

  @override
  String get quickAddHint => 'งาน เช่น พรุ่งนี้ 17:00';

  @override
  String get quickAddList => 'รายการ';

  @override
  String get quickAddNoDate => 'ไม่มีวันที่';

  @override
  String get quickAddSave => 'เพิ่ม';

  @override
  String get customizeList => 'ปรับแต่งรายการ';

  @override
  String get listIcon => 'ไอคอน';

  @override
  String get listColor => 'สี';

  @override
  String get listDefault => 'ค่าเริ่มต้น';

  @override
  String get save => 'บันทึก';

  @override
  String get addSubtask => 'เพิ่มงานย่อย';

  @override
  String get completeSubtasksTitle => 'ทำเครื่องหมายงานย่อยว่าเสร็จสิ้นหรือไม่';

  @override
  String get completeSubtasksAll => 'ทำเครื่องหมายงานย่อยว่าเสร็จสิ้น';

  @override
  String get completeOnlyItem => 'เฉพาะรายการนี้';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'งานย่อย $count รายการจะถูกลบด้วย',
      one: 'งานย่อย 1 รายการจะถูกลบด้วย',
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
  String get repeat => 'ทำซ้ำ';

  @override
  String get repeatEvery => 'ทุก';

  @override
  String get repeatDaily => 'รายวัน';

  @override
  String get repeatWeekly => 'รายสัปดาห์';

  @override
  String get repeatMonthly => 'รายเดือน';

  @override
  String get repeatYearly => 'รายปี';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทุก $count วัน',
      one: 'ทุกวัน',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทุก $count สัปดาห์',
      one: 'ทุกสัปดาห์',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทุก $count เดือน',
      one: 'ทุกเดือน',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทุก $count ปี',
      one: 'ทุกปี',
    );
    return '$_temp0';
  }
}
