// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Nimeä Lista Uudelleen';

  @override
  String get listName => 'Listan Nimi';

  @override
  String get cancel => 'Peruuta';

  @override
  String get rename => 'Nimeä Uudelleen';

  @override
  String get delete => 'Poista';

  @override
  String get deleteList => 'Poista Lista';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Haluatko varmasti poistaa \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Tyhjennä Valmiit Kohteet';

  @override
  String get cleanConfirmation =>
      'Poistetaanko kaikki valmiit kohteet tästä listasta?';

  @override
  String get clean => 'Tyhjennä';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kohdetta',
      one: '1 kohde',
      zero: 'Ei kohteita',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Asetukset';

  @override
  String get theme => 'Teema';

  @override
  String get toggleTheme => 'Vaihda teemaa';

  @override
  String get system => 'Järjestelmä';

  @override
  String get light => 'Vaalea';

  @override
  String get dark => 'Tumma';

  @override
  String get close => 'Sulje';

  @override
  String get listExists => 'Lista On Jo Olemassa';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' on jo olemassa';
  }

  @override
  String get addNewList => 'Lisää uusi lista...';

  @override
  String get addNewItem => 'Lisää uusi kohde...';

  @override
  String get language => 'Kieli';

  @override
  String get nameCannotBeEmpty => 'Nimi ei voi olla tyhjä';

  @override
  String get pin => 'Kiinnitä';

  @override
  String get unpin => 'Poista kiinnitys';

  @override
  String get animateAddButton => 'Animaatio';

  @override
  String get hapticFeedback => 'Haptinen palaute';

  @override
  String get searchItems => 'Hae kohteita...';

  @override
  String completedItemLabel(Object title) {
    return 'Valmis: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Kesken: $title';
  }

  @override
  String get reorderList => 'Järjestä lista uudelleen';

  @override
  String get pinnedList => 'Kiinnitetty lista';

  @override
  String get moreOptions => 'Lisää valintoja';

  @override
  String get pinnedBoundaryMessage =>
      'Kiinnitetyt listat pysyvät ylhäällä. Kiinnitä tai poista kiinnitys valikosta.';

  @override
  String get about => 'Tietoja';

  @override
  String versionLabel(Object version) {
    return 'Versio $version';
  }

  @override
  String get builtBy => 'Tehnyt Team Super Panda';

  @override
  String get privacy => 'Tietosuoja';

  @override
  String get privacyStatement =>
      'Pandoo tallentaa kaiken laitteellesi. Tilejä, verkkopyyntöjä eikä telemetriaa ole. Tietosi eivät koskaan poistu laitteelta.';

  @override
  String get thirdPartyLicenses => 'Kolmannen osapuolen lisenssit';

  @override
  String get sourceCode => 'Lähdekoodi';

  @override
  String get license => 'Lisenssi';

  @override
  String get mitLicense => 'MIT-lisenssi';

  @override
  String get settingsErrorTitle => 'Asetusta ei voitu tallentaa';

  @override
  String get settingsErrorMessage => 'Muutos peruttiin. Yritä uudelleen.';

  @override
  String get undo => 'Kumoa';

  @override
  String get itemDeleted => 'Kohde poistettu';

  @override
  String get completedItemsRemoved => 'Valmiit kohteet poistettu';

  @override
  String get listDeleted => 'Lista poistettu';

  @override
  String get storageErrorTitle => 'Tallentaminen epäonnistui';

  @override
  String get storageErrorMessage =>
      'Muutosta ei voitu tallentaa. Yritä uudelleen.';

  @override
  String get startupErrorTitle => 'Paikallista tallennustilaa ei voitu avata';

  @override
  String get startupErrorMessage =>
      'Tietosi ovat edelleen tällä laitteella. Yritä ensin uudelleen. Jos uudelleenyritys epäonnistuu yhä, kopioi diagnostiikka tai nollaa paikalliset tiedot viimeisenä keinona.';

  @override
  String get retry => 'Yritä uudelleen';

  @override
  String get copyDiagnostics => 'Kopioi diagnostiikka';

  @override
  String get diagnosticsCopied => 'Diagnostiikka kopioitu';

  @override
  String get resetLocalData => 'Nollaa paikalliset tiedot';

  @override
  String get resetConfirmTitle => 'Nollataanko paikalliset tiedot?';

  @override
  String get resetConfirmMessage =>
      'Tämä poistaa kaikki tämän laitteen listat ja asetukset, eikä sitä voi kumota. Kopioi diagnostiikka ensin, jos haluat apua tietojen palauttamiseen.';

  @override
  String get nameTooLong => 'Nimen pituus saa olla enintään 80 merkkiä';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kohdetta ei voitu lukea',
      one: '1 kohdetta ei voitu lukea',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Koko tietotiedostoa ei voitu lukea';

  @override
  String get exportRawData => 'Vie raakatiedot';

  @override
  String rawDataSaved(String path) {
    return 'Raakatiedot tallennettiin: $path';
  }

  @override
  String get rawDataExportFailed =>
      'Raakatietoja ei voitu tallentaa. Yritä uudelleen.';

  @override
  String get deepLinkNotFoundTitle => 'Linkkiä ei voitu avata';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Listaa nimeltä \"$name\" ei ole';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Kohde ei ole enää listassa \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Tämä ei ole Pandoo-linkki';

  @override
  String get backup => 'Varmuuskopio';

  @override
  String get storageUsed => 'Käytetty tallennustila';

  @override
  String get exportBackup => 'Vie varmuuskopio';

  @override
  String get backupSavedTitle => 'Varmuuskopio tallennettu';

  @override
  String backupSavedMessage(Object path) {
    return 'Tallennettu: $path';
  }

  @override
  String get backupFailedMessage =>
      'Varmuuskopiota ei voitu kirjoittaa. Yritä uudelleen.';

  @override
  String get importBackup => 'Tuo varmuuskopio';

  @override
  String get importPreviewTitle => 'Tuo varmuuskopio';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Tässä varmuuskopiossa on $lists listaa ja $items kohdetta.\n$newLists listaa on uusia ja $replacedLists on jo olemassa.\n$newItems kohdetta on uusia ja $replacedItems on jo olemassa.';
  }

  @override
  String get importReplaceHint =>
      'Korvaaminen poistaa kaikki nykyiset listat. Ensin tallennetaan varmuuskopio.';

  @override
  String get importMerge => 'Yhdistä';

  @override
  String get importReplace => 'Korvaa kaikki';

  @override
  String get importCompleteTitle => 'Tuonti valmis';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Tuotiin $lists listaa ja $items kohdetta.';
  }

  @override
  String get importFailedTitle => 'Tuonti epäonnistui';

  @override
  String get importFailedMessage =>
      'Varmuuskopiota ei voitu tuoda. Luettelojasi ei muutettu. Yritä uudelleen.';

  @override
  String get importRestoreFailedMessage =>
      'Tuonti epäonnistui, eikä aiempia luetteloita voitu palauttaa. Tuo varmuuskopio, jonka Pandoo tallensi ennen tätä tuontia.';

  @override
  String get exportCalendar => 'Vie kalenteri';

  @override
  String get exportCsv => 'Vie CSV';

  @override
  String get csvFailedMessage =>
      'Tiedostoa ei voitu kirjoittaa. Yritä uudelleen.';

  @override
  String get csvShareFailedMessage =>
      'Tiedoston jakaminen ei onnistunut. Yritä uudelleen.';

  @override
  String get encryptExport => 'Salaa varmuuskopio';

  @override
  String get encryptExportWarning =>
      'Kadonnutta salasanaa ei voi palauttaa. Jos unohdat sen, varmuuskopiota ei voi avata.';

  @override
  String get passphrase => 'Salasana';

  @override
  String get confirmPassphrase => 'Vahvista salasana';

  @override
  String get passphraseMismatch => 'Salasanat eivät täsmää.';

  @override
  String get archive => 'Arkisto';

  @override
  String get archiveEmpty => 'Ei arkistoituja kohteita';

  @override
  String get allArchivedTitle => 'Kaikki kohteet on arkistoitu';

  @override
  String get restore => 'Palauta';

  @override
  String get permanentDelete => 'Poista pysyvästi';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Poistetaanko \"$listTitle\" pysyvästi? Tätä ei voi kumota.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed/$total valmiina';
  }

  @override
  String get onboardingTitle1 => 'Tervetuloa Pandooseen';

  @override
  String get onboardingBody1 =>
      'Ilmainen ja yksityinen tehtävälistasovellus. Ei tiliä eikä pilveä.';

  @override
  String get onboardingTitle2 => 'Listasi pysyvät tässä laitteessa';

  @override
  String get onboardingBody2 =>
      'Kaikki tallennetaan paikallisesti. Vie varmuuskopio milloin haluat.';

  @override
  String get onboardingTitle3 => 'Löydä asiat nopeasti';

  @override
  String get onboardingBody3 =>
      'Järjestä listoilla ja tunnisteilla. Kiinnitä lista, jotta se pysyy ylhäällä.';

  @override
  String get onboardingNext => 'Seuraava';

  @override
  String get onboardingStart => 'Aloita';

  @override
  String get onboardingSample => 'Aloita esimerkkilistalla';

  @override
  String get onboardingSkip => 'Ohita';

  @override
  String get onboardingSwipeHint => 'Pyyhkäise nähdäksesi lisää';

  @override
  String get sampleListName => 'Ruokaostokset';

  @override
  String get sampleItemMilk => 'Maito';

  @override
  String get sampleItemEggs => 'Munat';

  @override
  String get sampleItemBread => 'Leipä';

  @override
  String get sampleListAdded => 'Esimerkkilista lisätty';

  @override
  String get emptyHomeTitle => 'Ei vielä listoja';

  @override
  String get emptyHomeBody => 'Aloita luomalla lista.';

  @override
  String get emptyHomeCta => 'Luo lista';

  @override
  String get emptyListTitle => 'Täällä ei ole vielä mitään';

  @override
  String get emptyListCta => 'Lisää kohde';

  @override
  String get noResultsTitle => 'Ei tuloksia';

  @override
  String noResultsMessage(Object query) {
    return 'Yksikään kohde ei vastaa hakua \"$query\"';
  }

  @override
  String get clearSearch => 'Tyhjennä haku';

  @override
  String get dueDate => 'Eräpäivä';

  @override
  String get dueTime => 'Eräpäivän kellonaika';

  @override
  String get clearDueDate => 'Poista eräpäivä';

  @override
  String get sortByDueDate => 'Lajittele eräpäivän mukaan';

  @override
  String get showArchived => 'Näytä arkistoidut';

  @override
  String get accentGreen => 'Vihreä';

  @override
  String get accentBlue => 'Sininen';

  @override
  String get accentPurple => 'Violetti';

  @override
  String get accentOrange => 'Oranssi';

  @override
  String get priority => 'Prioriteetti';

  @override
  String get priorityNone => 'Ei mitään';

  @override
  String get priorityLow => 'Matala';

  @override
  String get priorityMedium => 'Keskitaso';

  @override
  String get priorityHigh => 'Korkea';

  @override
  String get sortByPriority => 'Järjestä prioriteetin mukaan';

  @override
  String get note => 'Muistiinpano';

  @override
  String get searchIncludeNotes => 'Hae muistiinpanoista';

  @override
  String get dragToReorder => 'Järjestä uudelleen vetämällä';

  @override
  String get tags => 'Tunnisteet';

  @override
  String get addTagsHint => 'Lisää tunnisteet pilkuilla eroteltuina';

  @override
  String get noTagsYet => 'Ei vielä tunnisteita';

  @override
  String get notificationPermissionTitle => 'Ota eräpäivämuistutukset käyttöön';

  @override
  String get notificationPermissionMessage =>
      'Pandoo voi muistuttaa, kun kellonajan sisältävän kohteen aika koittaa. Muistutukset pysyvät tällä laitteella.';

  @override
  String get notificationPermissionAction => 'Ota ilmoitukset käyttöön';

  @override
  String get agendaTitle => 'Tänään ja tulevat';

  @override
  String get todayTab => 'Tänään';

  @override
  String get upcomingTab => 'Tulevat';

  @override
  String get nothingDueToday => 'Ei mitään tänään';

  @override
  String get noUpcomingItems => 'Ei tulevia kohteita';

  @override
  String get quickAddTitle => 'Pikalisäys';

  @override
  String get quickAddHint => 'Tehtävä, esim. huomenna klo 17';

  @override
  String get quickAddList => 'Lista';

  @override
  String get quickAddNoDate => 'Ei päivämäärää';

  @override
  String get quickAddSave => 'Lisää';

  @override
  String get customizeList => 'Mukauta luetteloa';

  @override
  String get listIcon => 'Kuvake';

  @override
  String get listColor => 'Väri';

  @override
  String get listDefault => 'Oletus';

  @override
  String get save => 'Tallenna';

  @override
  String get addSubtask => 'Lisää alitehtävä';

  @override
  String get completeSubtasksTitle => 'Merkitäänkö alitehtävät valmiiksi?';

  @override
  String get completeSubtasksAll => 'Merkitse alitehtävät valmiiksi';

  @override
  String get completeOnlyItem => 'Vain tämä kohde';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Myös $count alitehtävää poistetaan.',
      one: 'Myös 1 alitehtävä poistetaan.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Aloitusnäytön widget';

  @override
  String get widgetSourceLabel => 'Widget näyttää';

  @override
  String get widgetSourceHint =>
      'Widget päivittyy, kun Pandoo avataan tai listasi muuttuvat.';

  @override
  String get repeat => 'Toista';

  @override
  String get repeatEvery => 'Joka';

  @override
  String get repeatDaily => 'Päivittäin';

  @override
  String get repeatWeekly => 'Viikoittain';

  @override
  String get repeatMonthly => 'Kuukausittain';

  @override
  String get repeatYearly => 'Vuosittain';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Joka $count päivä',
      one: 'Joka päivä',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Joka $count viikko',
      one: 'Joka viikko',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Joka $count kuukausi',
      one: 'Joka kuukausi',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Joka $count vuosi',
      one: 'Joka vuosi',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Uutta';

  @override
  String get copyLink => 'Kopioi linkki';

  @override
  String get linkCopied => 'Linkki kopioitu';

  @override
  String get linkCopyFailed => 'Linkkiä ei voitu kopioida';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
