// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Nimeta Loend Ümber';

  @override
  String get listName => 'Loendi Nimi';

  @override
  String get cancel => 'Tühista';

  @override
  String get rename => 'Nimeta Ümber';

  @override
  String get delete => 'Kustuta';

  @override
  String get deleteList => 'Kustuta Loend';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Kas oled kindel, et soovid kustutada \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Puhasta Lõpetatud Üksused';

  @override
  String get cleanConfirmation =>
      'Kas eemaldada kõik lõpetatud üksused sellest loendist?';

  @override
  String get clean => 'Puhasta';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üksust',
      one: '1 üksus',
      zero: 'Üksusi pole',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Seaded';

  @override
  String get theme => 'Teema';

  @override
  String get toggleTheme => 'Vaheta teemat';

  @override
  String get system => 'Süsteem';

  @override
  String get light => 'Hele';

  @override
  String get dark => 'Tume';

  @override
  String get close => 'Sulge';

  @override
  String get listExists => 'Loend Juba Eksisteerib';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' on juba olemas';
  }

  @override
  String get addNewList => 'Lisa uus loend...';

  @override
  String get addNewItem => 'Lisa uus üksus...';

  @override
  String get language => 'Keel';

  @override
  String get nameCannotBeEmpty => 'Nimi ei saa olla tühi';

  @override
  String get pin => 'Kinnita';

  @override
  String get unpin => 'Eemalda kinnitus';

  @override
  String get animateAddButton => 'Animatsioon';

  @override
  String get hapticFeedback => 'Haptiline tagasiside';

  @override
  String get searchItems => 'Otsi üksusi...';

  @override
  String completedItemLabel(Object title) {
    return 'Lõpetatud: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Lõpetamata: $title';
  }

  @override
  String get reorderList => 'Järjesta loend ümber';

  @override
  String get pinnedList => 'Kinnitatud loend';

  @override
  String get moreOptions => 'Rohkem valikuid';

  @override
  String get pinnedBoundaryMessage =>
      'Kinnitatud loendid püsivad üleval. Kasuta menüüd kinnitamiseks või kinnituse eemaldamiseks.';

  @override
  String get about => 'Teave';

  @override
  String versionLabel(Object version) {
    return 'Versioon $version';
  }

  @override
  String get builtBy => 'Loonud Team Super Panda';

  @override
  String get privacy => 'Privaatsus';

  @override
  String get privacyStatement =>
      'Pandoo hoiab kõik sinu seadmes. Kontosid, võrgupäringuid ja telemeetriat ei ole. Sinu andmed ei lahku seadmest kunagi.';

  @override
  String get thirdPartyLicenses => 'Kolmandate osapoolte litsentsid';

  @override
  String get sourceCode => 'Lähtekood';

  @override
  String get license => 'Litsents';

  @override
  String get mitLicense => 'MIT-litsents';

  @override
  String get settingsErrorTitle => 'Seadet ei õnnestunud salvestada';

  @override
  String get settingsErrorMessage => 'Muudatus võeti tagasi. Proovi uuesti.';

  @override
  String get undo => 'Võta tagasi';

  @override
  String get itemDeleted => 'Üksus kustutatud';

  @override
  String get completedItemsRemoved => 'Lõpetatud üksused eemaldatud';

  @override
  String get listDeleted => 'Loend kustutatud';

  @override
  String get storageErrorTitle => 'Salvestamine ebaõnnestus';

  @override
  String get storageErrorMessage =>
      'Muudatust ei õnnestunud salvestada. Proovi uuesti.';

  @override
  String get startupErrorTitle =>
      'Kohalikku salvestusruumi ei õnnestunud avada';

  @override
  String get startupErrorMessage =>
      'Sinu andmed on endiselt selles seadmes. Proovi esmalt uuesti. Kui kordamine ei aita, kopeeri diagnostika või lähtesta kohalikud andmed viimase abinõuna.';

  @override
  String get retry => 'Proovi uuesti';

  @override
  String get copyDiagnostics => 'Kopeeri diagnostika';

  @override
  String get diagnosticsCopied => 'Diagnostika kopeeritud';

  @override
  String get resetLocalData => 'Lähtesta kohalikud andmed';

  @override
  String get resetConfirmTitle => 'Kas lähtestada kohalikud andmed?';

  @override
  String get resetConfirmMessage =>
      'See kustutab kõik loendid ja seaded selles seadmes ning seda ei saa tagasi võtta. Kui soovid andmete taastamiseks abi, kopeeri esmalt diagnostika.';

  @override
  String get nameTooLong => 'Nimi võib olla kuni 80 tähemärki';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üksust ei õnnestunud lugeda',
      one: '1 üksust ei õnnestunud lugeda',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Tervet andmefaili ei õnnestunud lugeda';

  @override
  String get exportRawData => 'Ekspordi töötlemata andmed';

  @override
  String rawDataSaved(String path) {
    return 'Töötlemata andmed salvestatud asukohta $path';
  }

  @override
  String get rawDataExportFailed =>
      'Töötlemata andmeid ei õnnestunud salvestada. Proovi uuesti.';

  @override
  String get deepLinkNotFoundTitle => 'Linki ei õnnestunud avada';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Loendit nimega \"$name\" pole';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'See üksus ei ole enam loendis \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'See pole Pandoo link';

  @override
  String get backup => 'Varukoopia';

  @override
  String get storageUsed => 'Kasutatud salvestusruum';

  @override
  String get exportBackup => 'Ekspordi varukoopia';

  @override
  String get backupSavedTitle => 'Varukoopia salvestatud';

  @override
  String backupSavedMessage(Object path) {
    return 'Salvestatud asukohta $path';
  }

  @override
  String get backupFailedMessage =>
      'Varukoopiat ei õnnestunud kirjutada. Proovi uuesti.';

  @override
  String get importBackup => 'Impordi varukoopia';

  @override
  String get importPreviewTitle => 'Impordi varukoopia';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Selles varukoopias on $lists loendit ja $items üksust.\n$newLists loendit on uued ja $replacedLists on juba olemas.\n$newItems üksust on uued ja $replacedItems on juba olemas.';
  }

  @override
  String get importReplaceHint =>
      'Asendamine kustutab kõik praegused loendid. Kõigepealt salvestatakse varukoopia.';

  @override
  String get importMerge => 'Ühenda';

  @override
  String get importReplace => 'Asenda kõik';

  @override
  String get importCompleteTitle => 'Import lõpetatud';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Imporditi $lists loendit ja $items üksust.';
  }

  @override
  String get importFailedTitle => 'Import ebaõnnestus';

  @override
  String get importFailedMessage =>
      'Varukoopiat ei saanud importida. Sinu loendid jäid muutmata. Proovi uuesti.';

  @override
  String get importRestoreFailedMessage =>
      'Importimine ebaõnnestus ja varasemaid loendeid ei saanud taastada. Impordi varukoopia, mille Pandoo enne seda importimist salvestas.';

  @override
  String get exportCalendar => 'Ekspordi kalender';

  @override
  String get exportCsv => 'Ekspordi CSV';

  @override
  String get csvFailedMessage =>
      'Faili kirjutamine ebaõnnestus. Proovi uuesti.';

  @override
  String get csvShareFailedMessage =>
      'Faili jagamine ebaõnnestus. Proovi uuesti.';

  @override
  String get encryptExport => 'Krüpteeri varukoopia';

  @override
  String get encryptExportWarning =>
      'Kaotatud paroolifraasi ei saa taastada. Kui selle unustad, ei saa varukoopiat avada.';

  @override
  String get passphrase => 'Paroolifraas';

  @override
  String get confirmPassphrase => 'Kinnita paroolifraas';

  @override
  String get passphraseMismatch => 'Paroolifraasid ei ühti.';

  @override
  String get archive => 'Arhiiv';

  @override
  String get archiveEmpty => 'Arhiveeritud üksusi pole';

  @override
  String get allArchivedTitle => 'Kõik üksused on arhiveeritud';

  @override
  String get restore => 'Taasta';

  @override
  String get permanentDelete => 'Kustuta jäädavalt';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Kas kustutada \"$listTitle\" jäädavalt? Seda ei saa tagasi võtta.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed/$total tehtud';
  }

  @override
  String get onboardingTitle1 => 'Tere tulemast Pandoosse';

  @override
  String get onboardingBody1 =>
      'Tasuta ja privaatne ülesannete loendite rakendus. Ilma kontota ja pilveta.';

  @override
  String get onboardingTitle2 => 'Sinu loendid jäävad sellesse seadmesse';

  @override
  String get onboardingBody2 =>
      'Kõik salvestatakse kohalikult. Ekspordi varukoopia igal ajal.';

  @override
  String get onboardingTitle3 => 'Leia asjad kiiresti';

  @override
  String get onboardingBody3 =>
      'Korralda loendite ja siltidega. Kinnita loend, et see jääks üles.';

  @override
  String get onboardingNext => 'Edasi';

  @override
  String get onboardingStart => 'Alusta';

  @override
  String get onboardingSample => 'Alustage näidisnimekirjaga';

  @override
  String get onboardingSkip => 'Jäta vahele';

  @override
  String get onboardingSwipeHint => 'Liba rohkem nägemiseks';

  @override
  String get sampleListName => 'Toidukaubad';

  @override
  String get sampleItemMilk => 'Piim';

  @override
  String get sampleItemEggs => 'Munad';

  @override
  String get sampleItemBread => 'Leib';

  @override
  String get sampleListAdded => 'Näidisloend lisatud';

  @override
  String get emptyHomeTitle => 'Loendeid veel pole';

  @override
  String get emptyHomeBody => 'Alustamiseks loo loend.';

  @override
  String get emptyHomeCta => 'Loo loend';

  @override
  String get emptyListTitle => 'Siin pole veel midagi';

  @override
  String get emptyListCta => 'Lisa üksus';

  @override
  String get noResultsTitle => 'Tulemusi ei ole';

  @override
  String noResultsMessage(Object query) {
    return 'Ükski üksus ei vasta otsingule \"$query\"';
  }

  @override
  String get clearSearch => 'Tühjenda otsing';

  @override
  String get dueDate => 'Tähtaeg';

  @override
  String get dueTime => 'Tähtaja kellaaeg';

  @override
  String get clearDueDate => 'Eemalda tähtaeg';

  @override
  String get sortByDueDate => 'Sorteeri tähtaja järgi';

  @override
  String get showArchived => 'Näita arhiveerituid';

  @override
  String get accentGreen => 'Roheline';

  @override
  String get accentBlue => 'Sinine';

  @override
  String get accentPurple => 'Lilla';

  @override
  String get accentOrange => 'Oranž';

  @override
  String get priority => 'Prioriteet';

  @override
  String get priorityNone => 'Puudub';

  @override
  String get priorityLow => 'Madal';

  @override
  String get priorityMedium => 'Keskmine';

  @override
  String get priorityHigh => 'Kõrge';

  @override
  String get sortByPriority => 'Sorteeri prioriteedi järgi';

  @override
  String get note => 'Märkus';

  @override
  String get searchIncludeNotes => 'Otsi märkmetest';

  @override
  String get dragToReorder => 'Järjestamiseks lohista';

  @override
  String get tags => 'Sildid';

  @override
  String get addTagsHint => 'Lisa silte komadega eraldatuna';

  @override
  String get noTagsYet => 'Silte veel pole';

  @override
  String get notificationPermissionTitle =>
      'Lülita tähtaegade meeldetuletused sisse';

  @override
  String get notificationPermissionMessage =>
      'Pandoo saab teile meelde tuletada, kui kellaajaga üksuse tähtaeg saabub. Meeldetuletused jäävad sellesse seadmesse.';

  @override
  String get notificationPermissionAction => 'Lülita teatised sisse';

  @override
  String get agendaTitle => 'Täna ja tulemas';

  @override
  String get todayTab => 'Täna';

  @override
  String get upcomingTab => 'Tulemas';

  @override
  String get nothingDueToday => 'Täna pole midagi tähta';

  @override
  String get noUpcomingItems => 'Tulevasi üksusi pole';

  @override
  String get quickAddTitle => 'Kiirlisamine';

  @override
  String get quickAddHint => 'Ülesanne, nt homme 17:00';

  @override
  String get quickAddList => 'Nimekiri';

  @override
  String get quickAddNoDate => 'Kuupäev puudub';

  @override
  String get quickAddSave => 'Lisa';

  @override
  String get customizeList => 'Kohanda nimekirja';

  @override
  String get listIcon => 'Ikoon';

  @override
  String get listColor => 'Värv';

  @override
  String get listDefault => 'Vaikeväärtus';

  @override
  String get save => 'Salvesta';

  @override
  String get addSubtask => 'Lisa alamülesanne';

  @override
  String get completeSubtasksTitle => 'Lõpetada alamülesanded?';

  @override
  String get completeSubtasksAll => 'Lõpeta alamülesanded';

  @override
  String get completeOnlyItem => 'Ainult see üksus';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alamülesannet kustutatakse samuti.',
      one: '1 alamülesanne kustutatakse samuti.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Avakuva vidin';

  @override
  String get widgetSourceLabel => 'Vidin näitab';

  @override
  String get widgetSourceHint =>
      'Vidin värskendub, kui Pandoo avatakse või sinu loendid muutuvad.';

  @override
  String get repeat => 'Kordamine';

  @override
  String get repeatEvery => 'Iga';

  @override
  String get repeatDaily => 'Igapäevane';

  @override
  String get repeatWeekly => 'Iganädalane';

  @override
  String get repeatMonthly => 'Igakuine';

  @override
  String get repeatYearly => 'Iga-aastane';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Iga $count päeva',
      one: 'Iga päev',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Iga $count nädalat',
      one: 'Iga nädal',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Iga $count kuud',
      one: 'Iga kuu',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Iga $count aastat',
      one: 'Iga aasta',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Mis on uus';

  @override
  String get copyLink => 'Kopeeri link';

  @override
  String get linkCopied => 'Link kopeeritud';

  @override
  String get linkCopyFailed => 'Lingi kopeerimine ebaõnnestus';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
