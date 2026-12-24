// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get appTitle => 'પાંડૂ';

  @override
  String get renameList => 'યાદી નું નામ બદલો';

  @override
  String get listName => 'યાદી નું નામ';

  @override
  String get cancel => 'રદ કરો';

  @override
  String get rename => 'નામ બદલો';

  @override
  String get delete => 'કાઢી નાખો';

  @override
  String get deleteList => 'યાદી કાઢી નાખો';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'શું તમે ખરેખર \"$listTitle\" ને કાઢી નાખવા માંગો છો?';
  }

  @override
  String get cleanCompleted => 'પૂર્ણ થયેલી વસ્તુઓ સાફ કરો';

  @override
  String get cleanConfirmation =>
      'આ યાદીમાંથી બધી પૂર્ણ થયેલી વસ્તુઓ દૂર કરવી છે?';

  @override
  String get clean => 'સાફ કરો';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count આઇટમ્સ',
      one: '1 આઇટમ',
      zero: 'કોઈ આઇટમ નથી',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'સેટિંગ્સ';

  @override
  String get theme => 'થીમ';

  @override
  String get toggleTheme => 'થીમ બદલો';

  @override
  String get system => 'સિસ્ટમ';

  @override
  String get light => 'પ્રકાશિત';

  @override
  String get dark => 'ઘેરું';

  @override
  String get close => 'બંધ કરો';

  @override
  String get listExists => 'યાદી પહેલેથી અસ્તિત્વમાં છે';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' પહેલેથી અસ્તિત્વમાં છે';
  }

  @override
  String get addNewList => 'નવી યાદી ઉમેરો...';

  @override
  String get addNewItem => 'નવી વસ્તુ ઉમેરો...';

  @override
  String get language => 'ભાષા';

  @override
  String get nameCannotBeEmpty => 'નામ ખાલી ન હોઈ શકે';

  @override
  String get pin => 'પિન કરો';

  @override
  String get unpin => 'પિન હટાવો';

  @override
  String get animateAddButton => 'એનિમેશન';

  @override
  String get hapticFeedback => 'હેપ્ટિક પ્રતિસાદ';

  @override
  String get searchItems => 'આઇટમ્સ શોધો...';

  @override
  String completedItemLabel(Object title) {
    return 'પૂર્ણ: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'અપૂર્ણ: $title';
  }

  @override
  String get reorderList => 'યાદીનો ક્રમ બદલો';

  @override
  String get pinnedList => 'પિન કરેલી યાદી';

  @override
  String get moreOptions => 'વધુ વિકલ્પો';

  @override
  String get pinnedBoundaryMessage =>
      'પિન કરેલી યાદીઓ સૌથી ઉપર રહે છે. પિન કરવા કે હટાવવા માટે મેનુનો ઉપયોગ કરો.';

  @override
  String get about => 'વિશે';

  @override
  String versionLabel(Object version) {
    return 'સંસ્કરણ $version';
  }

  @override
  String get builtBy => 'Team Super Panda દ્વારા બનાવેલ';

  @override
  String get privacy => 'ગોપનીયતા';

  @override
  String get privacyStatement =>
      'Pandoo બધું તમારા ઉપકરણ પર જ સાચવે છે. કોઈ ખાતાં નથી, કોઈ નેટવર્ક વિનંતીઓ નથી અને કોઈ ટેલિમેટ્રી નથી. તમારો ડેટા ક્યારેય ઉપકરણ છોડતો નથી.';

  @override
  String get thirdPartyLicenses => 'તૃતીય-પક્ષ લાઇસન્સ';

  @override
  String get sourceCode => 'સ્રોત કોડ';

  @override
  String get license => 'લાઇસન્સ';

  @override
  String get mitLicense => 'MIT લાઇસન્સ';

  @override
  String get settingsErrorTitle => 'સેટિંગ સાચવી શકાઈ નહીં';

  @override
  String get settingsErrorMessage => 'બદલાવ પાછો ખેંચાયો. ફરી પ્રયાસ કરો.';

  @override
  String get undo => 'પૂર્વવત્ કરો';

  @override
  String get itemDeleted => 'આઇટમ કાઢી નાખી';

  @override
  String get completedItemsRemoved => 'પૂર્ણ થયેલી આઇટમ્સ દૂર કરી';

  @override
  String get listDeleted => 'યાદી કાઢી નાખી';

  @override
  String get storageErrorTitle => 'સાચવી શકાયું નહીં';

  @override
  String get storageErrorMessage => 'બદલાવ સાચવી શકાયો નહીં. ફરી પ્રયાસ કરો.';

  @override
  String get startupErrorTitle => 'સ્થાનિક સ્ટોરેજ ખોલી શકાયું નહીં';

  @override
  String get startupErrorMessage =>
      'તમારો ડેટા હજી આ ઉપકરણ પર જ છે. પહેલાં ફરી પ્રયાસ કરો. જો પ્રયાસ વારંવાર નિષ્ફળ જાય, તો છેલ્લા ઉપાય તરીકે ડાયગ્નોસ્ટિક્સ કૉપી કરો અથવા સ્થાનિક ડેટા રીસેટ કરો.';

  @override
  String get retry => 'ફરી પ્રયાસ કરો';

  @override
  String get copyDiagnostics => 'ડાયગ્નોસ્ટિક્સ કૉપી કરો';

  @override
  String get diagnosticsCopied => 'ડાયગ્નોસ્ટિક્સ કૉપી થયું';

  @override
  String get resetLocalData => 'સ્થાનિક ડેટા રીસેટ કરો';

  @override
  String get resetConfirmTitle => 'સ્થાનિક ડેટા રીસેટ કરવો?';

  @override
  String get resetConfirmMessage =>
      'આ આ ઉપકરણ પરની દરેક યાદી અને સેટિંગ કાઢી નાખશે અને પૂર્વવત્ કરી શકાશે નહીં. જો ડેટા પાછો મેળવવામાં મદદ જોઈએ, તો પહેલાં ડાયગ્નોસ્ટિક્સ કૉપી કરો.';

  @override
  String get nameTooLong => 'નામ 80 અક્ષરો કે તેથી ઓછું હોવું જોઈએ';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count આઇટમ્સ વાંચી શકાઈ નહીં',
      one: '1 આઇટમ વાંચી શકાઈ નહીં',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'આખી ડેટા ફાઇલ વાંચી શકાઈ નહીં';

  @override
  String get exportRawData => 'કાચો ડેટા નિકાસ કરો';

  @override
  String rawDataSaved(String path) {
    return 'કાચો ડેટા $path માં સાચવ્યો';
  }

  @override
  String get rawDataExportFailed =>
      'કાચો ડેટા સાચવી શકાયો નહીં. ફરી પ્રયાસ કરો.';

  @override
  String get deepLinkNotFoundTitle => 'લિંક ખોલી શકાઈ નહીં';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\" નામની કોઈ યાદી નથી';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'તે આઇટમ હવે \"$name\" માં નથી';
  }

  @override
  String get deepLinkInvalid => 'આ Pandoo લિંક નથી';

  @override
  String get backup => 'બેકઅપ';

  @override
  String get storageUsed => 'વપરાયેલ સંગ્રહ';

  @override
  String get exportBackup => 'બેકઅપ નિકાસ કરો';

  @override
  String get backupSavedTitle => 'બેકઅપ સાચવ્યો';

  @override
  String backupSavedMessage(Object path) {
    return '$path માં સાચવ્યું';
  }

  @override
  String get backupFailedMessage => 'બેકઅપ લખી શકાયો નહીં. ફરી પ્રયાસ કરો.';

  @override
  String get importBackup => 'બેકઅપ આયાત કરો';

  @override
  String get importPreviewTitle => 'બેકઅપ આયાત કરો';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'આ બેકઅપમાં $lists યાદીઓ અને $items આઇટમ્સ છે.\n$newLists યાદીઓ નવી છે અને $replacedLists પહેલેથી અસ્તિત્વમાં છે.\n$newItems આઇટમ્સ નવી છે અને $replacedItems પહેલેથી અસ્તિત્વમાં છે.';
  }

  @override
  String get importReplaceHint =>
      'બદલવું બધી વર્તમાન યાદીઓને કાઢી નાખે છે. પહેલા બેકઅપ સાચવવામાં આવે છે.';

  @override
  String get importMerge => 'મર્જ કરો';

  @override
  String get importReplace => 'બધું બદલો';

  @override
  String get importCompleteTitle => 'આયાત પૂર્ણ થઈ';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists યાદીઓ અને $items આઇટમ્સ આયાત કરવામાં આવી.';
  }

  @override
  String get importFailedTitle => 'આયાત નિષ્ફળ થઈ';

  @override
  String get importFailedMessage =>
      'બેકઅપ આયાત કરી શકાયો નહીં. તમારી સૂચિઓ બદલાઈ નથી. ફરી પ્રયાસ કરો.';

  @override
  String get importRestoreFailedMessage =>
      'આયાત નિષ્ફળ ગઈ અને તમારી અગાઉની સૂચિઓ પુનઃસ્થાપિત કરી શકાઈ નહીં. આ આયાત પહેલાં Pandoo એ સાચવેલો બેકઅપ આયાત કરો.';

  @override
  String get exportCalendar => 'કેલેન્ડર નિકાસ કરો';

  @override
  String get exportCsv => 'CSV નિકાસ કરો';

  @override
  String get csvFailedMessage => 'ફાઇલ લખી શકાઈ નહીં. ફરી પ્રયાસ કરો.';

  @override
  String get csvShareFailedMessage => 'ફાઇલ શેર કરી શકાઈ નહીં. ફરી પ્રયાસ કરો.';

  @override
  String get encryptExport => 'બેકઅપ એન્ક્રિપ્ટ કરો';

  @override
  String get encryptExportWarning =>
      'ખોવાયેલ પાસફ્રેઝ પુનઃપ્રાપ્ત કરવાનો કોઈ રસ્તો નથી. જો તમે તે ભૂલી જાઓ, તો બેકઅપ ખૂલી શકશે નહીં.';

  @override
  String get passphrase => 'પાસફ્રેઝ';

  @override
  String get confirmPassphrase => 'પાસફ્રેઝની પુષ્ટિ કરો';

  @override
  String get passphraseMismatch => 'પાસફ્રેઝ મેળ ખાતા નથી.';

  @override
  String get archive => 'આર્કાઇવ';

  @override
  String get archiveEmpty => 'કોઈ આર્કાઇવ કરેલ આઇટમ નથી';

  @override
  String get allArchivedTitle => 'બધી આઇટમ્સ આર્કાઇવ કરેલી છે';

  @override
  String get restore => 'પુનઃસ્થાપિત કરો';

  @override
  String get permanentDelete => 'કાયમી રીતે કાઢી નાખો';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" કાયમી રીતે કાઢી નાખવું છે? આ પૂર્વવત્ કરી શકાતું નથી.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$totalમાંથી $completed પૂર્ણ';
  }

  @override
  String get onboardingTitle1 => 'Pandoo માં આપનું સ્વાગત છે';

  @override
  String get onboardingBody1 =>
      'કામની યાદીઓ માટે મફત અને ખાનગી એપ. કોઈ ખાતું નહીં અને કોઈ ક્લાઉડ નહીં.';

  @override
  String get onboardingTitle2 => 'તમારી યાદીઓ આ ઉપકરણ પર જ રહે છે';

  @override
  String get onboardingBody2 =>
      'બધું સ્થાનિક રીતે સંગ્રહિત થાય છે. જ્યારે જોઈએ ત્યારે બેકઅપ નિકાસ કરો.';

  @override
  String get onboardingTitle3 => 'વસ્તુઓ ઝડપથી શોધો';

  @override
  String get onboardingBody3 =>
      'યાદીઓ અને ટૅગ્સથી ગોઠવો. યાદી ઉપર રાખવા માટે પિન કરો.';

  @override
  String get onboardingNext => 'આગળ';

  @override
  String get onboardingStart => 'શરૂ કરો';

  @override
  String get onboardingSample => 'નમૂનાની યાદી સાથે પ્રારંભ કરો';

  @override
  String get onboardingSkip => 'છોડી દો';

  @override
  String get onboardingSwipeHint => 'વધુ જોવા માટે સ્વાઇપ કરો';

  @override
  String get sampleListName => 'કરિયાણું';

  @override
  String get sampleItemMilk => 'દૂધ';

  @override
  String get sampleItemEggs => 'ઇંડા';

  @override
  String get sampleItemBread => 'બ્રેડ';

  @override
  String get sampleListAdded => 'નમૂનાની યાદી ઉમેરાઈ';

  @override
  String get emptyHomeTitle => 'હજી કોઈ યાદી નથી';

  @override
  String get emptyHomeBody => 'શરૂ કરવા માટે એક યાદી બનાવો.';

  @override
  String get emptyHomeCta => 'યાદી બનાવો';

  @override
  String get emptyListTitle => 'અહીં હજી કંઈ નથી';

  @override
  String get emptyListCta => 'આઇટમ ઉમેરો';

  @override
  String get noResultsTitle => 'કોઈ પરિણામ નથી';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\" સાથે મેળ ખાતી કોઈ આઇટમ નથી';
  }

  @override
  String get clearSearch => 'શોધ સાફ કરો';

  @override
  String get dueDate => 'સમયમર્યાદા';

  @override
  String get dueTime => 'સમયમર્યાદાનો સમય';

  @override
  String get clearDueDate => 'સમયમર્યાદા સાફ કરો';

  @override
  String get sortByDueDate => 'સમયમર્યાદા પ્રમાણે ગોઠવો';

  @override
  String get showArchived => 'આર્કાઇવ કરેલા બતાવો';

  @override
  String get accentGreen => 'લીલો';

  @override
  String get accentBlue => 'વાદળી';

  @override
  String get accentPurple => 'જાંબલી';

  @override
  String get accentOrange => 'નારંગી';

  @override
  String get priority => 'પ્રાથમિકતા';

  @override
  String get priorityNone => 'કોઈ નહીં';

  @override
  String get priorityLow => 'નીચી';

  @override
  String get priorityMedium => 'મધ્યમ';

  @override
  String get priorityHigh => 'ઊંચી';

  @override
  String get sortByPriority => 'પ્રાથમિકતા અનુસાર ગોઠવો';

  @override
  String get note => 'નોંધ';

  @override
  String get searchIncludeNotes => 'નોંધમાં શોધો';

  @override
  String get dragToReorder => 'ફરીથી ગોઠવવા માટે ખેંચો';

  @override
  String get tags => 'ટૅગ્સ';

  @override
  String get addTagsHint => 'અલ્પવિરામથી અલગ કરીને ટૅગ્સ ઉમેરો';

  @override
  String get noTagsYet => 'હજી કોઈ ટૅગ નથી';

  @override
  String get notificationPermissionTitle => 'ડ્યુ તારીખની યાદો ચાલુ કરો';

  @override
  String get notificationPermissionMessage =>
      'સમય સાથેની કોઈ આઇટમનો સમય આવે ત્યારે Pandoo તમને યાદ કરાવી શકે છે. યાદો આ ઉપકરણ પર જ રહે છે.';

  @override
  String get notificationPermissionAction => 'સૂચનાઓ ચાલુ કરો';

  @override
  String get agendaTitle => 'આજે અને આગામી';

  @override
  String get todayTab => 'આજે';

  @override
  String get upcomingTab => 'આગામી';

  @override
  String get nothingDueToday => 'આજે કંઈ બાકી નથી';

  @override
  String get noUpcomingItems => 'કોઈ આગામી આઇટમ નથી';

  @override
  String get quickAddTitle => 'ઝડપી ઉમેરો';

  @override
  String get quickAddHint => 'કાર્ય, દા.ત. આવતીકાલે 17:00';

  @override
  String get quickAddList => 'યાદી';

  @override
  String get quickAddNoDate => 'તારીખ નથી';

  @override
  String get quickAddSave => 'ઉમેરો';

  @override
  String get customizeList => 'સૂચિ કસ્ટમાઇઝ કરો';

  @override
  String get listIcon => 'આઇકન';

  @override
  String get listColor => 'રંગ';

  @override
  String get listDefault => 'ડિફોલ્ટ';

  @override
  String get save => 'સાચવો';

  @override
  String get addSubtask => 'પેટા કાર્ય ઉમેરો';

  @override
  String get completeSubtasksTitle => 'પેટા કાર્યો પૂર્ણ કરવા?';

  @override
  String get completeSubtasksAll => 'પેટા કાર્યો પૂર્ણ કરો';

  @override
  String get completeOnlyItem => 'ફક્ત આ આઇટમ';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count પેટા કાર્યો પણ ડિલીટ થશે.',
      one: '1 પેટા કાર્ય પણ ડિલીટ થશે.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'હોમ-સ્ક્રીન વિજેટ';

  @override
  String get widgetSourceLabel => 'વિજેટ બતાવે છે';

  @override
  String get widgetSourceHint =>
      'Pandoo ખૂલે ત્યારે અથવા તમારી યાદીઓ બદલાય ત્યારે વિજેટ અપડેટ થાય છે.';

  @override
  String get repeat => 'પુનરાવર્તન';

  @override
  String get repeatEvery => 'દર';

  @override
  String get repeatDaily => 'દૈનિક';

  @override
  String get repeatWeekly => 'સાપ્તાહિક';

  @override
  String get repeatMonthly => 'માસિક';

  @override
  String get repeatYearly => 'વાર્ષિક';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'દર $count દિવસે',
      one: 'દરરોજ',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'દર $count અઠવાડિયે',
      one: 'દર અઠવાડિયે',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'દર $count મહિને',
      one: 'દર મહિને',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'દર $count વર્ષે',
      one: 'દર વર્ષે',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'શું નવું છે';

  @override
  String get copyLink => 'લિંક કૉપી કરો';

  @override
  String get linkCopied => 'લિંક કૉપી થયું';

  @override
  String get linkCopyFailed => 'લિંક કૉપી કરી શકાઈ નહીં';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
