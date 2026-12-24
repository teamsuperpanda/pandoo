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
      other: '$count รายการย่อย',
      one: '1 รายการย่อย',
      zero: 'ไม่มีรายการย่อย',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'การตั้งค่า';

  @override
  String get theme => 'ธีม';

  @override
  String get toggleTheme => 'สลับธีม';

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
  String get nameCannotBeEmpty => 'ชื่อต้องไม่ว่างเปล่า';

  @override
  String get pin => 'ปักหมุด';

  @override
  String get unpin => 'เลิกปักหมุด';

  @override
  String get animateAddButton => 'แอนิเมชัน';

  @override
  String get hapticFeedback => 'ผลตอบรับแบบสั่น';

  @override
  String get searchItems => 'ค้นหารายการ...';

  @override
  String completedItemLabel(Object title) {
    return 'เสร็จสิ้น: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'ยังไม่เสร็จ: $title';
  }

  @override
  String get reorderList => 'จัดลำดับรายการใหม่';

  @override
  String get pinnedList => 'รายการที่ปักหมุด';

  @override
  String get moreOptions => 'ตัวเลือกเพิ่มเติม';

  @override
  String get pinnedBoundaryMessage =>
      'รายการที่ปักหมุดจะอยู่ด้านบนสุด ใช้เมนูเพื่อปักหมุดหรือเลิกปักหมุด';

  @override
  String get about => 'เกี่ยวกับ';

  @override
  String versionLabel(Object version) {
    return 'เวอร์ชัน $version';
  }

  @override
  String get builtBy => 'สร้างโดย Team Super Panda';

  @override
  String get privacy => 'ความเป็นส่วนตัว';

  @override
  String get privacyStatement =>
      'Pandoo เก็บทุกอย่างไว้บนอุปกรณ์ของคุณ ไม่มีบัญชี ไม่มีการส่งคำขอเครือข่าย และไม่มีการเก็บข้อมูลการใช้งาน ข้อมูลของคุณจะไม่ออกจากอุปกรณ์';

  @override
  String get thirdPartyLicenses => 'สัญญาอนุญาตของบุคคลที่สาม';

  @override
  String get sourceCode => 'ซอร์สโค้ด';

  @override
  String get license => 'สัญญาอนุญาต';

  @override
  String get mitLicense => 'สัญญาอนุญาต MIT';

  @override
  String get settingsErrorTitle => 'บันทึกการตั้งค่าไม่สำเร็จ';

  @override
  String get settingsErrorMessage => 'การเปลี่ยนแปลงถูกย้อนกลับ ลองอีกครั้ง';

  @override
  String get undo => 'เลิกทำ';

  @override
  String get itemDeleted => 'ลบรายการย่อยแล้ว';

  @override
  String get completedItemsRemoved => 'ลบรายการย่อยที่เสร็จสิ้นแล้ว';

  @override
  String get listDeleted => 'ลบรายการแล้ว';

  @override
  String get storageErrorTitle => 'บันทึกไม่สำเร็จ';

  @override
  String get storageErrorMessage =>
      'ไม่สามารถบันทึกการเปลี่ยนแปลงได้ ลองอีกครั้ง';

  @override
  String get startupErrorTitle => 'ไม่สามารถเปิดที่จัดเก็บข้อมูลในอุปกรณ์ได้';

  @override
  String get startupErrorMessage =>
      'ข้อมูลของคุณยังอยู่บนอุปกรณ์นี้ โปรดลองอีกครั้งก่อน หากลองซ้ำแล้วยังล้มเหลว ให้คัดลอกข้อมูลวินิจฉัยหรือรีเซ็ตข้อมูลในอุปกรณ์เป็นทางเลือกสุดท้าย';

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String get copyDiagnostics => 'คัดลอกข้อมูลวินิจฉัย';

  @override
  String get diagnosticsCopied => 'คัดลอกข้อมูลวินิจฉัยแล้ว';

  @override
  String get resetLocalData => 'รีเซ็ตข้อมูลในอุปกรณ์';

  @override
  String get resetConfirmTitle => 'รีเซ็ตข้อมูลในอุปกรณ์?';

  @override
  String get resetConfirmMessage =>
      'การดำเนินการนี้จะลบรายการและการตั้งค่าทั้งหมดบนอุปกรณ์นี้และไม่สามารถย้อนกลับได้ คัดลอกข้อมูลวินิจฉัยก่อน หากต้องการความช่วยเหลือในการกู้คืนข้อมูล';

  @override
  String get nameTooLong => 'ชื่อต้องมีไม่เกิน 80 ตัวอักษร';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ไม่สามารถอ่านได้ $count รายการย่อย',
      one: 'ไม่สามารถอ่านได้ 1 รายการย่อย',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'ไม่สามารถอ่านไฟล์ข้อมูลทั้งหมดได้';

  @override
  String get exportRawData => 'ส่งออกข้อมูลดิบ';

  @override
  String rawDataSaved(String path) {
    return 'บันทึกข้อมูลดิบไปที่ $path แล้ว';
  }

  @override
  String get rawDataExportFailed => 'ไม่สามารถบันทึกข้อมูลดิบได้ ลองอีกครั้ง';

  @override
  String get deepLinkNotFoundTitle => 'ไม่สามารถเปิดลิงก์ได้';

  @override
  String deepLinkListNotFound(Object name) {
    return 'ไม่มีรายการชื่อ \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'รายการย่อยนั้นไม่อยู่ใน \"$name\" แล้ว';
  }

  @override
  String get deepLinkInvalid => 'นี่ไม่ใช่ลิงก์ Pandoo';

  @override
  String get backup => 'สำรองข้อมูล';

  @override
  String get storageUsed => 'พื้นที่จัดเก็บที่ใช้';

  @override
  String get exportBackup => 'ส่งออกข้อมูลสำรอง';

  @override
  String get backupSavedTitle => 'บันทึกข้อมูลสำรองแล้ว';

  @override
  String backupSavedMessage(Object path) {
    return 'บันทึกไปที่ $path แล้ว';
  }

  @override
  String get backupFailedMessage => 'ไม่สามารถเขียนข้อมูลสำรองได้ ลองอีกครั้ง';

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
  String get allArchivedTitle => 'รายการทั้งหมดถูกเก็บถาวรแล้ว';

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
  String get onboardingTitle1 => 'ยินดีต้อนรับสู่ Pandoo';

  @override
  String get onboardingBody1 =>
      'แอปรายการสิ่งที่ต้องทำฟรีและเป็นส่วนตัว ไม่มีบัญชีและไม่มีคลาวด์';

  @override
  String get onboardingTitle2 => 'รายการของคุณจะอยู่ในอุปกรณ์นี้';

  @override
  String get onboardingBody2 =>
      'ทุกอย่างเก็บไว้ในอุปกรณ์ ส่งออกข้อมูลสำรองได้ทุกเมื่อที่ต้องการ';

  @override
  String get onboardingTitle3 => 'ค้นหาสิ่งต่าง ๆ ได้รวดเร็ว';

  @override
  String get onboardingBody3 =>
      'จัดระเบียบด้วยรายการและแท็ก ปักหมุดรายการเพื่อให้อยู่ด้านบนสุด';

  @override
  String get onboardingNext => 'ถัดไป';

  @override
  String get onboardingStart => 'เริ่มต้น';

  @override
  String get onboardingSample => 'เริ่มด้วยรายการตัวอย่าง';

  @override
  String get onboardingSkip => 'ข้าม';

  @override
  String get onboardingSwipeHint => 'ปัดเพื่อดูเพิ่มเติม';

  @override
  String get sampleListName => 'ของชำ';

  @override
  String get sampleItemMilk => 'นม';

  @override
  String get sampleItemEggs => 'ไข่';

  @override
  String get sampleItemBread => 'ขนมปัง';

  @override
  String get sampleListAdded => 'เพิ่มรายการตัวอย่างแล้ว';

  @override
  String get emptyHomeTitle => 'ยังไม่มีรายการ';

  @override
  String get emptyHomeBody => 'สร้างรายการเพื่อเริ่มต้น';

  @override
  String get emptyHomeCta => 'สร้างรายการ';

  @override
  String get emptyListTitle => 'ยังไม่มีรายการย่อยที่นี่';

  @override
  String get emptyListCta => 'เพิ่มรายการย่อย';

  @override
  String get noResultsTitle => 'ไม่พบผลลัพธ์';

  @override
  String noResultsMessage(Object query) {
    return 'ไม่พบรายการย่อยที่ตรงกับ \"$query\"';
  }

  @override
  String get clearSearch => 'ล้างการค้นหา';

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
  String get widgetSectionTitle => 'วิดเจ็ตหน้าจอหลัก';

  @override
  String get widgetSourceLabel => 'วิดเจ็ตแสดง';

  @override
  String get widgetSourceHint =>
      'วิดเจ็ตจะอัปเดตเมื่อเปิด Pandoo หรือรายการของคุณเปลี่ยนแปลง';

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

  @override
  String get whatsNew => 'มีอะไรใหม่';

  @override
  String get copyLink => 'คัดลอกลิงก์';

  @override
  String get linkCopied => 'คัดลอกลิงก์แล้ว';

  @override
  String get linkCopyFailed => 'ไม่สามารถคัดลอกลิงก์ได้';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
