// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Přejmenovat Seznam';

  @override
  String get listName => 'Název Seznamu';

  @override
  String get cancel => 'Zrušit';

  @override
  String get rename => 'Přejmenovat';

  @override
  String get delete => 'Smazat';

  @override
  String get deleteList => 'Smazat Seznam';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Opravdu chcete smazat \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Vyčistit Dokončené Položky';

  @override
  String get cleanConfirmation =>
      'Odstranit všechny dokončené položky z tohoto seznamu?';

  @override
  String get clean => 'Vyčistit';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položek',
      one: '1 položka',
      zero: 'Žádné položky',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Nastavení';

  @override
  String get theme => 'Motiv';

  @override
  String get toggleTheme => 'Přepnout motiv';

  @override
  String get system => 'Systém';

  @override
  String get light => 'Světlý';

  @override
  String get dark => 'Tmavý';

  @override
  String get close => 'Zavřít';

  @override
  String get listExists => 'Seznam Již Existuje';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' již existuje';
  }

  @override
  String get addNewList => 'Přidat nový seznam...';

  @override
  String get addNewItem => 'Přidat novou položku...';

  @override
  String get language => 'Jazyk';

  @override
  String get nameCannotBeEmpty => 'Název nemůže být prázdný';

  @override
  String get pin => 'Připnout';

  @override
  String get unpin => 'Odepnout';

  @override
  String get animateAddButton => 'Animace';

  @override
  String get hapticFeedback => 'Haptická odezva';

  @override
  String get searchItems => 'Hledat položky...';

  @override
  String completedItemLabel(Object title) {
    return 'Dokončeno: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Nedokončeno: $title';
  }

  @override
  String get reorderList => 'Změnit pořadí seznamu';

  @override
  String get pinnedList => 'Připnutý seznam';

  @override
  String get moreOptions => 'Další možnosti';

  @override
  String get pinnedBoundaryMessage =>
      'Připnuté seznamy zůstávají nahoře. K připnutí nebo odepnutí použijte menu.';

  @override
  String get about => 'O aplikaci';

  @override
  String versionLabel(Object version) {
    return 'Verze $version';
  }

  @override
  String get builtBy => 'Vytvořil tým Team Super Panda';

  @override
  String get privacy => 'Soukromí';

  @override
  String get privacyStatement =>
      'Pandoo ukládá vše na vaše zařízení. Neexistují žádné účty, síťové požadavky ani telemetrie. Vaše data nikdy neopustí zařízení.';

  @override
  String get thirdPartyLicenses => 'Licence třetích stran';

  @override
  String get sourceCode => 'Zdrojový kód';

  @override
  String get license => 'Licence';

  @override
  String get mitLicense => 'Licence MIT';

  @override
  String get settingsErrorTitle => 'Nastavení se nepodařilo uložit';

  @override
  String get settingsErrorMessage =>
      'Změna byla vrácena zpět. Zkuste to znovu.';

  @override
  String get undo => 'Vrátit zpět';

  @override
  String get itemDeleted => 'Položka smazána';

  @override
  String get completedItemsRemoved => 'Dokončené položky odstraněny';

  @override
  String get listDeleted => 'Seznam smazán';

  @override
  String get storageErrorTitle => 'Nepodařilo se uložit';

  @override
  String get storageErrorMessage =>
      'Změnu se nepodařilo uložit. Zkuste to znovu.';

  @override
  String get startupErrorTitle => 'Nepodařilo se otevřít místní úložiště';

  @override
  String get startupErrorMessage =>
      'Vaše data jsou stále v tomto zařízení. Nejprve to zkuste znovu. Pokud opakování stále selhává, zkopírujte diagnostiku nebo jako poslední možnost resetujte místní data.';

  @override
  String get retry => 'Zkusit znovu';

  @override
  String get copyDiagnostics => 'Zkopírovat diagnostiku';

  @override
  String get diagnosticsCopied => 'Diagnostika zkopírována';

  @override
  String get resetLocalData => 'Resetovat místní data';

  @override
  String get resetConfirmTitle => 'Resetovat místní data?';

  @override
  String get resetConfirmMessage =>
      'Tím se smažou všechny seznamy a nastavení v tomto zařízení a nelze to vrátit zpět. Pokud chcete pomoci s obnovou dat, nejprve zkopírujte diagnostiku.';

  @override
  String get nameTooLong => 'Název může mít nejvýše 80 znaků';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položek se nepodařilo přečíst',
      one: '1 položku se nepodařilo přečíst',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Celý datový soubor se nepodařilo přečíst';

  @override
  String get exportRawData => 'Exportovat surová data';

  @override
  String rawDataSaved(String path) {
    return 'Surová data uložena do $path';
  }

  @override
  String get rawDataExportFailed =>
      'Surová data se nepodařilo uložit. Zkuste to znovu.';

  @override
  String get deepLinkNotFoundTitle => 'Odkaz se nepodařilo otevřít';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Žádný seznam s názvem \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Tato položka už není v \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Toto není odkaz Pandoo';

  @override
  String get backup => 'Záloha';

  @override
  String get storageUsed => 'Využité úložiště';

  @override
  String get exportBackup => 'Exportovat zálohu';

  @override
  String get backupSavedTitle => 'Záloha uložena';

  @override
  String backupSavedMessage(Object path) {
    return 'Uloženo do $path';
  }

  @override
  String get backupFailedMessage =>
      'Zálohu se nepodařilo zapsat. Zkuste to znovu.';

  @override
  String get importBackup => 'Importovat zálohu';

  @override
  String get importPreviewTitle => 'Importovat zálohu';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Tato záloha obsahuje $lists seznamů a $items položek.\n$newLists seznamů je nových a $replacedLists už existuje.\n$newItems položek je nových a $replacedItems už existuje.';
  }

  @override
  String get importReplaceHint =>
      'Nahrazení smaže všechny současné seznamy. Nejprve se uloží záloha.';

  @override
  String get importMerge => 'Sloučit';

  @override
  String get importReplace => 'Nahradit vše';

  @override
  String get importCompleteTitle => 'Import dokončen';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importováno $lists seznamů a $items položek.';
  }

  @override
  String get importFailedTitle => 'Import se nezdařil';

  @override
  String get importFailedMessage =>
      'Zálohu se nepodařilo importovat. Vaše seznamy nebyly změněny. Zkuste to znovu.';

  @override
  String get importRestoreFailedMessage =>
      'Import se nezdařil a předchozí seznamy nešlo obnovit. Importujte zálohu, kterou Pandoo uložil před tímto importem.';

  @override
  String get exportCalendar => 'Exportovat kalendář';

  @override
  String get exportCsv => 'Exportovat CSV';

  @override
  String get csvFailedMessage =>
      'Soubor se nepodařilo zapsat. Zkuste to znovu.';

  @override
  String get csvShareFailedMessage =>
      'Soubor se nepodařilo sdílet. Zkuste to znovu.';

  @override
  String get encryptExport => 'Šifrovat zálohu';

  @override
  String get encryptExportWarning =>
      'Ztracenou přístupovou frázi nelze nijak obnovit. Pokud ji zapomenete, zálohu nebude možné otevřít.';

  @override
  String get passphrase => 'Přístupová fráze';

  @override
  String get confirmPassphrase => 'Potvrdit přístupovou frázi';

  @override
  String get passphraseMismatch => 'Přístupové fráze se neshodují.';

  @override
  String get archive => 'Archiv';

  @override
  String get archiveEmpty => 'Žádné archivované položky';

  @override
  String get allArchivedTitle => 'Všechny položky jsou archivované';

  @override
  String get restore => 'Obnovit';

  @override
  String get permanentDelete => 'Trvale smazat';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Smazat \"$listTitle\" trvale? Tuto akci nelze vrátit zpět.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Dokončeno $completed z $total';
  }

  @override
  String get onboardingTitle1 => 'Vítejte v Pandoo';

  @override
  String get onboardingBody1 =>
      'Bezplatná soukromá aplikace na seznamy úkolů. Bez účtu a bez cloudu.';

  @override
  String get onboardingTitle2 => 'Vaše seznamy zůstávají v tomto zařízení';

  @override
  String get onboardingBody2 =>
      'Vše se ukládá lokálně. Kdykoli exportujte zálohu.';

  @override
  String get onboardingTitle3 => 'Rychle najděte vše';

  @override
  String get onboardingBody3 =>
      'Organizujte pomocí seznamů a štítků. Připněte seznam, aby zůstal nahoře.';

  @override
  String get onboardingNext => 'Další';

  @override
  String get onboardingStart => 'Začít';

  @override
  String get onboardingSample => 'Začít s ukázkovým seznamem';

  @override
  String get onboardingSkip => 'Přeskočit';

  @override
  String get onboardingSwipeHint => 'Přejeďte prstem pro zobrazení dalších';

  @override
  String get sampleListName => 'Potraviny';

  @override
  String get sampleItemMilk => 'Mléko';

  @override
  String get sampleItemEggs => 'Vejce';

  @override
  String get sampleItemBread => 'Chléb';

  @override
  String get sampleListAdded => 'Ukázkový seznam přidán';

  @override
  String get emptyHomeTitle => 'Zatím žádné seznamy';

  @override
  String get emptyHomeBody => 'Vytvořte seznam, abyste mohli začít.';

  @override
  String get emptyHomeCta => 'Vytvořit seznam';

  @override
  String get emptyListTitle => 'Zatím tu nic není';

  @override
  String get emptyListCta => 'Přidat položku';

  @override
  String get noResultsTitle => 'Žádné výsledky';

  @override
  String noResultsMessage(Object query) {
    return 'Žádné položky neodpovídají \"$query\"';
  }

  @override
  String get clearSearch => 'Vymazat hledání';

  @override
  String get dueDate => 'Termín';

  @override
  String get dueTime => 'Čas termínu';

  @override
  String get clearDueDate => 'Vymazat termín';

  @override
  String get sortByDueDate => 'Seřadit podle termínu';

  @override
  String get showArchived => 'Zobrazit archivované';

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
  String get priorityNone => 'Žádná';

  @override
  String get priorityLow => 'Nízká';

  @override
  String get priorityMedium => 'Střední';

  @override
  String get priorityHigh => 'Vysoká';

  @override
  String get sortByPriority => 'Seřadit podle priority';

  @override
  String get note => 'Poznámka';

  @override
  String get searchIncludeNotes => 'Hledat v poznámkách';

  @override
  String get dragToReorder => 'Přetažením změníte pořadí';

  @override
  String get tags => 'Štítky';

  @override
  String get addTagsHint => 'Přidejte štítky oddělené čárkami';

  @override
  String get noTagsYet => 'Zatím žádné štítky';

  @override
  String get notificationPermissionTitle => 'Zapnout připomínky termínů';

  @override
  String get notificationPermissionMessage =>
      'Pandoo vám může připomenout, až nastane čas položky s termínem. Připomínky zůstávají v tomto zařízení.';

  @override
  String get notificationPermissionAction => 'Zapnout oznámení';

  @override
  String get agendaTitle => 'Dnes a nadcházející';

  @override
  String get todayTab => 'Dnes';

  @override
  String get upcomingTab => 'Nadcházející';

  @override
  String get nothingDueToday => 'Dnes nic není splatné';

  @override
  String get noUpcomingItems => 'Žádné nadcházející položky';

  @override
  String get quickAddTitle => 'Rychlé přidání';

  @override
  String get quickAddHint => 'Úkol, např. zítra 17:00';

  @override
  String get quickAddList => 'Seznam';

  @override
  String get quickAddNoDate => 'Bez data';

  @override
  String get quickAddSave => 'Přidat';

  @override
  String get customizeList => 'Přizpůsobit seznam';

  @override
  String get listIcon => 'Ikona';

  @override
  String get listColor => 'Barva';

  @override
  String get listDefault => 'Výchozí';

  @override
  String get save => 'Uložit';

  @override
  String get addSubtask => 'Přidat podúkol';

  @override
  String get completeSubtasksTitle => 'Dokončit podúkoly?';

  @override
  String get completeSubtasksAll => 'Dokončit podúkoly';

  @override
  String get completeOnlyItem => 'Pouze tato položka';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podúkolů bude také smazáno.',
      one: '1 podúkol bude také smazán.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Widget na domovské obrazovce';

  @override
  String get widgetSourceLabel => 'Widget zobrazuje';

  @override
  String get widgetSourceHint =>
      'Widget se aktualizuje, když se Pandoo otevře nebo když se změní vaše seznamy.';

  @override
  String get repeat => 'Opakování';

  @override
  String get repeatEvery => 'Každý';

  @override
  String get repeatDaily => 'Denně';

  @override
  String get repeatWeekly => 'Týdně';

  @override
  String get repeatMonthly => 'Měsíčně';

  @override
  String get repeatYearly => 'Ročně';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count dní',
      one: 'Každý den',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count týdnů',
      one: 'Každý týden',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count měsíců',
      one: 'Každý měsíc',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count let',
      one: 'Každý rok',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Co je nového';

  @override
  String get copyLink => 'Zkopírovat odkaz';

  @override
  String get linkCopied => 'Odkaz zkopírován';

  @override
  String get linkCopyFailed => 'Odkaz se nepodařilo zkopírovat';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
