// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Palitan ang Pangalan ng Listahan';

  @override
  String get listName => 'Pangalan ng Listahan';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get rename => 'Palitan ang Pangalan';

  @override
  String get delete => 'Burahin';

  @override
  String get deleteList => 'Burahin ang Listahan';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Sigurado ka bang gusto mong burahin ang \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Linisin ang mga Nakumpletong Item';

  @override
  String get cleanConfirmation =>
      'Alisin lahat ng nakumpletong item mula sa listahang ito?';

  @override
  String get clean => 'Linisin';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '1 item',
      zero: 'Walang item',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Mga Setting';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Ilipat ang tema';

  @override
  String get system => 'System';

  @override
  String get light => 'Maliwanag';

  @override
  String get dark => 'Madilim';

  @override
  String get close => 'Isara';

  @override
  String get listExists => 'Mayroon ng Listahan';

  @override
  String listExistsMessage(Object name) {
    return 'Mayroon na ng \'$name\'';
  }

  @override
  String get addNewList => 'Magdagdag ng bagong listahan...';

  @override
  String get addNewItem => 'Magdagdag ng bagong item...';

  @override
  String get language => 'Wika';

  @override
  String get nameCannotBeEmpty =>
      'Hindi maaaring maging walang laman ang pangalan';

  @override
  String get pin => 'I-pin';

  @override
  String get unpin => 'I-unpin';

  @override
  String get animateAddButton => 'Animasyon';

  @override
  String get hapticFeedback => 'Haptic na feedback';

  @override
  String get searchItems => 'Maghanap ng mga item...';

  @override
  String completedItemLabel(Object title) {
    return 'Nakumpleto: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Hindi nakumpleto: $title';
  }

  @override
  String get reorderList => 'Muling ayusin ang listahan';

  @override
  String get pinnedList => 'Naka-pin na listahan';

  @override
  String get moreOptions => 'Higit pang opsyon';

  @override
  String get pinnedBoundaryMessage =>
      'Nananatili sa itaas ang mga naka-pin na listahan. Gamitin ang menu para i-pin o i-unpin.';

  @override
  String get about => 'Tungkol';

  @override
  String versionLabel(Object version) {
    return 'Bersyon $version';
  }

  @override
  String get builtBy => 'Ginawa ng Team Super Panda';

  @override
  String get privacy => 'Privacy';

  @override
  String get privacyStatement =>
      'Iniimbak ng Pandoo ang lahat sa iyong device. Walang account, walang kahilingan sa network at walang telemetry. Hindi kailanman lumalabas ang iyong data sa device.';

  @override
  String get thirdPartyLicenses => 'Mga lisensya ng third party';

  @override
  String get sourceCode => 'Source code';

  @override
  String get license => 'Lisensya';

  @override
  String get mitLicense => 'Lisensyang MIT';

  @override
  String get settingsErrorTitle => 'Hindi na-save ang setting';

  @override
  String get settingsErrorMessage => 'Naibalik ang pagbabago. Subukan muli.';

  @override
  String get undo => 'I-undo';

  @override
  String get itemDeleted => 'Tinanggal ang item';

  @override
  String get completedItemsRemoved => 'Tinanggal ang mga nakumpletong item';

  @override
  String get listDeleted => 'Tinanggal ang listahan';

  @override
  String get storageErrorTitle => 'Hindi na-save';

  @override
  String get storageErrorMessage =>
      'Hindi na-save ang pagbabago. Subukan ulit.';

  @override
  String get startupErrorTitle => 'Hindi mabuksan ang local storage';

  @override
  String get startupErrorMessage =>
      'Nasa device pa rin ang iyong data. Subukan munang muli. Kung paulit-ulit na nabibigo, kopyahin ang diagnostics o i-reset ang local data bilang huling paraan.';

  @override
  String get retry => 'Subukan muli';

  @override
  String get copyDiagnostics => 'Kopyahin ang diagnostics';

  @override
  String get diagnosticsCopied => 'Nakopya ang diagnostics';

  @override
  String get resetLocalData => 'I-reset ang local data';

  @override
  String get resetConfirmTitle => 'I-reset ang local data?';

  @override
  String get resetConfirmMessage =>
      'Tatanggalin nito ang lahat ng listahan at setting sa device na ito at hindi na maibabalik. Kopyahin muna ang diagnostics kung nais mo ng tulong sa pag-recover ng data.';

  @override
  String get nameTooLong => 'Dapat 80 character o mas kaunti ang pangalan';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hindi mabasa ang $count item',
      one: 'Hindi mabasa ang 1 item',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Hindi mabasa ang buong data file';

  @override
  String get exportRawData => 'I-export ang raw data';

  @override
  String rawDataSaved(String path) {
    return 'Na-save ang raw data sa $path';
  }

  @override
  String get rawDataExportFailed => 'Hindi ma-save ang raw data. Subukan ulit.';

  @override
  String get deepLinkNotFoundTitle => 'Hindi mabuksan ang link';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Walang listahang pinangalanang \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Wala na ang item na iyon sa \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Hindi iyon link ng Pandoo';

  @override
  String get backup => 'Kopya ng backup';

  @override
  String get storageUsed => 'Ginamit na storage';

  @override
  String get exportBackup => 'I-export ang backup';

  @override
  String get backupSavedTitle => 'Na-save ang backup';

  @override
  String backupSavedMessage(Object path) {
    return 'Na-save sa $path';
  }

  @override
  String get backupFailedMessage => 'Hindi maisulat ang backup. Subukan muli.';

  @override
  String get importBackup => 'Mag-import ng backup';

  @override
  String get importPreviewTitle => 'Mag-import ng backup';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'May $lists listahan at $items item ang backup na ito.\n$newLists listahan ang bago at $replacedLists ang mayroon na.\n$newItems item ang bago at $replacedItems ang mayroon na.';
  }

  @override
  String get importReplaceHint =>
      'Binubura ng palitan ang lahat ng kasalukuyang listahan. May sine-save na backup muna.';

  @override
  String get importMerge => 'Pagsamahin';

  @override
  String get importReplace => 'Palitan lahat';

  @override
  String get importCompleteTitle => 'Kumpleto ang pag-import';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Na-import ang $lists listahan at $items item.';
  }

  @override
  String get importFailedTitle => 'Nabigo ang pag-import';

  @override
  String get importFailedMessage =>
      'Hindi ma-import ang backup. Hindi nabago ang iyong mga listahan. Subukan muli.';

  @override
  String get importRestoreFailedMessage =>
      'Nabigo ang pag-import at hindi naibalik ang iyong dating mga listahan. I-import ang backup na iniligtas ng Pandoo bago ang pag-import na ito.';

  @override
  String get exportCalendar => 'I-export ang kalendaryo';

  @override
  String get exportCsv => 'I-export ang CSV';

  @override
  String get csvFailedMessage => 'Hindi maisulat ang file. Subukan ulit.';

  @override
  String get csvShareFailedMessage => 'Hindi maibahagi ang file. Subukan ulit.';

  @override
  String get encryptExport => 'I-encrypt ang backup';

  @override
  String get encryptExportWarning =>
      'Walang paraan upang mabawi ang nawalang passphrase. Kung makalimutan mo ito, hindi mabubuksan ang backup.';

  @override
  String get passphrase => 'Passphrase';

  @override
  String get confirmPassphrase => 'Kumpirmahin ang passphrase';

  @override
  String get passphraseMismatch => 'Hindi tugma ang mga passphrase.';

  @override
  String get archive => 'Archive';

  @override
  String get archiveEmpty => 'Walang naka-archive na item';

  @override
  String get allArchivedTitle => 'Naka-archive ang lahat ng item';

  @override
  String get restore => 'Ibalik';

  @override
  String get permanentDelete => 'Permanent na tanggalin';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Permanent na tanggalin ang \"$listTitle\"? Hindi na ito maibabalik.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed sa $total ang natapos';
  }

  @override
  String get onboardingTitle1 => 'Maligayang pagdating sa Pandoo';

  @override
  String get onboardingBody1 =>
      'Isang libre at pribadong app para sa mga listahan ng gawain. Walang account at walang cloud.';

  @override
  String get onboardingTitle2 =>
      'Nananatili sa device na ito ang iyong mga listahan';

  @override
  String get onboardingBody2 =>
      'Lahat ay nakaimbak nang lokal. Mag-export ng backup kahit kailan.';

  @override
  String get onboardingTitle3 => 'Hanapin ang mga bagay nang mabilis';

  @override
  String get onboardingBody3 =>
      'Ayusin gamit ang mga listahan at tag. I-pin ang isang listahan para manatili sa itaas.';

  @override
  String get onboardingNext => 'Susunod';

  @override
  String get onboardingStart => 'Magsimula';

  @override
  String get onboardingSample => 'Magsimula sa isang halimbawang listahan';

  @override
  String get onboardingSkip => 'Laktawan';

  @override
  String get onboardingSwipeHint => 'Mag-swipe upang makita ang iba pa';

  @override
  String get sampleListName => 'Groseri';

  @override
  String get sampleItemMilk => 'Gatas';

  @override
  String get sampleItemEggs => 'Itlog';

  @override
  String get sampleItemBread => 'Tinapay';

  @override
  String get sampleListAdded => 'Naidagdag ang halimbawang listahan';

  @override
  String get emptyHomeTitle => 'Wala pang listahan';

  @override
  String get emptyHomeBody => 'Gumawa ng listahan para makapagsimula.';

  @override
  String get emptyHomeCta => 'Gumawa ng listahan';

  @override
  String get emptyListTitle => 'Wala pa rito';

  @override
  String get emptyListCta => 'Magdagdag ng item';

  @override
  String get noResultsTitle => 'Walang resulta';

  @override
  String noResultsMessage(Object query) {
    return 'Walang item na tumugma sa \"$query\"';
  }

  @override
  String get clearSearch => 'Burahin ang paghahanap';

  @override
  String get dueDate => 'Petsa ng takdang araw';

  @override
  String get dueTime => 'Oras ng takdang araw';

  @override
  String get clearDueDate => 'Alisin ang takdang araw';

  @override
  String get sortByDueDate => 'Ayusin ayon sa takdang araw';

  @override
  String get showArchived => 'Ipakita ang naka-archive';

  @override
  String get accentGreen => 'Berde';

  @override
  String get accentBlue => 'Asul';

  @override
  String get accentPurple => 'Lila';

  @override
  String get accentOrange => 'Kahel';

  @override
  String get priority => 'Priyoridad';

  @override
  String get priorityNone => 'Wala';

  @override
  String get priorityLow => 'Mababa';

  @override
  String get priorityMedium => 'Katamtaman';

  @override
  String get priorityHigh => 'Mataas';

  @override
  String get sortByPriority => 'Pagbukud-bukurin ayon sa priyoridad';

  @override
  String get note => 'Tala';

  @override
  String get searchIncludeNotes => 'Maghanap sa mga tala';

  @override
  String get dragToReorder => 'I-drag upang muling ayusin';

  @override
  String get tags => 'Mga tag';

  @override
  String get addTagsHint => 'Magdagdag ng mga tag na pinaghihiwalay ng kuwit';

  @override
  String get noTagsYet => 'Wala pang mga tag';

  @override
  String get notificationPermissionTitle =>
      'I-on ang mga paalala sa takdang petsa';

  @override
  String get notificationPermissionMessage =>
      'Maaaring paalalahanan ka ng Pandoo kapag oras na ng isang item na may takdang oras. Nananatili sa device na ito ang mga paalala.';

  @override
  String get notificationPermissionAction => 'I-on ang mga notification';

  @override
  String get agendaTitle => 'Ngayon at paparating';

  @override
  String get todayTab => 'Ngayon';

  @override
  String get upcomingTab => 'Paparating';

  @override
  String get nothingDueToday => 'Walang nakatakda ngayon';

  @override
  String get noUpcomingItems => 'Walang paparating na item';

  @override
  String get quickAddTitle => 'Mabilis na pagdaragdag';

  @override
  String get quickAddHint => 'Gawain, hal. bukas 17:00';

  @override
  String get quickAddList => 'Listahan';

  @override
  String get quickAddNoDate => 'Walang petsa';

  @override
  String get quickAddSave => 'Idagdag';

  @override
  String get customizeList => 'I-customize ang listahan';

  @override
  String get listIcon => 'Icon';

  @override
  String get listColor => 'Kulay';

  @override
  String get listDefault => 'Default';

  @override
  String get save => 'I-save';

  @override
  String get addSubtask => 'Magdagdag ng subtask';

  @override
  String get completeSubtasksTitle => 'Kumpletuhin ang mga subtask?';

  @override
  String get completeSubtasksAll => 'Kumpletuhin ang mga subtask';

  @override
  String get completeOnlyItem => 'Item na ito lang';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Buburahin din ang $count subtask.',
      one: 'Buburahin din ang 1 subtask.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Widget sa home screen';

  @override
  String get widgetSourceLabel => 'Ipinapakita ng widget';

  @override
  String get widgetSourceHint =>
      'Nag-a-update ang widget kapag binuksan ang Pandoo o nagbago ang iyong mga listahan.';

  @override
  String get repeat => 'Ulitin';

  @override
  String get repeatEvery => 'Bawat';

  @override
  String get repeatDaily => 'Araw-araw';

  @override
  String get repeatWeekly => 'Linggo-linggo';

  @override
  String get repeatMonthly => 'Buwan-buwan';

  @override
  String get repeatYearly => 'Taun-taon';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bawat $count araw',
      one: 'Bawat araw',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bawat $count linggo',
      one: 'Bawat linggo',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bawat $count buwan',
      one: 'Bawat buwan',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bawat $count taon',
      one: 'Bawat taon',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Ano ang bago';

  @override
  String get copyLink => 'Kopyahin ang link';

  @override
  String get linkCopied => 'Nakopya ang link';

  @override
  String get linkCopyFailed => 'Hindi makopya ang link';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
