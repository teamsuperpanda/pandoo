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
      other: '항목 $count개',
      one: '항목 1개',
      zero: '항목 없음',
    );
    return '$_temp0';
  }

  @override
  String get settings => '설정';

  @override
  String get theme => '테마';

  @override
  String get toggleTheme => '테마 전환';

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
  String get nameCannotBeEmpty => '이름은 비워 둘 수 없습니다';

  @override
  String get pin => '고정';

  @override
  String get unpin => '고정 해제';

  @override
  String get animateAddButton => '애니메이션';

  @override
  String get hapticFeedback => '햅틱 피드백';

  @override
  String get searchItems => '항목 검색...';

  @override
  String completedItemLabel(Object title) {
    return '완료: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return '미완료: $title';
  }

  @override
  String get reorderList => '목록 순서 변경';

  @override
  String get pinnedList => '고정된 목록';

  @override
  String get moreOptions => '추가 옵션';

  @override
  String get pinnedBoundaryMessage =>
      '고정된 목록은 항상 맨 위에 표시됩니다. 메뉴에서 고정하거나 고정을 해제할 수 있습니다.';

  @override
  String get about => '앱 정보';

  @override
  String versionLabel(Object version) {
    return '버전 $version';
  }

  @override
  String get builtBy => 'Team Super Panda 개발';

  @override
  String get privacy => '개인정보 보호';

  @override
  String get privacyStatement =>
      'Pandoo는 모든 데이터를 기기에 저장합니다. 계정, 네트워크 요청, 원격 측정이 없습니다. 데이터는 절대 기기를 벗어나지 않습니다.';

  @override
  String get thirdPartyLicenses => '서드파티 라이선스';

  @override
  String get sourceCode => '소스 코드';

  @override
  String get license => '라이선스';

  @override
  String get mitLicense => 'MIT 라이선스';

  @override
  String get settingsErrorTitle => '설정을 저장할 수 없음';

  @override
  String get settingsErrorMessage => '변경 사항이 되돌려졌습니다. 다시 시도하세요.';

  @override
  String get undo => '실행 취소';

  @override
  String get itemDeleted => '항목 삭제됨';

  @override
  String get completedItemsRemoved => '완료된 항목을 제거했습니다';

  @override
  String get listDeleted => '목록 삭제됨';

  @override
  String get storageErrorTitle => '저장할 수 없음';

  @override
  String get storageErrorMessage => '변경 사항을 저장할 수 없습니다. 다시 시도하세요.';

  @override
  String get startupErrorTitle => '로컬 저장소를 열 수 없음';

  @override
  String get startupErrorMessage =>
      '데이터는 아직 이 기기에 있습니다. 먼저 다시 시도하세요. 계속 실패하면 마지막 수단으로 진단 정보를 복사하거나 로컬 데이터를 초기화하세요.';

  @override
  String get retry => '다시 시도';

  @override
  String get copyDiagnostics => '진단 정보 복사';

  @override
  String get diagnosticsCopied => '진단 정보가 복사됨';

  @override
  String get resetLocalData => '로컬 데이터 초기화';

  @override
  String get resetConfirmTitle => '로컬 데이터를 초기화할까요?';

  @override
  String get resetConfirmMessage =>
      '이 기기의 모든 목록과 설정이 삭제되며 되돌릴 수 없습니다. 데이터 복구 지원이 필요하면 먼저 진단 정보를 복사하세요.';

  @override
  String get nameTooLong => '이름은 80자 이하여야 합니다';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 읽을 수 없습니다',
      one: '항목 1개를 읽을 수 없습니다',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => '데이터 파일 전체를 읽을 수 없습니다';

  @override
  String get exportRawData => '원시 데이터 내보내기';

  @override
  String rawDataSaved(String path) {
    return '원시 데이터를 $path에 저장했습니다';
  }

  @override
  String get rawDataExportFailed => '원시 데이터를 저장할 수 없습니다. 다시 시도하세요.';

  @override
  String get deepLinkNotFoundTitle => '링크를 열 수 없음';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\"라는 목록이 없습니다';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return '해당 항목은 더 이상 \"$name\"에 없습니다';
  }

  @override
  String get deepLinkInvalid => 'Pandoo 링크가 아닙니다';

  @override
  String get backup => '백업';

  @override
  String get storageUsed => '사용된 저장공간';

  @override
  String get exportBackup => '백업 내보내기';

  @override
  String get backupSavedTitle => '백업 저장됨';

  @override
  String backupSavedMessage(Object path) {
    return '$path에 저장했습니다';
  }

  @override
  String get backupFailedMessage => '백업을 기록할 수 없습니다. 다시 시도하세요.';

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
  String get allArchivedTitle => '모든 항목이 보관되었습니다';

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
  String get onboardingTitle1 => 'Pandoo에 오신 것을 환영합니다';

  @override
  String get onboardingBody1 => '무료이고 개인적인 할 일 목록 앱. 계정도 클라우드도 없습니다.';

  @override
  String get onboardingTitle2 => '목록은 이 기기에 저장됩니다';

  @override
  String get onboardingBody2 => '모든 것이 기기에 저장됩니다. 원할 때 언제든 백업을 내보내세요.';

  @override
  String get onboardingTitle3 => '빠르게 찾아보세요';

  @override
  String get onboardingBody3 => '목록과 태그로 정리하세요. 목록을 고정하면 맨 위에 유지됩니다.';

  @override
  String get onboardingNext => '다음';

  @override
  String get onboardingStart => '시작하기';

  @override
  String get onboardingSample => '샘플 목록으로 시작';

  @override
  String get onboardingSkip => '건너뛰기';

  @override
  String get onboardingSwipeHint => '더 보려면 밀어 넘기세요';

  @override
  String get sampleListName => '식료품';

  @override
  String get sampleItemMilk => '우유';

  @override
  String get sampleItemEggs => '달걀';

  @override
  String get sampleItemBread => '빵';

  @override
  String get sampleListAdded => '샘플 목록이 추가되었습니다';

  @override
  String get emptyHomeTitle => '아직 목록이 없습니다';

  @override
  String get emptyHomeBody => '목록을 만들어 시작하세요.';

  @override
  String get emptyHomeCta => '목록 만들기';

  @override
  String get emptyListTitle => '아직 아무것도 없습니다';

  @override
  String get emptyListCta => '항목 추가';

  @override
  String get noResultsTitle => '결과 없음';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\"와 일치하는 항목이 없습니다';
  }

  @override
  String get clearSearch => '검색 지우기';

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
  String get widgetSectionTitle => '홈 화면 위젯';

  @override
  String get widgetSourceLabel => '위젯 표시';

  @override
  String get widgetSourceHint => '위젯은 Pandoo를 열거나 목록이 변경될 때 업데이트됩니다.';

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

  @override
  String get whatsNew => '새로운 기능';

  @override
  String get copyLink => '링크 복사';

  @override
  String get linkCopied => '링크가 복사됨';

  @override
  String get linkCopyFailed => '링크를 복사할 수 없음';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
