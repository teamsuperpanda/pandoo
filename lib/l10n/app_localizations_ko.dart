// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => '판두';

  @override
  String get renameList => '목록 이름 바꾸기';

  @override
  String get listName => '목록 이름';

  @override
  String get cancel => '취소';

  @override
  String get rename => '이름 바꾸기';

  @override
  String get delete => '삭제';

  @override
  String get deleteList => '목록 삭제';

  @override
  String deleteConfirmation(Object listTitle) {
    return '정말로 \"$listTitle\"을(를) 삭제하시겠습니까?';
  }

  @override
  String get cleanCompleted => '완료된 항목 정리';

  @override
  String get cleanConfirmation => '이 목록에서 모든 완료된 항목을 제거하시겠습니까?';

  @override
  String get clean => '정리';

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
  String get settings => '설정';

  @override
  String get theme => '테마';

  @override
  String get system => '시스템';

  @override
  String get light => '라이트';

  @override
  String get dark => '다크';

  @override
  String get close => '닫기';

  @override
  String get listExists => '목록이 이미 존재함';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\'이(가) 이미 존재합니다';
  }

  @override
  String get addNewList => '새 목록 추가...';

  @override
  String get addNewItem => '새 항목 추가...';

  @override
  String get language => '언어';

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
  String get importBackup => '백업 가져오기';

  @override
  String get importPreviewTitle => '백업 가져오기';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return '이 백업에는 목록 $lists개와 항목 $items개가 있습니다.\n목록 $newLists개는 새 것이고 $replacedLists개는 이미 있습니다.\n항목 $newItems개는 새 것이고 $replacedItems개는 이미 있습니다.';
  }

  @override
  String get importReplaceHint => '바꾸면 현재 목록이 모두 삭제됩니다. 먼저 백업이 저장됩니다.';

  @override
  String get importMerge => '병합';

  @override
  String get importReplace => '모두 바꾸기';

  @override
  String get importCompleteTitle => '가져오기 완료';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '목록 $lists개와 항목 $items개를 가져왔습니다.';
  }

  @override
  String get importFailedTitle => '가져오기 실패';

  @override
  String get importFailedMessage => '백업을 가져올 수 없습니다. 목록은 변경되지 않았습니다. 다시 시도하세요.';

  @override
  String get importRestoreFailedMessage =>
      '가져오기에 실패했고 이전 목록을 복원할 수 없습니다. 이 가져오기 전에 Pandoo가 저장한 백업을 가져오세요.';

  @override
  String get exportCalendar => '캘린더 내보내기';

  @override
  String get exportCsv => 'CSV 내보내기';

  @override
  String get csvFailedMessage => '파일을 쓸 수 없습니다. 다시 시도하세요.';

  @override
  String get csvShareFailedMessage => '파일을 공유할 수 없습니다. 다시 시도하세요.';

  @override
  String get encryptExport => '백업 암호화';

  @override
  String get encryptExportWarning =>
      '잃어버린 암호 문구를 복구할 방법은 없습니다. 잊어버리면 백업을 열 수 없습니다.';

  @override
  String get passphrase => '암호 문구';

  @override
  String get confirmPassphrase => '암호 문구 확인';

  @override
  String get passphraseMismatch => '암호 문구가 일치하지 않습니다.';

  @override
  String get archive => '보관함';

  @override
  String get archiveEmpty => '보관된 항목이 없습니다';

  @override
  String get restore => '복원';

  @override
  String get permanentDelete => '영구 삭제';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\"을(를) 영구 삭제하시겠습니까? 이 작업은 되돌릴 수 없습니다.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$total개 중 $completed개 완료';
  }

  @override
  String get firstRunHeadline => 'Pandoo에 오신 것을 환영합니다';

  @override
  String get firstRunBody =>
      '목록은 이 기기에 저장됩니다. 아래에서 목록을 만들고 메뉴에서 고정, 이름 변경 또는 삭제할 수 있습니다.';

  @override
  String get firstRunCreateList => '첫 목록 만들기';

  @override
  String get firstRunSample => '샘플 목록으로 시작';

  @override
  String get sampleListName => '식료품';

  @override
  String get sampleItemMilk => '우유';

  @override
  String get sampleItemEggs => '달걀';

  @override
  String get sampleItemBread => '빵';

  @override
  String get firstRunSkip => '건너뛰기';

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
  String get noResultsTitle => '결과 없음';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => '마감일';

  @override
  String get dueTime => '마감 시간';

  @override
  String get clearDueDate => '마감일 지우기';

  @override
  String get sortByDueDate => '마감일순 정렬';

  @override
  String get showArchived => '보관된 항목 표시';

  @override
  String get accentGreen => '녹색';

  @override
  String get accentBlue => '파란색';

  @override
  String get accentPurple => '보라색';

  @override
  String get accentOrange => '주황색';

  @override
  String get priority => '우선순위';

  @override
  String get priorityNone => '없음';

  @override
  String get priorityLow => '낮음';

  @override
  String get priorityMedium => '보통';

  @override
  String get priorityHigh => '높음';

  @override
  String get sortByPriority => '우선순위로 정렬';

  @override
  String get note => '메모';

  @override
  String get searchIncludeNotes => '메모 검색';

  @override
  String get dragToReorder => '드래그하여 순서 변경';

  @override
  String get tags => '태그';

  @override
  String get addTagsHint => '태그를 쉼표로 구분해 추가';

  @override
  String get noTagsYet => '아직 태그가 없습니다';

  @override
  String get notificationPermissionTitle => '마감일 알림 켜기';

  @override
  String get notificationPermissionMessage =>
      '시간이 있는 항목의 시간이 되면 Pandoo가 알려드립니다. 알림은 이 기기에만 저장됩니다.';

  @override
  String get notificationPermissionAction => '알림 켜기';

  @override
  String get agendaTitle => '오늘 및 예정';

  @override
  String get todayTab => '오늘';

  @override
  String get upcomingTab => '예정';

  @override
  String get nothingDueToday => '오늘 마감된 항목이 없습니다';

  @override
  String get noUpcomingItems => '예정된 항목이 없습니다';

  @override
  String get quickAddTitle => '빠른 추가';

  @override
  String get quickAddHint => '할 일, 예: 내일 17:00';

  @override
  String get quickAddList => '목록';

  @override
  String get quickAddNoDate => '날짜 없음';

  @override
  String get quickAddSave => '추가';

  @override
  String get customizeList => '목록 맞춤설정';

  @override
  String get listIcon => '아이콘';

  @override
  String get listColor => '색상';

  @override
  String get listDefault => '기본값';

  @override
  String get save => '저장';

  @override
  String get addSubtask => '하위 작업 추가';

  @override
  String get completeSubtasksTitle => '하위 작업도 완료할까요?';

  @override
  String get completeSubtasksAll => '하위 작업 완료';

  @override
  String get completeOnlyItem => '이 항목만';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '하위 작업 $count개도 삭제됩니다.',
      one: '하위 작업 1개도 삭제됩니다.',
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
  String get repeat => '반복';

  @override
  String get repeatEvery => '매';

  @override
  String get repeatDaily => '매일';

  @override
  String get repeatWeekly => '매주';

  @override
  String get repeatMonthly => '매월';

  @override
  String get repeatYearly => '매년';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일마다',
      one: '매일',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count주마다',
      one: '매주',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개월마다',
      one: '매월',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count년마다',
      one: '매년',
    );
    return '$_temp0';
  }
}
