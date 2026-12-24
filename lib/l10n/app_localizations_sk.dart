// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Premenovať Zoznam';

  @override
  String get listName => 'Názov Zoznamu';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get rename => 'Premenovať';

  @override
  String get delete => 'Vymazať';

  @override
  String get deleteList => 'Vymazať Zoznam';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Naozaj chcete vymazať \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Vyčistiť Dokončené Položky';

  @override
  String get cleanConfirmation =>
      'Odstrániť všetky dokončené položky z tohto zoznamu?';

  @override
  String get clean => 'Vyčistiť';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položiek',
      one: '1 položka',
      zero: 'Žiadne položky',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Nastavenia';

  @override
  String get theme => 'Téma';

  @override
  String get toggleTheme => 'Prepnúť motív';

  @override
  String get system => 'Systém';

  @override
  String get light => 'Svetlá';

  @override
  String get dark => 'Tmavá';

  @override
  String get close => 'Zavrieť';

  @override
  String get listExists => 'Zoznam Už Existuje';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' už existuje';
  }

  @override
  String get addNewList => 'Pridať nový zoznam...';

  @override
  String get addNewItem => 'Pridať novú položku...';

  @override
  String get language => 'Jazyk';

  @override
  String get nameCannotBeEmpty => 'Názov nemôže byť prázdny';

  @override
  String get pin => 'Pripnúť';

  @override
  String get unpin => 'Odopnúť';

  @override
  String get animateAddButton => 'Animácia';

  @override
  String get hapticFeedback => 'Haptická odozva';

  @override
  String get searchItems => 'Hľadať položky...';

  @override
  String completedItemLabel(Object title) {
    return 'Dokončené: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Nedokončené: $title';
  }

  @override
  String get reorderList => 'Zmeniť poradie zoznamu';

  @override
  String get pinnedList => 'Pripnutý zoznam';

  @override
  String get moreOptions => 'Ďalšie možnosti';

  @override
  String get pinnedBoundaryMessage =>
      'Pripnuté zoznamy zostávajú navrchu. Pomocou ponuky ich pripnite alebo odopnite.';

  @override
  String get about => 'O aplikácii';

  @override
  String versionLabel(Object version) {
    return 'Verzia $version';
  }

  @override
  String get builtBy => 'Vytvorené tímom Team Super Panda';

  @override
  String get privacy => 'Súkromie';

  @override
  String get privacyStatement =>
      'Pandoo ukladá všetko do vášho zariadenia. Neexistujú žiadne účty, sieťové požiadavky ani telemetria. Vaše údaje nikdy neopustia zariadenie.';

  @override
  String get thirdPartyLicenses => 'Licencie tretích strán';

  @override
  String get sourceCode => 'Zdrojový kód';

  @override
  String get license => 'Licencia';

  @override
  String get mitLicense => 'Licencia MIT';

  @override
  String get settingsErrorTitle => 'Nastavenie sa nepodarilo uložiť';

  @override
  String get settingsErrorMessage => 'Zmena bola vrátená. Skúste to znova.';

  @override
  String get undo => 'Vrátiť';

  @override
  String get itemDeleted => 'Položka vymazaná';

  @override
  String get completedItemsRemoved => 'Dokončené položky boli odstránené';

  @override
  String get listDeleted => 'Zoznam vymazaný';

  @override
  String get storageErrorTitle => 'Nepodarilo sa uložiť';

  @override
  String get storageErrorMessage =>
      'Zmenu sa nepodarilo uložiť. Skúste to znova.';

  @override
  String get startupErrorTitle => 'Lokálne úložisko sa nepodarilo otvoriť';

  @override
  String get startupErrorMessage =>
      'Vaše údaje sú stále v tomto zariadení. Najprv to skúste znova. Ak opakovanie nefunguje, skopírujte diagnostiku alebo ako poslednú možnosť resetujte lokálne údaje.';

  @override
  String get retry => 'Skúsiť znova';

  @override
  String get copyDiagnostics => 'Kopírovať diagnostiku';

  @override
  String get diagnosticsCopied => 'Diagnostika skopírovaná';

  @override
  String get resetLocalData => 'Resetovať lokálne údaje';

  @override
  String get resetConfirmTitle => 'Resetovať lokálne údaje?';

  @override
  String get resetConfirmMessage =>
      'Týmto sa vymažú všetky zoznamy a nastavenia v tomto zariadení a nedá sa to vrátiť. Najprv skopírujte diagnostiku, ak chcete pomoc s obnovou údajov.';

  @override
  String get nameTooLong => 'Názov môže mať najviac 80 znakov';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položiek sa nepodarilo prečítať',
      one: '1 položku sa nepodarilo prečítať',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Celý dátový súbor sa nepodarilo prečítať';

  @override
  String get exportRawData => 'Exportovať surové údaje';

  @override
  String rawDataSaved(String path) {
    return 'Surové údaje uložené do $path';
  }

  @override
  String get rawDataExportFailed =>
      'Surové údaje sa nepodarilo uložiť. Skúste to znova.';

  @override
  String get deepLinkNotFoundTitle => 'Odkaz sa nepodarilo otvoriť';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Neexistuje zoznam s názvom \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Táto položka už nie je v zozname \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Toto nie je odkaz Pandoo';

  @override
  String get backup => 'Záloha';

  @override
  String get storageUsed => 'Využité úložisko';

  @override
  String get exportBackup => 'Exportovať zálohu';

  @override
  String get backupSavedTitle => 'Záloha uložená';

  @override
  String backupSavedMessage(Object path) {
    return 'Uložené do $path';
  }

  @override
  String get backupFailedMessage =>
      'Zálohu sa nepodarilo zapísať. Skúste to znova.';

  @override
  String get importBackup => 'Importovať zálohu';

  @override
  String get importPreviewTitle => 'Importovať zálohu';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Táto záloha obsahuje $lists zoznamov a $items položiek.\n$newLists zoznamov je nových a $replacedLists už existuje.\n$newItems položiek je nových a $replacedItems už existuje.';
  }

  @override
  String get importReplaceHint =>
      'Nahradenie vymaže všetky aktuálne zoznamy. Najprv sa uloží záloha.';

  @override
  String get importMerge => 'Zlúčiť';

  @override
  String get importReplace => 'Nahradiť všetko';

  @override
  String get importCompleteTitle => 'Import dokončený';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importovaných $lists zoznamov a $items položiek.';
  }

  @override
  String get importFailedTitle => 'Import zlyhal';

  @override
  String get importFailedMessage =>
      'Zálohu sa nepodarilo importovať. Vaše zoznamy neboli zmenené. Skúste to znova.';

  @override
  String get importRestoreFailedMessage =>
      'Import zlyhal a predchádzajúce zoznamy nebolo možné obnoviť. Importujte zálohu, ktorú Pandoo uložil pred týmto importom.';

  @override
  String get exportCalendar => 'Exportovať kalendár';

  @override
  String get exportCsv => 'Exportovať CSV';

  @override
  String get csvFailedMessage =>
      'Súbor sa nepodarilo zapísať. Skúste to znova.';

  @override
  String get csvShareFailedMessage =>
      'Súbor sa nepodarilo zdieľať. Skúste to znova.';

  @override
  String get encryptExport => 'Šifrovať zálohu';

  @override
  String get encryptExportWarning =>
      'Stratenú prístupovú frázu nie je možné obnoviť. Ak ju zabudnete, zálohu nebude možné otvoriť.';

  @override
  String get passphrase => 'Prístupová fráza';

  @override
  String get confirmPassphrase => 'Potvrdiť prístupovú frázu';

  @override
  String get passphraseMismatch => 'Prístupové frázy sa nezhodujú.';

  @override
  String get archive => 'Archív';

  @override
  String get archiveEmpty => 'Žiadne archivované položky';

  @override
  String get allArchivedTitle => 'Všetky položky sú archivované';

  @override
  String get restore => 'Obnoviť';

  @override
  String get permanentDelete => 'Trvalo odstrániť';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Odstrániť \"$listTitle\" natrvalo? Túto akciu nie je možné vrátiť.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Dokončených $completed z $total';
  }

  @override
  String get onboardingTitle1 => 'Vitajte v Pandoo';

  @override
  String get onboardingBody1 =>
      'Bezplatná a súkromná aplikácia na zoznamy úloh. Bez účtu a bez cloudu.';

  @override
  String get onboardingTitle2 => 'Vaše zoznamy zostávajú v tomto zariadení';

  @override
  String get onboardingBody2 =>
      'Všetko sa ukladá lokálne. Kedykoľvek exportujte zálohu.';

  @override
  String get onboardingTitle3 => 'Nájdite veci rýchlo';

  @override
  String get onboardingBody3 =>
      'Organizujte pomocou zoznamov a štítkov. Pripnite zoznam, aby zostal navrchu.';

  @override
  String get onboardingNext => 'Ďalej';

  @override
  String get onboardingStart => 'Začať';

  @override
  String get onboardingSample => 'Začať s ukážkovým zoznamom';

  @override
  String get onboardingSkip => 'Preskočiť';

  @override
  String get onboardingSwipeHint => 'Potiahnutím zobrazíte viac';

  @override
  String get sampleListName => 'Potraviny';

  @override
  String get sampleItemMilk => 'Mlieko';

  @override
  String get sampleItemEggs => 'Vajcia';

  @override
  String get sampleItemBread => 'Chlieb';

  @override
  String get sampleListAdded => 'Pridaný ukážkový zoznam';

  @override
  String get emptyHomeTitle => 'Zatiaľ žiadne zoznamy';

  @override
  String get emptyHomeBody => 'Začnite vytvorením zoznamu.';

  @override
  String get emptyHomeCta => 'Vytvoriť zoznam';

  @override
  String get emptyListTitle => 'Zatiaľ tu nič nie je';

  @override
  String get emptyListCta => 'Pridať položku';

  @override
  String get noResultsTitle => 'Žiadne výsledky';

  @override
  String noResultsMessage(Object query) {
    return 'Žiadne položky nevyhovujú \"$query\"';
  }

  @override
  String get clearSearch => 'Vymazať hľadanie';

  @override
  String get dueDate => 'Termín';

  @override
  String get dueTime => 'Čas termínu';

  @override
  String get clearDueDate => 'Vymazať termín';

  @override
  String get sortByDueDate => 'Zoradiť podľa termínu';

  @override
  String get showArchived => 'Zobraziť archivované';

  @override
  String get accentGreen => 'Zelená';

  @override
  String get accentBlue => 'Modrá';

  @override
  String get accentPurple => 'Fialová';

  @override
  String get accentOrange => 'Oranžová';

  @override
  String get priority => 'Priorita';

  @override
  String get priorityNone => 'Žiadna';

  @override
  String get priorityLow => 'Nízka';

  @override
  String get priorityMedium => 'Stredná';

  @override
  String get priorityHigh => 'Vysoká';

  @override
  String get sortByPriority => 'Zoradiť podľa priority';

  @override
  String get note => 'Poznámka';

  @override
  String get searchIncludeNotes => 'Hľadať v poznámkach';

  @override
  String get dragToReorder => 'Potiahnutím zmeníte poradie';

  @override
  String get tags => 'Štítky';

  @override
  String get addTagsHint => 'Pridajte štítky oddelené čiarkami';

  @override
  String get noTagsYet => 'Zatiaľ žiadne štítky';

  @override
  String get notificationPermissionTitle => 'Zapnúť pripomienky termínov';

  @override
  String get notificationPermissionMessage =>
      'Pandoo vám môže pripomenúť, keď nastane čas položky s časom. Pripomienky zostávajú v tomto zariadení.';

  @override
  String get notificationPermissionAction => 'Zapnúť oznámenia';

  @override
  String get agendaTitle => 'Dnes a nadchádzajúce';

  @override
  String get todayTab => 'Dnes';

  @override
  String get upcomingTab => 'Nadchádzajúce';

  @override
  String get nothingDueToday => 'Dnes nič nie je';

  @override
  String get noUpcomingItems => 'Žiadne nadchádzajúce položky';

  @override
  String get quickAddTitle => 'Rýchle pridanie';

  @override
  String get quickAddHint => 'Úloha, napr. zajtra 17:00';

  @override
  String get quickAddList => 'Zoznam';

  @override
  String get quickAddNoDate => 'Bez dátumu';

  @override
  String get quickAddSave => 'Pridať';

  @override
  String get customizeList => 'Prispôsobiť zoznam';

  @override
  String get listIcon => 'Ikona';

  @override
  String get listColor => 'Farba';

  @override
  String get listDefault => 'Predvolené';

  @override
  String get save => 'Uložiť';

  @override
  String get addSubtask => 'Pridať podúlohu';

  @override
  String get completeSubtasksTitle => 'Dokončiť podúlohy?';

  @override
  String get completeSubtasksAll => 'Dokončiť podúlohy';

  @override
  String get completeOnlyItem => 'Iba táto položka';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podúloh bude tiež odstránených.',
      one: '1 podúloha bude tiež odstránená.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Miniaplikácia na domovskej obrazovke';

  @override
  String get widgetSourceLabel => 'Miniaplikácia zobrazuje';

  @override
  String get widgetSourceHint =>
      'Miniaplikácia sa aktualizuje, keď sa otvorí Pandoo alebo sa zmenia vaše zoznamy.';

  @override
  String get repeat => 'Opakovať';

  @override
  String get repeatEvery => 'Každé';

  @override
  String get repeatDaily => 'Denne';

  @override
  String get repeatWeekly => 'Týždenne';

  @override
  String get repeatMonthly => 'Mesačne';

  @override
  String get repeatYearly => 'Ročne';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count dní',
      few: 'Každé $count dni',
      one: 'Každý deň',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count týždňov',
      few: 'Každé $count týždne',
      one: 'Každý týždeň',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count mesiacov',
      few: 'Každé $count mesiace',
      one: 'Každý mesiac',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count rokov',
      few: 'Každé $count roky',
      one: 'Každý rok',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Čo je nové';

  @override
  String get copyLink => 'Kopírovať odkaz';

  @override
  String get linkCopied => 'Odkaz skopírovaný';

  @override
  String get linkCopyFailed => 'Odkaz sa nepodarilo skopírovať';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
