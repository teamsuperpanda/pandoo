// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Armenian (`hy`).
class AppLocalizationsHy extends AppLocalizations {
  AppLocalizationsHy([String locale = 'hy']) : super(locale);

  @override
  String get appTitle => 'Պանդու';

  @override
  String get renameList => 'Վերանվանել Ցուցակը';

  @override
  String get listName => 'Ցուցակի Անունը';

  @override
  String get cancel => 'Չեղարկել';

  @override
  String get rename => 'Վերանվանել';

  @override
  String get delete => 'Ջնջել';

  @override
  String get deleteList => 'Ջնջել Ցուցակը';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Վստա՞հ եք, որ ցանկանում եք ջնջել \"$listTitle\"-ը:';
  }

  @override
  String get cleanCompleted => 'Մաքրել Ավարտված Տարրերը';

  @override
  String get cleanConfirmation =>
      'Հեռացնե՞լ բոլոր ավարտված տարրերը այս ցուցակից:';

  @override
  String get clean => 'Մաքրել';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count տարր',
      one: '1 տարր',
      zero: 'Տարրեր չկան',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Կարգավորումներ';

  @override
  String get theme => 'Թեմա';

  @override
  String get toggleTheme => 'Փոխել թեման';

  @override
  String get system => 'Համակարգ';

  @override
  String get light => 'Լուսավոր';

  @override
  String get dark => 'Մուգ';

  @override
  String get close => 'Փակել';

  @override
  String get listExists => 'Ցուցակն Արդեն Գոյություն Ունի';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\'-ն արդեն գոյություն ունի';
  }

  @override
  String get addNewList => 'Ավելացնել նոր ցուցակ...';

  @override
  String get addNewItem => 'Ավելացնել նոր տարր...';

  @override
  String get language => 'Լեզու';

  @override
  String get nameCannotBeEmpty => 'Անունը չի կարող դատարկ լինել';

  @override
  String get pin => 'Ամրացնել';

  @override
  String get unpin => 'Ամրացումը հանել';

  @override
  String get animateAddButton => 'Անիմացիա';

  @override
  String get hapticFeedback => 'Հապտիկ հետադարձ կապ';

  @override
  String get searchItems => 'Որոնել տարրեր...';

  @override
  String completedItemLabel(Object title) {
    return 'Ավարտված է՝ $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Ավարտված չէ՝ $title';
  }

  @override
  String get reorderList => 'Վերադասավորել ցուցակը';

  @override
  String get pinnedList => 'Ամրացված ցուցակ';

  @override
  String get moreOptions => 'Ավելի շատ ընտրանքներ';

  @override
  String get pinnedBoundaryMessage =>
      'Ամրացված ցուցակները մնում են վերևում։ Ամրացնելու կամ ամրացումը հանելու համար օգտագործեք ընտրացանկը։';

  @override
  String get about => 'Ծրագրի մասին';

  @override
  String versionLabel(Object version) {
    return 'Տարբերակ $version';
  }

  @override
  String get builtBy => 'Ստեղծվել է Team Super Panda-ի կողմից';

  @override
  String get privacy => 'Գաղտնիություն';

  @override
  String get privacyStatement =>
      'Pandoo-ն ամեն ինչ պահում է ձեր սարքում։ Հաշիվներ, ցանցային հարցումներ և հեռաչափություն չկան։ Ձեր տվյալները երբեք չեն հեռանում սարքից։';

  @override
  String get thirdPartyLicenses => 'Երրորդ կողմերի լիցենզիաներ';

  @override
  String get sourceCode => 'Ելակոդ';

  @override
  String get license => 'Լիցենզիա';

  @override
  String get mitLicense => 'MIT լիցենզիա';

  @override
  String get settingsErrorTitle => 'Չհաջողվեց պահել կարգավորումը';

  @override
  String get settingsErrorMessage =>
      'Փոփոխությունը հետ է շրջվել։ Փորձեք կրկին։';

  @override
  String get undo => 'Հետարկել';

  @override
  String get itemDeleted => 'Տարրը ջնջվեց';

  @override
  String get completedItemsRemoved => 'Ավարտված տարրերը հեռացվեցին';

  @override
  String get listDeleted => 'Ցուցակը ջնջվեց';

  @override
  String get storageErrorTitle => 'Չհաջողվեց պահել';

  @override
  String get storageErrorMessage =>
      'Չհաջողվեց պահել փոփոխությունը։ Փորձեք կրկին։';

  @override
  String get startupErrorTitle => 'Չհաջողվեց բացել տեղական պահոցը';

  @override
  String get startupErrorMessage =>
      'Ձեր տվյալները դեռ այս սարքում են։ Նախ փորձեք կրկին։ Եթե կրկնվող փորձերը շարունակ ձախողվում են, պատճենեք ախտորոշումը կամ, որպես վերջին միջոց, վերականգնեք տեղական տվյալները։';

  @override
  String get retry => 'Կրկին փորձել';

  @override
  String get copyDiagnostics => 'Պատճենել ախտորոշումը';

  @override
  String get diagnosticsCopied => 'Ախտորոշումը պատճենվեց';

  @override
  String get resetLocalData => 'Վերականգնել տեղական տվյալները';

  @override
  String get resetConfirmTitle => 'Վերականգնե՞լ տեղական տվյալները';

  @override
  String get resetConfirmMessage =>
      'Սա ջնջում է յուրաքանչյուր ցուցակ և կարգավորում այս սարքում և հնարավոր չէ հետ շրջել։ Եթե ցանկանում եք օգնություն տվյալների վերականգնման համար, նախ պատճենեք ախտորոշումը։';

  @override
  String get nameTooLong => 'Անունը պետք է ունենա 80 նիշ կամ ավելի քիչ';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count տարր չհաջողվեց կարդալ',
      one: '1 տարր չհաջողվեց կարդալ',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Ամբողջ տվյալների ֆայլը չհաջողվեց կարդալ';

  @override
  String get exportRawData => 'Արտահանել չմշակված տվյալները';

  @override
  String rawDataSaved(String path) {
    return 'Չմշակված տվյալները պահվեցին $path-ում';
  }

  @override
  String get rawDataExportFailed =>
      'Չհաջողվեց պահել չմշակված տվյալները։ Փորձեք կրկին։';

  @override
  String get deepLinkNotFoundTitle => 'Չհաջողվեց բացել հղումը';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\" անունով ցուցակ չկա';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Այդ տարրն այլևս չկա \"$name\"-ում';
  }

  @override
  String get deepLinkInvalid => 'Սա Pandoo-ի հղում չէ';

  @override
  String get backup => 'Պահուստային պատճեն';

  @override
  String get storageUsed => 'Օգտագործված պահոց';

  @override
  String get exportBackup => 'Արտահանել պահուստային պատճենը';

  @override
  String get backupSavedTitle => 'Պահուստային պատճենը պահվեց';

  @override
  String backupSavedMessage(Object path) {
    return 'Պահվեց $path-ում';
  }

  @override
  String get backupFailedMessage =>
      'Չհաջողվեց գրել պահուստային պատճենը։ Փորձեք կրկին։';

  @override
  String get importBackup => 'Ներմուծել պահուստային պատճեն';

  @override
  String get importPreviewTitle => 'Ներմուծել պահուստային պատճեն';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Այս պահուստային պատճենն ունի $lists ցանկ և $items տարր։\n$newLists ցանկ նոր է, իսկ $replacedLists արդեն գոյություն ունի։\n$newItems տարր նոր է, իսկ $replacedItems արդեն գոյություն ունի։';
  }

  @override
  String get importReplaceHint =>
      'Փոխարինելը ջնջում է բոլոր ընթացիկ ցանկերը։ Նախ պահվում է պահուստային պատճեն։';

  @override
  String get importMerge => 'Միավորել';

  @override
  String get importReplace => 'Փոխարինել բոլորը';

  @override
  String get importCompleteTitle => 'Ներմուծումն ավարտված է';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Ներմուծվեց $lists ցանկ և $items տարր։';
  }

  @override
  String get importFailedTitle => 'Ներմուծումը ձախողվեց';

  @override
  String get importFailedMessage =>
      'Պահուստային պատճենը չհաջողվեց ներմուծել։ Ձեր ցանկերը չեն փոխվել։ Կրկին փորձեք։';

  @override
  String get importRestoreFailedMessage =>
      'Ներմուծումը ձախողվեց, և նախորդ ցանկերը չհաջողվեց վերականգնել։ Ներմուծեք Pandoo-ի կողմից այս ներմուծումից առաջ պահված պահուստային պատճենը։';

  @override
  String get exportCalendar => 'Արտահանել օրացույցը';

  @override
  String get exportCsv => 'Արտահանել CSV';

  @override
  String get csvFailedMessage => 'Չհաջողվեց գրել ֆայլը։ Փորձեք կրկին։';

  @override
  String get csvShareFailedMessage => 'Չհաջողվեց կիսվել ֆայլով։ Փորձեք կրկին։';

  @override
  String get encryptExport => 'Գաղտնագրել պահուստը';

  @override
  String get encryptExportWarning =>
      'Կորսված գաղտնաբառը վերականգնելու հնարավորություն չկա։ Եթե մոռանաք այն, պահուստը հնարավոր չի լինի բացել։';

  @override
  String get passphrase => 'Գաղտնաբառ';

  @override
  String get confirmPassphrase => 'Հաստատեք գաղտնաբառը';

  @override
  String get passphraseMismatch => 'Գաղտնաբառերը չեն համընկնում։';

  @override
  String get archive => 'Արխիվ';

  @override
  String get archiveEmpty => 'Արխիվացված տարրեր չկան';

  @override
  String get allArchivedTitle => 'Բոլոր տարրերը արխիվացված են';

  @override
  String get restore => 'Վերականգնել';

  @override
  String get permanentDelete => 'Ընդմիշտ ջնջել';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Ջնջե՞լ \"$listTitle\" ընդմիշտ։ Սա հնարավոր չէ վերականգնել։';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed-ը $total-ից ավարտված';
  }

  @override
  String get onboardingTitle1 => 'Բարի գալուստ Pandoo';

  @override
  String get onboardingBody1 =>
      'Անվճար և գաղտնի առաջադրանքների ցուցակների հավելված։ Առանց հաշիվ և առանց ամպի։';

  @override
  String get onboardingTitle2 => 'Ձեր ցանկերը մնում են այս սարքում';

  @override
  String get onboardingBody2 =>
      'Ամեն ինչ պահվում է տեղում։ Արտահանեք պահուստային պատճենը, երբ ցանկանաք։';

  @override
  String get onboardingTitle3 => 'Արագ գտեք իրերը';

  @override
  String get onboardingBody3 =>
      'Կազմակերպեք ցուցակներով և պիտակներով։ Ամրացրեք ցուցակը, որպեսզի այն մնա վերևում։';

  @override
  String get onboardingNext => 'Հաջորդ';

  @override
  String get onboardingStart => 'Սկսել';

  @override
  String get onboardingSample => 'Սկսել նմուշային ցանկով';

  @override
  String get onboardingSkip => 'Բաց թողնել';

  @override
  String get onboardingSwipeHint => 'Սահեցրեք՝ ավելին տեսնելու համար';

  @override
  String get sampleListName => 'Մթերք';

  @override
  String get sampleItemMilk => 'Կաթ';

  @override
  String get sampleItemEggs => 'Ձու';

  @override
  String get sampleItemBread => 'Հաց';

  @override
  String get sampleListAdded => 'Ավելացվել է նմուշային ցուցակ';

  @override
  String get emptyHomeTitle => 'Դեռ ցուցակներ չկան';

  @override
  String get emptyHomeBody => 'Սկսելու համար ստեղծեք ցուցակ։';

  @override
  String get emptyHomeCta => 'Ստեղծել ցուցակ';

  @override
  String get emptyListTitle => 'Այստեղ դեռ ոչինչ չկա';

  @override
  String get emptyListCta => 'Ավելացնել տարր';

  @override
  String get noResultsTitle => 'Արդյունքներ չկան';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\"-ին համապատասխանող տարրեր չկան';
  }

  @override
  String get clearSearch => 'Մաքրել որոնումը';

  @override
  String get dueDate => 'Վերջնաժամկետ';

  @override
  String get dueTime => 'Վերջնաժամկետի ժամ';

  @override
  String get clearDueDate => 'Մաքրել վերջնաժամկետը';

  @override
  String get sortByDueDate => 'Դասավորել ըստ վերջնաժամկետի';

  @override
  String get showArchived => 'Ցուցադրել արխիվացվածները';

  @override
  String get accentGreen => 'Կանաչ';

  @override
  String get accentBlue => 'Կապույտ';

  @override
  String get accentPurple => 'Մանուշակագույն';

  @override
  String get accentOrange => 'Նարնջագույն';

  @override
  String get priority => 'Առաջնահերթություն';

  @override
  String get priorityNone => 'Ոչ մեկը';

  @override
  String get priorityLow => 'Ցածր';

  @override
  String get priorityMedium => 'Միջին';

  @override
  String get priorityHigh => 'Բարձր';

  @override
  String get sortByPriority => 'Դասավորել ըստ առաջնահերթության';

  @override
  String get note => 'Նշում';

  @override
  String get searchIncludeNotes => 'Փնտրել նշումներում';

  @override
  String get dragToReorder => 'Քաշեք՝ վերադասավորելու համար';

  @override
  String get tags => 'Պիտակներ';

  @override
  String get addTagsHint => 'Ավելացրեք պիտակներ՝ բաժանված ստորակետերով';

  @override
  String get noTagsYet => 'Դեռ պիտակներ չկան';

  @override
  String get notificationPermissionTitle =>
      'Միացնել վերջնաժամկետի հիշեցումները';

  @override
  String get notificationPermissionMessage =>
      'Pandoo-ն կարող է հիշեցնել, երբ ժամ ունեցող տարրի ժամը հասնում է։ Հիշեցումները մնում են այս սարքում։';

  @override
  String get notificationPermissionAction => 'Միացնել ծանուցումները';

  @override
  String get agendaTitle => 'Այսօր և առաջիկա';

  @override
  String get todayTab => 'Այսօր';

  @override
  String get upcomingTab => 'Առաջիկա';

  @override
  String get nothingDueToday => 'Այսօր ոչինչ չկա';

  @override
  String get noUpcomingItems => 'Առաջիկա տարրեր չկան';

  @override
  String get quickAddTitle => 'Արագ ավելացում';

  @override
  String get quickAddHint => 'Առաջադրանք, օր. վաղը 17:00';

  @override
  String get quickAddList => 'Ցանկ';

  @override
  String get quickAddNoDate => 'Ամսաթիվ չկա';

  @override
  String get quickAddSave => 'Ավելացնել';

  @override
  String get customizeList => 'Հարմարեցնել ցանկը';

  @override
  String get listIcon => 'Պատկերակ';

  @override
  String get listColor => 'Գույն';

  @override
  String get listDefault => 'Լռելյայն';

  @override
  String get save => 'Պահել';

  @override
  String get addSubtask => 'Ավելացնել ենթաառաջադրանք';

  @override
  String get completeSubtasksTitle => 'Ավարտե՞լ ենթաառաջադրանքները';

  @override
  String get completeSubtasksAll => 'Ավարտել ենթաառաջադրանքները';

  @override
  String get completeOnlyItem => 'Միայն այս տարրը';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ենթաառաջադրանք նույնպես կջնջվի։',
      one: '1 ենթաառաջադրանք նույնպես կջնջվի։',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Գլխավոր էկրանի վիդջեթ';

  @override
  String get widgetSourceLabel => 'Վիդջեթը ցույց է տալիս';

  @override
  String get widgetSourceHint =>
      'Վիդջեթը թարմացվում է, երբ Pandoo-ն բացվում է կամ ձեր ցուցակները փոխվում են։';

  @override
  String get repeat => 'Կրկնել';

  @override
  String get repeatEvery => 'Ամեն';

  @override
  String get repeatDaily => 'Օրական';

  @override
  String get repeatWeekly => 'Շաբաթական';

  @override
  String get repeatMonthly => 'Ամսական';

  @override
  String get repeatYearly => 'Տարեկան';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ամեն $count օրը',
      one: 'Ամեն օր',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ամեն $count շաբաթը',
      one: 'Ամեն շաբաթ',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ամեն $count ամիսը',
      one: 'Ամեն ամիս',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ամեն $count տարին',
      one: 'Ամեն տարի',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Ինչ նոր կա';

  @override
  String get copyLink => 'Պատճենել հղումը';

  @override
  String get linkCopied => 'Հղումը պատճենվեց';

  @override
  String get linkCopyFailed => 'Չհաջողվեց պատճենել հղումը';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
