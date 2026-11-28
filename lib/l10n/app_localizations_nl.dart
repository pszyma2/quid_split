// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'QuidSplit';

  @override
  String get aboutStudioTitle => 'Over PaG Studio';

  @override
  String get aboutCouldNotOpenLink => 'Kan link niet openen';

  @override
  String get aboutViewOnAppStore => 'Bekijk in de App Store';

  @override
  String get aboutGetItOnGooglePlay => 'Download op Google Play';

  @override
  String get aboutStudioSubtitle => 'Onafhankelijke mobiele & webstudio · VK';

  @override
  String get aboutStudioDescription =>
      'PaG Studio bouwt praktische, privacyvriendelijke apps om het dagelijks leven makkelijker te maken. Geen rommel, geen onnodige accounts — alleen betrouwbare tools met zorg gemaakt.';

  @override
  String get aboutVisitWebsite => 'Bezoek pagstudio.app';

  @override
  String get aboutOurOtherApps => 'Onze andere apps';

  @override
  String get aboutVintageOrganizerSubtitle =>
      'Klassieke persoonlijke organizer & Notities';

  @override
  String get aboutVintageOrganizerDescription =>
      'Een tijdloze digitale organizer met adresboek, agenda en een uitgebreid notitieblok met OCR-scanner en boodschappenlijsten — gemaakt met klassiek vakmanschap.';

  @override
  String get aboutPantryMasterSubtitle =>
      'Slimme voorraadkast, boodschappen & ingrediëntenscanner';

  @override
  String get aboutPantryMasterDescription =>
      'Houd huiselijke voorraden bij, deel gezinsboodschappenlijsten live en scan barcodes of ingrediëntenlabels voor direct gezondheids- en veiligheidsinzicht.';

  @override
  String get commonCancel => 'Annuleren';

  @override
  String get commonDelete => 'Verwijderen';

  @override
  String get historyTitle => 'Rekeninggeschiedenis';

  @override
  String get historyLoginRequired => 'Log in om je geschiedenis te bekijken.';

  @override
  String get historyFilterAll => 'Alles';

  @override
  String get historyFilterQuickSplit => 'Snel splitsen';

  @override
  String get historyFilterGroupTrips => 'Groepsreizen';

  @override
  String get historyFilterTransfers => 'Overschrijvingen';

  @override
  String historyAllPaid(int paid, int total) {
    return 'Alles betaald ($paid/$total)';
  }

  @override
  String historyPartialPaid(int paid, int total, String amount) {
    return '$paid/$total betaald • nog $amount';
  }

  @override
  String historyQuickBillSplitSubtitle(String date) {
    return 'Snel splitsen • $date';
  }

  @override
  String get historyDefaultGroupTrip => 'Groepsreis';

  @override
  String get historyOpenTrip => 'Open reis';

  @override
  String get historySettled => 'Verrekend';

  @override
  String historyPendingCount(int count) {
    return '$count openstaand';
  }

  @override
  String historyGroupTripsSubtitle(String date) {
    return 'Groepsreizen • $date';
  }

  @override
  String historyProviderQrTransfer(String provider) {
    return '$provider QR-overschrijving';
  }

  @override
  String get historyDirectQrTransfer => 'Directe QR-overschrijving';

  @override
  String historyFreeBankTransferSubtitle(String date) {
    return 'Gratis bankoverschrijving • $date';
  }

  @override
  String get historyQrGenerated => 'QR gegenereerd';

  @override
  String historyDeleteGroupConfirm(String title) {
    return 'Hiermee verwijder je de verrekende groep «$title» en alle uitgaven definitief uit de geschiedenis en het archief. Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String historyDeleteQuickSplitConfirm(String title) {
    return '«$title» verwijderen uit je opgeslagen rekeningen en geschiedenis?';
  }

  @override
  String historyDeleteTransferConfirm(String title) {
    return '«$title» verwijderen uit je overschrijvingsgeschiedenis?';
  }

  @override
  String historyDeleteTitle(String title) {
    return '«$title» verwijderen?';
  }

  @override
  String get historyEntryDeleted => 'Item verwijderd uit geschiedenis.';

  @override
  String historyErrorDeleting(String error) {
    return 'Fout bij verwijderen: $error';
  }

  @override
  String get historyEmptyTitle => 'Nog niets hier.';

  @override
  String get historyEmptySubtitle =>
      'Opgeslagen snelle rekeningen, groepsreizen en QR-overschrijvingen verschijnen hier.';

  @override
  String get historyDeleteTooltip => 'Item verwijderen';

  @override
  String get lockSecuredConnection => 'Beveiligde verbinding';

  @override
  String get lockAuthenticating => 'Authenticeren...';

  @override
  String get lockLocalizedReason =>
      'Authenticeer om toegang te krijgen tot QuidSplit';

  @override
  String get lockAuthError => 'Authenticatiefout. Probeer opnieuw.';

  @override
  String get lockAuthFailed => 'Authenticatie mislukt. Probeer opnieuw.';

  @override
  String get lockTitle => 'QuidSplit vergrendeld';

  @override
  String get lockUnlockButton => 'Ontgrendelen';

  @override
  String get commonRemove => 'Verwijderen';

  @override
  String commonError(String error) {
    return 'Fout: $error';
  }

  @override
  String bankTitle(String regionCode) {
    return 'Bankgegevens ($regionCode)';
  }

  @override
  String get bankSafeTitle => '100% veilig en vertrouwd';

  @override
  String get bankSafeDescription =>
      'QuidSplit komt nooit aan je geld. Je gegevens worden alleen getoond aan leden van je groepen zodat ze je betaalgegevens kunnen kopiëren of je QR-code kunnen scannen.';

  @override
  String bankYourDetailsTitle(String flag, String regionCode) {
    return 'Jouw ontvangstgegevens ($flag $regionCode)';
  }

  @override
  String get bankEditButton => 'Bewerken / Betaallink toevoegen';

  @override
  String get bankRemoveButton => 'Betaalgegevens verwijderen';

  @override
  String get bankInstantLinkTitle => 'Directe betaallink voor QR (Optioneel)';

  @override
  String get bankInstantLinkSubtitle =>
      'Kies je aanbieder en plak je betaallink om een scanbare QR-code te genereren.';

  @override
  String bankProviderLinkLabel(String provider) {
    return '$provider-betaallink';
  }

  @override
  String get bankSaveButton => 'Gegevens veilig opslaan';

  @override
  String bankInvalidProviderLink(String provider) {
    return 'Voer een geldige $provider-link in.';
  }

  @override
  String get bankEnterUkOrLink =>
      'Voer je Britse bankgegevens of een betaallink in om op te slaan.';

  @override
  String get bankSortCodeLengthError => 'Sort Code moet 6 cijfers bevatten.';

  @override
  String get bankAccountNumberLengthError =>
      'Rekeningnummer moet 8 cijfers bevatten.';

  @override
  String get bankEnterPlOrLink =>
      'Voer je BLIK-telefoonnummer, rekeningnummer of betaallink in.';

  @override
  String get bankBlikLengthError =>
      'BLIK-telefoonnummer moet 9 cijfers bevatten (bijv. 600123456).';

  @override
  String get bankNrbLengthError =>
      'Pools rekeningnummer (NRB) moet 26 cijfers bevatten.';

  @override
  String get bankEnterEuOrLink =>
      'Voer je IBAN of een betaallink in om op te slaan.';

  @override
  String get bankIbanInvalidError =>
      'Voer een geldige IBAN in (bijv. DE89370400440532013000).';

  @override
  String get bankDetailsSaved => 'Betaalgegevens veilig opgeslagen.';

  @override
  String bankErrorSaving(String error) {
    return 'Fout bij opslaan: $error';
  }

  @override
  String get bankRemoveDialogTitle => 'Betaalgegevens verwijderen?';

  @override
  String get bankRemoveDialogContent =>
      'Hiermee verwijder je je ontvangende bankgegevens en betaallink voor deze regio definitief uit de database. Je kunt ze op elk moment opnieuw toevoegen.';

  @override
  String get bankDetailsRemoved => 'Betaalgegevens verwijderd.';

  @override
  String get bankSummarySortCode => 'SORT CODE';

  @override
  String get bankSummaryAccountNumber => 'REKENINGNUMMER';

  @override
  String get bankSummaryBlikPhone => 'BLIK-TELEFOONNUMMER';

  @override
  String get bankSummaryNrb => 'REKENINGNUMMER (NRB)';

  @override
  String get bankSummaryAccountHolder => 'REKENINGHOUDER';

  @override
  String get bankSummaryIban => 'IBAN (SEPA)';

  @override
  String bankSummaryProviderLink(String provider) {
    return '$provider-BETAALLINK (QR)';
  }

  @override
  String get bankPlSectionTitle => 'BLIK & Poolse bankoverschrijving';

  @override
  String get bankBlikPhoneLabel => 'Telefoonnummer voor BLIK';

  @override
  String get bankNrbLabel => 'Rekeningnummer NRB (Optioneel)';

  @override
  String get bankNrbHint => '26 cijfers';

  @override
  String get bankEuSectionTitle => 'SEPA-bankoverschrijving (IBAN)';

  @override
  String get bankAccountHolderLabel => 'Naam rekeninghouder';

  @override
  String get bankAccountHolderHint => 'bijv. Jan de Vries';

  @override
  String get bankIbanLabel => 'IBAN';

  @override
  String get bankUkSectionTitle => 'Britse bankoverschrijving (Optioneel)';

  @override
  String get bankSortCodeLabel => 'Sort Code';

  @override
  String get bankAccountNumberLabel => 'Rekeningnummer';

  @override
  String get transferSessionRestart =>
      'Gebruikerssessie niet gevonden. Start de app opnieuw op.';

  @override
  String transferDbError(String error) {
    return 'Databaseverbindingsfout: $error';
  }

  @override
  String get transferSessionNotFound => 'Gebruikerssessie niet gevonden.';

  @override
  String get transferNoPaymentDetails =>
      'Geen betaalgegevens gevonden. Voeg je betaallink, BLIK-telefoon of IBAN toe via Profiel en instellingen -> Bankgegevens.';

  @override
  String get transferEnterAmount => 'Voer een bedrag in.';

  @override
  String get transferEnterValidAmount => 'Voer een geldig bedrag in.';

  @override
  String get transferNoDetailsSet => 'Geen betaalgegevens ingesteld';

  @override
  String transferActiveLinkProvider(String provider) {
    return 'Actieve link: $provider';
  }

  @override
  String get transferActivePaymentLink => 'Actieve betaallink';

  @override
  String get transferActiveSepaIban => 'Actieve SEPA IBAN (EPC QR)';

  @override
  String transferActiveBlik(String phone) {
    return 'Actieve BLIK: $phone';
  }

  @override
  String transferTitle(String regionCode) {
    return 'Overboeking naar vriend ($regionCode)';
  }

  @override
  String get transferHistoryButton => 'Geschiedenis';

  @override
  String get transferHeading => 'Gratis bankoverschrijving';

  @override
  String get transferSubheading =>
      'Directe overboeking via je opgeslagen betaalgegevens. Geen limieten, geen kosten.';

  @override
  String get transferUnlimited => 'Onbeperkt';

  @override
  String transferAmountLabel(String symbol) {
    return 'Bedrag ($symbol)';
  }

  @override
  String get transferGenerateQrButton => 'Gratis QR-code genereren';

  @override
  String get transferScanSepaQr => 'Scan met EU-bankapp (SEPA QR)';

  @override
  String get transferScanCamera => 'Scan met telefooncamera';

  @override
  String get transferBlikPhoneTitle => 'BLIK na telefon';

  @override
  String get transferBlikCopied => 'BLIK-telefoonnummer gekopieerd!';

  @override
  String get transferCopyPhone => 'Kopieer nummer';

  @override
  String get transferAmountCopied => 'Bedrag gekopieerd!';

  @override
  String get transferCopyAmount => 'Kopieer bedrag';

  @override
  String get transferZeroCommission => '0% provisie. Directe overboeking.';

  @override
  String transferCurrencyLabel(String currency) {
    return 'Valuta: $currency';
  }

  @override
  String get transferDoneReset => 'Klaar / Resetten';

  @override
  String get transferDeleteDialogTitle => 'Overschrijving verwijderen?';

  @override
  String get transferDeleteDialogContent =>
      'Deze QR-overschrijving uit je geschiedenis verwijderen?';

  @override
  String get transferHistoryTitle => 'Overschrijvingsgeschiedenis';

  @override
  String get transferHistoryLoginRequired =>
      'Log in om de overschrijvingsgeschiedenis te bekijken.';

  @override
  String get transferHistoryLoadError => 'Fout bij laden van overschrijvingen.';

  @override
  String get transferHistoryEmpty => 'Nog geen QR-overschrijvingen.';

  @override
  String get transferDeleteTooltip => 'Overschrijving verwijderen';

  @override
  String get commonUnknown => 'Onbekend';

  @override
  String get commonAdd => 'Toevoegen';

  @override
  String get commonSave => 'Opslaan';

  @override
  String get commonClose => 'Sluiten';

  @override
  String get commonShare => 'Delen';

  @override
  String get groupCurrencyGbp => 'Britse pond (£)';

  @override
  String get groupCurrencyPln => 'Poolse złoty (zł)';

  @override
  String get groupCurrencyEur => 'Euro (€)';

  @override
  String get groupTripCurrency => 'Reisvaluta';

  @override
  String groupErrorUpdatingCurrency(String error) {
    return 'Fout bij bijwerken van valuta: $error';
  }

  @override
  String groupPersonAdded(String name) {
    return '$name toegevoegd aan de groep!';
  }

  @override
  String groupErrorAddingPerson(String error) {
    return 'Fout bij toevoegen van persoon: $error';
  }

  @override
  String get groupAddPerson => 'Persoon toevoegen';

  @override
  String get groupAddPersonHint =>
      'Voeg iemand toe zonder de app. Je kunt later uitgaven aan diegene toewijzen.';

  @override
  String get groupFriendNameLabel => 'Naam (bijv. Anna)';

  @override
  String get groupAddNewExpense => 'Nieuwe uitgave toevoegen';

  @override
  String get groupExpenseWhatForHint => 'Waarvoor? (bijv. Pizza, Taxi)';

  @override
  String get groupWhoPaid => 'Wie heeft betaald?';

  @override
  String groupErrorAddingExpense(String error) {
    return 'Fout bij toevoegen van uitgave: $error';
  }

  @override
  String get groupEditDeleteExpense => 'Uitgave bewerken / verwijderen';

  @override
  String get groupExpenseWhatFor => 'Waarvoor?';

  @override
  String get groupExpenseDeleted => 'Uitgave succesvol verwijderd';

  @override
  String groupErrorDeletingExpense(String error) {
    return 'Fout bij verwijderen van uitgave: $error';
  }

  @override
  String get groupExpenseUpdated => 'Uitgave succesvol bijgewerkt';

  @override
  String groupErrorUpdatingExpense(String error) {
    return 'Fout bij bijwerken van uitgave: $error';
  }

  @override
  String get groupSettledSuccess => 'Groep succesvol verrekend!';

  @override
  String groupErrorSettling(String error) {
    return 'Fout bij verrekenen van groep: $error';
  }

  @override
  String get groupUserNoAccount => 'Deze gebruiker heeft geen account.';

  @override
  String groupNoBankDetails(String name) {
    return 'Geen bankgegevens opgeslagen voor $name.';
  }

  @override
  String groupShareSettlementHeader(String amount, String name) {
    return 'QuidSplit-verrekening: $amount aan $name.';
  }

  @override
  String groupSharePayOnline(String link) {
    return 'Online betalen: $link';
  }

  @override
  String groupShareBlik(String phone) {
    return 'BLIK na telefon: $phone';
  }

  @override
  String groupShareNrb(String nrb) {
    return 'NRB: $nrb';
  }

  @override
  String groupShareRecipient(String name) {
    return 'Ontvanger: $name';
  }

  @override
  String groupShareIban(String iban) {
    return 'IBAN: $iban';
  }

  @override
  String groupShareSortCode(String sortCode) {
    return 'Sort Code: $sortCode';
  }

  @override
  String groupShareAccount(String account) {
    return 'Rekening: $account';
  }

  @override
  String groupPayUser(String name) {
    return '$name betalen';
  }

  @override
  String get groupBlikHeading => 'BLIK NA TELEFON';

  @override
  String get groupBlikPhoneCopied => 'BLIK-nummer gekopieerd!';

  @override
  String get groupNrbCopied => 'NRB gekopieerd!';

  @override
  String get groupSepaEpcQrCode => 'SEPA EPC QR-code';

  @override
  String get groupIbanCopied => 'IBAN gekopieerd!';

  @override
  String get groupCopySortCode => 'Kopieer Sort Code';

  @override
  String get groupSortCodeCopied => 'Sort Code gekopieerd!';

  @override
  String get groupCopyAccountNumber => 'Kopieer rekeningnummer';

  @override
  String get groupAccountNumberCopied => 'Rekeningnummer gekopieerd!';

  @override
  String get groupCopyForWhatsapp => 'Kopieer voor WhatsApp / SMS';

  @override
  String get groupPaymentMessageCopied =>
      'Betaalbericht gekopieerd! Plak het in WhatsApp of SMS.';

  @override
  String groupSummaryHeadingName(String tripName) {
    return 'QuidSplit — $tripName';
  }

  @override
  String groupSummaryHeadingPin(String pin) {
    return 'QuidSplit — Reisoverzicht (PIN: $pin)';
  }

  @override
  String groupSummaryTotalSpent(String amount, String people) {
    return 'Totaal uitgegeven: $amount ($people)';
  }

  @override
  String groupSummaryPerPerson(String amount) {
    return 'Aandeel per persoon: $amount';
  }

  @override
  String get groupSummaryWhoPaid => 'Wie heeft betaald:';

  @override
  String get groupSummaryFinalSettlement => 'Eindafrekening:';

  @override
  String get groupSummaryEveryoneEven =>
      'Iedereen staat quitte — geen overschrijvingen nodig!';

  @override
  String get groupSummaryPaidSuffix => ' (Betaald)';

  @override
  String groupErrorSharingSummary(String error) {
    return 'Fout bij delen van overzicht: $error';
  }

  @override
  String get groupTotalSpentLabel => 'TOTAAL UITGEGEVEN';

  @override
  String groupExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uitgaven',
      one: '1 uitgave',
    );
    return '$_temp0';
  }

  @override
  String get groupPerPersonLabel => 'PER PERSOON';

  @override
  String groupPersonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personen',
      one: '1 persoon',
    );
    return '$_temp0';
  }

  @override
  String get groupWhoPaidWhat => 'Wie heeft wat betaald';

  @override
  String get groupFinalSettlement => 'Eindafrekening';

  @override
  String get groupSettledEven => 'Groep verrekend! Iedereen staat quitte.';

  @override
  String groupMustPay(String fromName, String toName) {
    return '$fromName moet betalen aan $toName';
  }

  @override
  String get groupPaymentDetailsTooltip => 'Betaalgegevens';

  @override
  String get groupAddExpense => 'Uitgave toevoegen';

  @override
  String get groupSettleUpButton => 'Groep verrekenen';

  @override
  String groupOnlyAdminCanSettle(String adminName) {
    return 'Alleen de groepsbeheerder ($adminName) kan deze reis verrekenen en sluiten.';
  }

  @override
  String get groupDashboardTitle => 'Groepsdashboard';

  @override
  String get groupErrorLoadingData => 'Fout bij laden van groepsgegevens.';

  @override
  String get groupNotFound => 'Groep niet gevonden.';

  @override
  String get groupPinLabel => 'Groeps-PIN';

  @override
  String groupAdminBadge(String adminName, String currencyCode) {
    return 'Beheerder: $adminName • $currencyCode';
  }

  @override
  String get groupSettledClosedBadge => 'VERREKEND & GESLOTEN';

  @override
  String get groupErrorLoadingExpenses => 'Fout bij laden van uitgaven.';

  @override
  String get groupNoExpensesYet => 'Nog geen uitgaven. Voeg de eerste toe!';

  @override
  String get groupCannotEditSettled =>
      'Uitgaven in een verrekende groep kunnen niet worden bewerkt.';

  @override
  String groupPaidByTapToEdit(String name) {
    return 'Betaald door: $name (Tik om te bewerken)';
  }

  @override
  String groupPaidBy(String name) {
    return 'Betaald door: $name';
  }

  @override
  String get gatewayEnterGroupName => 'Voer een naam in voor je groep.';

  @override
  String gatewayGroupCreated(String groupName) {
    return 'Groep «$groupName» succesvol aangemaakt!';
  }

  @override
  String get gatewayPinLengthError => 'PIN moet precies 6 tekens lang zijn.';

  @override
  String get gatewayJoinedSuccess => 'Succesvol lid geworden van de groep!';

  @override
  String get gatewayTitle => 'Groep instellen';

  @override
  String get gatewayStartNewGroup => 'Nieuwe groep starten';

  @override
  String get gatewayStartNewGroupSubtitle =>
      'Geef je reis of avondje uit een naam zodat je deze later makkelijk terugvindt.';

  @override
  String get gatewayGroupNameHint => 'bijv. Spanje 2026, Vrijdagavond...';

  @override
  String get gatewayCreateButton => 'Nieuwe groep aanmaken';

  @override
  String get gatewayOrDivider => 'OF';

  @override
  String get gatewayJoinExistingGroup => 'Deelnemen aan bestaande groep';

  @override
  String get gatewayJoinExistingSubtitle =>
      'Voer de 6-cijferige PIN in die de maker van de groep heeft gedeeld.';

  @override
  String get gatewayJoinButton => 'Deelnemen aan groep';

  @override
  String get homeSelectRegionCurrency => 'Regio en valuta kiezen';

  @override
  String get homeHeroTitle => 'Wat wil je vandaag doen?';

  @override
  String get homeHeroSubtitle =>
      'Kies hoe je rekeningen wilt splitsen of vandaag wilt verrekenen.';

  @override
  String get homeQuickSplitBadge => 'OCR • ITEM VOOR ITEM';

  @override
  String get homeQuickSplitTitle => 'Snel splitsen';

  @override
  String get homeQuickSplitSubtitle =>
      'Scan een bon, wijs gerechten en drankjes toe, voeg fooi toe en deel direct een QR-overzicht.';

  @override
  String get homeTransferBadge => '0% KOSTEN • ONBEPERKT';

  @override
  String get homeTransferTitle => 'Gratis bankoverschrijving';

  @override
  String get homeTransferSubtitle =>
      'Genereer direct een QR-code via Revolut, Starling, Monzo of PayPal.';

  @override
  String get homeGroupsBadge => 'GEDEELD • ONBEPERKT';

  @override
  String get homeGroupsTitle => 'Groepsreizen';

  @override
  String get homeGroupsSubtitle =>
      'Maak een groep aan of doe mee voor rondjes in het café, vakanties en gedeelde kosten.';

  @override
  String get homeHistoryBadge => 'ALLES OP ÉÉN PLEK';

  @override
  String get homeHistoryTitle => 'Rekeninggeschiedenis';

  @override
  String get homeHistorySubtitle =>
      'Bekijk al je opgeslagen rekeningen, groepsreizen en QR-overschrijvingen op één plek en zie wie betaald heeft.';

  @override
  String get homeFooterCredit => 'PaG Studio • Gemaakt in het VK 🇬🇧';

  @override
  String get homeHeaderTagline => 'SNEL & EENVOUDIG VERREKENEN';

  @override
  String get commonContinue => 'Doorgaan';

  @override
  String get commonApply => 'Toepassen';

  @override
  String get liveTableCurrency => 'Tafelvaluta';

  @override
  String liveErrorUpdatingCurrency(String error) {
    return 'Kon valuta niet bijwerken: $error';
  }

  @override
  String liveShareHeader(String title, String code) {
    return 'QuidSplit Live — $title (Code: $code)';
  }

  @override
  String liveShareTransfer(String from, String to, String amount) {
    return 'Overschrijving: $from is $amount verschuldigd aan $to';
  }

  @override
  String liveShareItemsBreakdown(String name) {
    return 'Itemoverzicht voor $name:';
  }

  @override
  String liveShareTipShare(String amount) {
    return '- Aandeel fooi / servicekosten: $amount';
  }

  @override
  String liveSharePaidOutOfPocket(String amount) {
    return '- Uit eigen zak betaald: $amount';
  }

  @override
  String get liveShareWhoOwesWhom => 'Wie is wie verschuldigd:';

  @override
  String get liveSharePaidVsShare => 'Betaald vs. Aandeel:';

  @override
  String liveSharePersonPaidVsShare(String person, String paid, String share) {
    return '- $person: Betaald $paid | Aandeel $share';
  }

  @override
  String liveSharePayHostOnline(String hostName, String link) {
    return 'Betaal $hostName online: $link';
  }

  @override
  String get liveSepaBankTransferQr => 'SEPA-bankoverschrijving QR (EPC)';

  @override
  String get liveAddOneItemBeforeSave =>
      'Voeg minimaal één item toe voordat je de rekening opslaat.';

  @override
  String liveSavedToSavedBills(String title) {
    return '«$title» opgeslagen in Opgeslagen rekeningen!';
  }

  @override
  String liveUpdatedInSavedBills(String title) {
    return '«$title» bijgewerkt in Opgeslagen rekeningen!';
  }

  @override
  String liveErrorSavingBill(String error) {
    return 'Kon rekening niet opslaan: $error';
  }

  @override
  String liveInviteShareText(String title, String code) {
    return 'Doe mee met onze live rekening «$title» op QuidSplit!\nTafelcode: $code';
  }

  @override
  String liveTableCodeTitle(String code) {
    return 'Tafelcode: $code';
  }

  @override
  String get liveInviteDescription =>
      'Vrienden kunnen deze code in QuidSplit invoeren om live hun eigen items aan te tikken.';

  @override
  String get liveShareTableCode => 'Deel tafelcode';

  @override
  String get liveCopyCode => 'Kopieer code';

  @override
  String get liveTableCodeCopied => 'Tafelcode gekopieerd!';

  @override
  String liveSettlementAndPay(String hostName) {
    return 'Verrekenen & $hostName betalen';
  }

  @override
  String get liveScanQrPaymentLink => 'Scan QR-code om betaallink te openen';

  @override
  String get livePaidVsShareSummary => 'Samenvatting: Betaald vs. Aandeel';

  @override
  String livePaidAndShareRow(String paid, String share) {
    return 'Betaald $paid • Aandeel $share';
  }

  @override
  String get liveShareSettlementDetails => 'Deel verrekening & gegevens';

  @override
  String get liveCopySettlementText => 'Kopieer verrekeningstekst';

  @override
  String get liveSettlementCopied => 'Verrekening gekopieerd!';

  @override
  String get liveWhoPaidReceiptTitle => 'Wie heeft deze bon betaald?';

  @override
  String get liveWhoPaidReceiptSubtitle =>
      'Selecteer wie deze ronde / bon heeft betaald zodat verrekeningen automatisch berekenen:';

  @override
  String get liveOrTypeAnotherName => 'Of typ een andere naam';

  @override
  String get liveScanNoItemsError =>
      'Kon items niet duidelijk lezen. Probeer beter licht of voeg ze handmatig toe.';

  @override
  String liveScanAddedItems(int count, String payer) {
    return '$count item(s) toegevoegd, betaald door $payer!';
  }

  @override
  String liveErrorScanningReceipt(String error) {
    return 'Fout bij scannen van bon: $error';
  }

  @override
  String get liveAddReceipt => 'Bon toevoegen';

  @override
  String get liveTakePhoto => 'Maak een foto';

  @override
  String get liveTakePhotoSubtitle =>
      'Scan een rondje in het café of restaurantbon';

  @override
  String get liveChooseGallery => 'Kies uit galerij';

  @override
  String get liveChooseGallerySubtitle => 'Kies een bestaande foto van een bon';

  @override
  String get liveScanTip =>
      'Tip: Controleer gescande items altijd met het totaal op de bon — vouwen, schittering of vage druk kunnen een cijfer mislezen. Tik op een item om te bewerken.';

  @override
  String get liveAddRoundItem => 'Ronde / item toevoegen';

  @override
  String get liveEditItem => 'Item bewerken';

  @override
  String get liveItemRoundHint => 'Item / Ronde (bijv. 3 biertjes, Eend)';

  @override
  String livePriceDiscountHint(String symbol) {
    return 'Prijs ($symbol) — gebruik min voor korting';
  }

  @override
  String get livePaidByLabel => 'Betaald door:';

  @override
  String liveErrorDeletingItem(String error) {
    return 'Fout bij verwijderen van item: $error';
  }

  @override
  String liveRoundReceiptLabel(int count) {
    return 'Ronde / Bon $count';
  }

  @override
  String liveErrorSavingItem(String error) {
    return 'Fout bij opslaan van item: $error';
  }

  @override
  String get liveCustomTipTitle => 'Aangepaste fooi / servicekosten';

  @override
  String liveErrorUpdatingTip(String error) {
    return 'Fout bij bijwerken van fooi: $error';
  }

  @override
  String liveBreakdownFor(String name) {
    return 'Overzicht voor $name';
  }

  @override
  String get liveTipServiceCharge => 'Fooi / Servicekosten';

  @override
  String get liveAlreadyPaidOutOfPocket => 'Al uit eigen zak betaald';

  @override
  String get liveScanQrPayOnline => 'Scan QR om online te betalen';

  @override
  String get liveShareSettlementBreakdown => 'Deel verrekening & overzicht';

  @override
  String get liveCopyText => 'Kopieer tekst';

  @override
  String get liveCloseTableTitle => 'Live tafel sluiten?';

  @override
  String get liveCloseTableContent =>
      'Sluiten vergrendelt de rekening zodat niemand items meer kan wijzigen. Iedereen kan de eindafrekening nog steeds bekijken.';

  @override
  String liveErrorClosingSession(String error) {
    return 'Fout bij sluiten van sessie: $error';
  }

  @override
  String get liveCloseSessionButton => 'Sessie sluiten';

  @override
  String get liveTableSplitTitle => 'Live tafelsplitsing';

  @override
  String get liveSessionNotFound =>
      'Deze live tafelsessie is niet gevonden of verlopen.';

  @override
  String get liveCloseSessionTooltip => 'Sluit live sessie';

  @override
  String get liveSessionClosed => 'Sessie gesloten';

  @override
  String liveSyncActive(String name) {
    return 'Live sync actief • Jij bent $name';
  }

  @override
  String get liveHostModeSubtitle =>
      'Hostmodus • Scan bonnen, voeg rondes toe, bewerk items & vink betalingen af';

  @override
  String get liveGuestModeSubtitle =>
      'Gastmodus • Tik op je items of voeg een betaalde ronde toe';

  @override
  String get liveShareCodePrompt =>
      'Deel deze code zodat anderen kunnen meedoen:';

  @override
  String get liveAddItem => 'Item toevoegen';

  @override
  String liveUnassignedWarning(String amount) {
    return 'Niet-toegewezen items: $amount — tik op namen onder elk item.';
  }

  @override
  String get liveEmptyTableHint =>
      'De tafel is open! Voeg een rondje toe of scan een bon wanneer je klaar bent.';

  @override
  String liveItemReceiptPaidBy(String receiptLabel, String payer) {
    return '$receiptLabel • Betaald door $payer';
  }

  @override
  String liveErrorUpdatingItem(String error) {
    return 'Fout bij bijwerken van item: $error';
  }

  @override
  String get liveServiceChargeTip => 'Servicekosten / Fooi';

  @override
  String liveCustomCurrency(String symbol) {
    return 'Anders ($symbol)';
  }

  @override
  String get liveSettlementsTitle => 'Live verrekeningen';

  @override
  String liveTotalLabel(String amount) {
    return 'Totaal: $amount';
  }

  @override
  String get liveAllSquare =>
      'Alles gelijk! Wijs hierboven items toe om te zien wie wie moet betalen.';

  @override
  String liveTransferOwes(String from, String to) {
    return '$from is verschuldigd aan $to';
  }

  @override
  String get liveSettledTapDetails => 'Verrekend • Tik voor details';

  @override
  String get liveTapForBreakdown => 'Tik voor overzicht, QR & delen';

  @override
  String liveErrorUpdatingSettlement(String error) {
    return 'Fout bij bijwerken van verrekening: $error';
  }

  @override
  String get livePaidVsShareBreakdown => 'Overzicht: Betaald vs. Aandeel';

  @override
  String get liveShowPaymentQrButton => 'Toon betaal-QR, samenvatting & delen';

  @override
  String get liveSaveToSavedBills => 'Opslaan in Opgeslagen rekeningen';

  @override
  String get liveUpdateSavedBill => 'Opgeslagen rekening bijwerken';

  @override
  String get liveScanningReceipt => 'Bon scannen...';

  @override
  String get myGroupsTitle => 'Mijn groepsreizen';

  @override
  String get myGroupsArchiveButton => 'Archief';

  @override
  String get myGroupsNewJoinButton => 'Nieuw / Deelnemen';

  @override
  String get myGroupsArchivedTitle => 'Gearchiveerde reizen';

  @override
  String myGroupsRenamedSuccess(String name) {
    return 'Groep hernoemd naar «$name».';
  }

  @override
  String myGroupsErrorRenaming(String error) {
    return 'Fout bij hernoemen van groep: $error';
  }

  @override
  String get myGroupsDeleteConfirmContent =>
      'Hiermee verwijder je deze gesloten reis en alle uitgaven definitief uit het archief. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get myGroupsDeletedSuccess => 'Reis verwijderd uit archief.';

  @override
  String myGroupsErrorDeleting(String error) {
    return 'Fout bij verwijderen van reis: $error';
  }

  @override
  String get myGroupsErrorLoading => 'Fout bij laden van groepen';

  @override
  String get myGroupsArchiveEmpty => 'Het archief is leeg.';

  @override
  String get myGroupsNoActiveTrips => 'Geen actieve reizen.';

  @override
  String get myGroupsUnknownTrip => 'Onbekende reis';

  @override
  String myGroupsPinLabel(String pin) {
    return 'PIN: $pin';
  }

  @override
  String get myGroupsRenameTitle => 'Groep hernoemen';

  @override
  String get myGroupsDeleteTooltip => 'Groep verwijderen';

  @override
  String get myGroupsRenameHint => 'Voer nieuwe groepsnaam in';

  @override
  String get profileUnknownUser => 'Onbekende gebruiker';

  @override
  String get profileKeyNotFound => 'FOUT: Sleutel niet gevonden';

  @override
  String get profileDbReset => 'Database gereset (Log uit)';

  @override
  String get profileErrorLoading => 'Fout bij laden van profiel';

  @override
  String profileCopiedToClipboard(String type) {
    return '$type gekopieerd naar klembord';
  }

  @override
  String get profileDeleteAccountTitle => 'Account verwijderen?';

  @override
  String get profileDeleteAccountContent =>
      'Hiermee verwijder je je gebruikersprofiel definitief en word je uit alle actieve reizen verwijderd. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get profileDeletePermanently => 'Definitief verwijderen';

  @override
  String get profileTitle => 'Profiel en instellingen';

  @override
  String get profileDisplayName => 'Weergavenaam';

  @override
  String get profileRecoveryKey => 'Herstelsleutel';

  @override
  String get profileRecoveryKeyHint =>
      'Bewaar deze sleutel veilig. Je hebt hem nodig om je account te herstellen als je van telefoon wisselt.';

  @override
  String get profileRegionCurrency => 'Regio en valuta';

  @override
  String get profileBankDetails => 'Bankgegevens';

  @override
  String get profileBankDetailsSubtitle =>
      'Beheer rekening om geld te ontvangen';

  @override
  String get profileTermsTitle => 'Voorwaarden & Disclaimer';

  @override
  String get profileTermsSubtitle => 'Hoe QuidSplit werkt & betalingsregels';

  @override
  String get profileAboutStudioSubtitle => 'Ons verhaal, website & andere apps';

  @override
  String get profileLogOut => 'Uitloggen';

  @override
  String get profileDeleteAccount => 'Account verwijderen';

  @override
  String quickSplitDefaultBillTitle(String date) {
    return 'Rekening - $date';
  }

  @override
  String get quickSplitStartLiveTitle => 'Live tafel starten';

  @override
  String get quickSplitGoLive => 'Live gaan';

  @override
  String get quickSplitDefaultHost => 'Host';

  @override
  String get quickSplitReceiptOne => 'Bon 1';

  @override
  String quickSplitErrorStartingLive(String error) {
    return 'Kon live tafel niet starten: $error';
  }

  @override
  String get quickSplitJoinLiveTitle => 'Deelnemen aan live tafel';

  @override
  String get quickSplitTableCodeLabel => '6-cijferige tafelcode';

  @override
  String get quickSplitTableCodeHint => 'bijv. X7K9P2';

  @override
  String get quickSplitScanQr => 'Scan QR';

  @override
  String get quickSplitYourNameLabel => 'Jouw naam';

  @override
  String get quickSplitYourNameHint => 'bijv. Anna, Mark';

  @override
  String get quickSplitEnterCodeAndName => 'Voer de tafelcode en je naam in.';

  @override
  String get quickSplitJoinButton => 'Deelnemen';

  @override
  String get quickSplitSaveBill => 'Rekening opslaan';

  @override
  String quickSplitSavedSuccess(String title) {
    return '«$title» opgeslagen! Volg betalingen in Opgeslagen rekeningen.';
  }

  @override
  String quickSplitErrorSavingBill(String error) {
    return 'Fout bij opslaan van rekening: $error';
  }

  @override
  String get quickSplitUpdatedSuccess => 'Opgeslagen rekening bijgewerkt!';

  @override
  String quickSplitErrorUpdatingBill(String error) {
    return 'Fout bij bijwerken van rekening: $error';
  }

  @override
  String get quickSplitRenameSavedBill => 'Opgeslagen rekening hernoemen';

  @override
  String quickSplitRenamedSuccess(String title) {
    return 'Hernoemd naar «$title».';
  }

  @override
  String quickSplitErrorRenamingBill(String error) {
    return 'Fout bij hernoemen: $error';
  }

  @override
  String quickSplitErrorUpdatingPayment(String error) {
    return 'Fout bij bijwerken van betalingsstatus: $error';
  }

  @override
  String get quickSplitStartNewBillTitle => 'Nieuwe rekening starten?';

  @override
  String get quickSplitClearBillTitle => 'Huidige rekening wissen?';

  @override
  String quickSplitStartNewBillContent(String title) {
    return 'Dit maakt het scherm leeg voor een nieuwe rekening. Je opgeslagen rekening «$title» blijft veilig in Opgeslagen rekeningen.';
  }

  @override
  String get quickSplitClearBillContent =>
      'Dit verwijdert alle items en reset de rekening.';

  @override
  String get quickSplitNewBillButton => 'Nieuwe rekening';

  @override
  String get quickSplitClearButton => 'Wissen';

  @override
  String get quickSplitNewReceiptScanned => 'Nieuwe bon gescand';

  @override
  String quickSplitFoundItemsPrompt(int count) {
    return '$count item(s) gevonden. Wil je de huidige rekening vervangen of deze items toevoegen?';
  }

  @override
  String get quickSplitAddToCurrent => 'Toevoegen aan huidige';

  @override
  String get quickSplitReplaceBill => 'Rekening vervangen';

  @override
  String quickSplitScannedItemsSuccess(int count) {
    return '$count item(s) gescand! Tik op namen onder elk item om toe te wijzen.';
  }

  @override
  String get quickSplitScanReceipt => 'Bon scannen';

  @override
  String get quickSplitTakePhotoSubtitle =>
      'Gebruik camera om papieren bon te scannen';

  @override
  String get quickSplitFriendNameHint => 'Naam (bijv. Anna, Mark)';

  @override
  String quickSplitAlreadyAtTable(String name) {
    return '$name zit al aan tafel.';
  }

  @override
  String get quickSplitItemNameHint => 'Itemnaam (bijv. Pizza Margherita)';

  @override
  String quickSplitShareHeadingNamed(String title, String person) {
    return 'QuidSplit ($title) — Overzicht voor $person:';
  }

  @override
  String quickSplitShareHeadingDefault(String person) {
    return 'QuidSplit-rekeningoverzicht voor $person:';
  }

  @override
  String quickSplitSplitWays(int count) {
    return ' (gedeeld door $count)';
  }

  @override
  String quickSplitShareTipLine(String amount) {
    return '- Servicekosten / Fooi: $amount';
  }

  @override
  String quickSplitTotalToPay(String name, String amount) {
    return 'Totaal te betalen aan $name: $amount';
  }

  @override
  String quickSplitPersonShareTitle(String person) {
    return 'Aandeel van $person';
  }

  @override
  String get quickSplitShareBreakdownWhatsapp =>
      'Deel overzicht (WhatsApp / SMS)';

  @override
  String get quickSplitBreakdownCopied => 'Overzicht gekopieerd!';

  @override
  String get quickSplitSavedButton => 'Opgeslagen';

  @override
  String get quickSplitStartNewBillTooltip => 'Nieuwe rekening starten';

  @override
  String get quickSplitClearBillTooltip => 'Rekening wissen';

  @override
  String get quickSplitSavedBillFallback => 'Opgeslagen rekening';

  @override
  String get quickSplitUnsavedEdits =>
      'Niet-opgeslagen wijzigingen — tik hieronder op «Wijzigingen opslaan»';

  @override
  String get quickSplitSyncedLive =>
      'Gesynchroniseerd met live tafel • Betalingen updaten live';

  @override
  String get quickSplitSavedInHistory =>
      'Opgeslagen in geschiedenis • Betaalvinkjes synchroniseren automatisch';

  @override
  String get quickSplitJoinLive => 'Deelnemen Live';

  @override
  String get quickSplitPeopleAtTable => 'Mensen aan tafel';

  @override
  String get quickSplitUnassignedTip =>
      'Tip: Controleer gescande items altijd met het totaal op de bon — vouwen, schittering of vage druk kunnen een cijfer mislezen.';

  @override
  String get quickSplitEmptyHint =>
      'Scan een papieren bon, voeg items handmatig toe of tik op Live gaan om direct een gedeelde tafel te openen.';

  @override
  String get quickSplitSummaryTitle => 'Splitsingsoverzicht';

  @override
  String get quickSplitPaidTapBreakdown => 'Betaald • Tik voor overzicht';

  @override
  String get quickSplitTapQrWhatsapp => 'Tik voor QR & WhatsApp-overzicht';

  @override
  String get quickSplitNothingAssigned => 'Nog niets toegewezen';

  @override
  String get quickSplitSaveChanges => 'Wijzigingen opslaan';

  @override
  String get quickSplitSupportTitle => 'Scheelt dit rekenwerk in het café?';

  @override
  String get quickSplitSupportSubtitle =>
      'Houd QuidSplit reclamevrij — trakteer de maker op een biertje';

  @override
  String get quickSplitScanTableQrTitle => 'Scan tafel-QR';

  @override
  String get quickSplitScanTableQrHint =>
      'Richt je camera op de QuidSplit-tafel-QR-code van de host.';

  @override
  String get quickSplitBillNameHint =>
      'Rekeningnaam (bijv. Diner, Vrijdagavond)';

  @override
  String get savedBillsDeleteConfirmContent =>
      'Hiermee verwijder je deze opgeslagen rekening definitief uit je geschiedenis. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get savedBillsDeletedSuccess => 'Opgeslagen rekening verwijderd.';

  @override
  String savedBillsErrorDeleting(String error) {
    return 'Fout bij verwijderen van rekening: $error';
  }

  @override
  String get savedBillsNoFriendsAssigned => 'Geen vrienden toegewezen';

  @override
  String savedBillsAllSettled(int paid, int total) {
    return 'Alles verrekend ($paid/$total)';
  }

  @override
  String get savedBillsTitle => 'Opgeslagen rekeningen';

  @override
  String savedBillsErrorLoading(String error) {
    return 'Fout bij laden van opgeslagen rekeningen: $error';
  }

  @override
  String get savedBillsEmptyTitle => 'Nog geen opgeslagen rekeningen.';

  @override
  String get savedBillsEmptySubtitle =>
      'Splits een bon en tik op «Rekening opslaan» om bij te houden wie al betaald heeft.';

  @override
  String savedBillsMeta(String date, int items, int people) {
    return '$date • $items it. • $people pers.';
  }

  @override
  String get savedBillsDeleteTooltip => 'Opgeslagen rekening verwijderen';

  @override
  String get supportTipCoffeeTitle => 'Trakteer op een koffie';

  @override
  String get supportTipCoffeeSubtitle =>
      'Brandstof voor een late programmeersessie';

  @override
  String get supportTipPintTitle => 'Trakteer op een Britse pint';

  @override
  String get supportTipPintSubtitle => 'Proost van PaG Studio!';

  @override
  String get supportTipMealTitle => 'Trakteer op een maaltijd';

  @override
  String get supportTipMealSubtitle =>
      'Houd servers en updates sterk draaiende';

  @override
  String get supportPurchaseError => 'Aankoop kon niet worden voltooid.';

  @override
  String get supportStoreNotReady =>
      'Fooien in de store worden momenteel ingericht. Bedankt dat je ons wilt steunen!';

  @override
  String get supportCheckoutError => 'Kan het afrekenen nu niet starten.';

  @override
  String get supportThankYouTitle => 'Bedankt!';

  @override
  String get supportThankYouMessage =>
      'Jouw steun betekent ontzettend veel voor een onafhankelijke ontwikkelaar en helpt QuidSplit volledig gratis en reclamevrij te houden voor iedereen.';

  @override
  String get supportYouAreWelcome => 'Graag gedaan!';

  @override
  String get supportTitle => 'Steun QuidSplit';

  @override
  String get supportNoAdsTitle => 'Geen advertenties. Geen abonnementen.';

  @override
  String get supportParagraph1 =>
      'QuidSplit is gebouwd door een onafhankelijke ontwikkelaar met één simpele belofte: geen opdringerige advertenties, geen verplichte accounts en geen betaalmuren als je gewoon een rekening wilt splitsen met vrienden.';

  @override
  String get supportParagraph2 =>
      'We kunnen de app volledig reclamevrij houden dankzij vrijwillige fooien van gebruikers zoals jij. Als QuidSplit je vandaag tijd heeft bespaard, kun je de maker hieronder trakteren op een koffie, pint of maaltijd.';

  @override
  String get supportChooseTip => 'Kies een fooi';

  @override
  String get supportDisclaimer =>
      'Dit is een 100% vrijwillige eenmalige fooi die veilig via je app-store-account wordt verwerkt. Het ontgrendelt geen extra functies en start geen abonnement.';

  @override
  String termsErrorSaving(String error) {
    return 'Fout bij opslaan van akkoord: $error';
  }

  @override
  String get termsCardDisclaimerTitle => 'Gebruiksvoorwaarden & Disclaimer';

  @override
  String get termsCardDisclaimerBody =>
      'QuidSplit (van PaG Studio) is uitsluitend een rekenhulp voor het splitsen van rekeningen en een QR-/linkgenerator. Wij zijn geen bank of betaalinstelling en houden, ontvangen of verwerken nooit rechtstreeks jouw geld.';

  @override
  String get termsCard1Title => '1. Snel splitsen (OCR & gespecificeerd)';

  @override
  String get termsCard1Body =>
      'Scan papieren bonnen of voer items handmatig in, wijs gerechten en drankjes toe aan mensen aan tafel en bereken evenredige servicekosten of fooi. Tekstherkenning draait lokaal op je apparaat en betalingen vinden plaats buiten QuidSplit via je eigen bankapp of betaallink.';

  @override
  String get termsCard2Title => '2. Gratis bankoverschrijving (QR / Link)';

  @override
  String get termsCard2Body =>
      'QuidSplit genereert een QR-code of betaallink voor directe overboekingen zonder bedrag- of gebruikslimieten. Hiervoor heb je een account bij Revolut, Monzo, Starling Bank of PayPal nodig, omdat die aanbieders de daadwerkelijke overboeking buiten onze app uitvoeren.';

  @override
  String get termsCard3Title => '3. Groepsreizen & Bankgegevens';

  @override
  String get termsCard3Body =>
      'Groepsreizen houdt gedeelde uitgaven bij en berekent wie wie moet betalen. Definitieve verrekeningen vinden plaats buiten QuidSplit — via Revolut, Monzo, Starling Bank, PayPal of een gewone overschrijving in je eigen bankapp. Om gewone overschrijvingen te vergemakkelijken kan de app de rekeninggegevens van de ontvanger tonen (alleen als deze ze in zijn profiel heeft opgeslagen).';

  @override
  String termsVersionFooter(String version) {
    return 'Voorwaarden Versie $version • PaG Studio • Gemaakt in het VK 🇬🇧';
  }

  @override
  String get termsHeaderReadOnlySubtitle => 'HOE QUIDSPLIT WERKT';

  @override
  String get termsHeaderAcceptSubtitle => 'LEES & ACCEPTEER OM DOOR TE GAAN';

  @override
  String get termsCheckboxLabel =>
      'Ik begrijp hoe QuidSplit werkt en accepteer de voorwaarden en disclaimer hierboven.';

  @override
  String get termsAcceptContinueButton => 'Accepteren & Doorgaan';

  @override
  String get welcomeEnterDisplayName => 'Voer je weergavenaam in.';

  @override
  String get welcomeEnterRecoveryKey => 'Voer je herstelsleutel in.';

  @override
  String get welcomeRestoreAccountTitle => 'Account herstellen';

  @override
  String get welcomeTitle => 'Welkom';

  @override
  String get welcomeRestoreSubtitle => 'Plak je herstelsleutel van 16 tekens.';

  @override
  String get welcomeSubtitle => 'Hoe mogen je vrienden je noemen?';

  @override
  String get welcomeDisplayNameHint => 'Weergavenaam (bijv. Paul)';

  @override
  String get welcomeRestoreButton => 'Herstellen';

  @override
  String get welcomeCreateNewAccount =>
      'Ik heb geen sleutel. Nieuw account aanmaken.';

  @override
  String get welcomeRestoreViaKey =>
      'Heb je al een account? Herstellen via sleutel';

  @override
  String get supportBannerDefaultTitle =>
      'Geniet je van QuidSplit zonder reclame?';

  @override
  String get supportBannerDefaultSubtitle =>
      'Trakteer de indie-maker op een koffie of een pint';

  @override
  String get profileLanguageTitle => 'Taal';

  @override
  String get profileSelectLanguageTitle => 'Taal selecteren';
}
