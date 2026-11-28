// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'QuidSplit';

  @override
  String get aboutStudioTitle => 'Informazioni su PaG Studio';

  @override
  String get aboutCouldNotOpenLink => 'Impossibile aprire il link';

  @override
  String get aboutViewOnAppStore => 'Vedi su App Store';

  @override
  String get aboutGetItOnGooglePlay => 'Scarica su Google Play';

  @override
  String get aboutStudioSubtitle =>
      'Studio mobile e web indipendente · Regno Unito';

  @override
  String get aboutStudioDescription =>
      'PaG Studio realizza app pratiche e attente alla privacy pensate per semplificare la vita di tutti i giorni. Senza fronzoli né registrazioni inutili — solo strumenti affidabili curati nei dettagli.';

  @override
  String get aboutVisitWebsite => 'Visita pagstudio.app';

  @override
  String get aboutOurOtherApps => 'Le nostre altre app';

  @override
  String get aboutVintageOrganizerSubtitle =>
      'Organizer personale classico e Note';

  @override
  String get aboutVintageOrganizerDescription =>
      'Un organizer digitale senza tempo che unisce rubrica, calendario e un ricco blocco note con scanner OCR e liste della spesa — realizzato con cura artigianale classica.';

  @override
  String get aboutPantryMasterSubtitle =>
      'Dispensa smart, spesa e scanner ingredienti';

  @override
  String get aboutPantryMasterDescription =>
      'Tieni traccia delle scorte di casa, condividi liste della spesa in tempo reale con la famiglia e scansiona codici a barre o etichette per info su salute e sicurezza.';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonDelete => 'Elimina';

  @override
  String get historyTitle => 'Cronologia conti';

  @override
  String get historyLoginRequired => 'Accedi per visualizzare la cronologia.';

  @override
  String get historyFilterAll => 'Tutti';

  @override
  String get historyFilterQuickSplit => 'Divisione rapida';

  @override
  String get historyFilterGroupTrips => 'Viaggi di gruppo';

  @override
  String get historyFilterTransfers => 'Bonifici';

  @override
  String historyAllPaid(int paid, int total) {
    return 'Tutti pagati ($paid/$total)';
  }

  @override
  String historyPartialPaid(int paid, int total, String amount) {
    return '$paid/$total pagati • $amount da saldare';
  }

  @override
  String historyQuickBillSplitSubtitle(String date) {
    return 'Divisione rapida • $date';
  }

  @override
  String get historyDefaultGroupTrip => 'Viaggio di gruppo';

  @override
  String get historyOpenTrip => 'Viaggio aperto';

  @override
  String get historySettled => 'Saldato';

  @override
  String historyPendingCount(int count) {
    return '$count in sospeso';
  }

  @override
  String historyGroupTripsSubtitle(String date) {
    return 'Viaggi di gruppo • $date';
  }

  @override
  String historyProviderQrTransfer(String provider) {
    return 'Trasferimento QR $provider';
  }

  @override
  String get historyDirectQrTransfer => 'Trasferimento QR diretto';

  @override
  String historyFreeBankTransferSubtitle(String date) {
    return 'Bonifico gratuito • $date';
  }

  @override
  String get historyQrGenerated => 'QR generato';

  @override
  String historyDeleteGroupConfirm(String title) {
    return 'Questo eliminerà in modo permanente il gruppo saldato «$title» e le relative spese dalla cronologia e dall\'archivio. L\'azione non può essere annullata.';
  }

  @override
  String historyDeleteQuickSplitConfirm(String title) {
    return 'Rimuovere «$title» dai conti salvati e dalla cronologia?';
  }

  @override
  String historyDeleteTransferConfirm(String title) {
    return 'Rimuovere «$title» dalla cronologia trasferimenti?';
  }

  @override
  String historyDeleteTitle(String title) {
    return 'Eliminare «$title»?';
  }

  @override
  String get historyEntryDeleted => 'Voce eliminata dalla cronologia.';

  @override
  String historyErrorDeleting(String error) {
    return 'Errore durante l\'eliminazione: $error';
  }

  @override
  String get historyEmptyTitle => 'Ancora nulla qui.';

  @override
  String get historyEmptySubtitle =>
      'I conti rapidi salvati, i viaggi di gruppo e i trasferimenti QR appariranno qui.';

  @override
  String get historyDeleteTooltip => 'Elimina voce';

  @override
  String get lockSecuredConnection => 'Connessione protetta';

  @override
  String get lockAuthenticating => 'Autenticazione in corso...';

  @override
  String get lockLocalizedReason => 'Autenticati per accedere a QuidSplit';

  @override
  String get lockAuthError => 'Errore di autenticazione. Riprova.';

  @override
  String get lockAuthFailed => 'Autenticazione non riuscita. Riprova.';

  @override
  String get lockTitle => 'QuidSplit bloccato';

  @override
  String get lockUnlockButton => 'Sblocca';

  @override
  String get commonRemove => 'Rimuovi';

  @override
  String commonError(String error) {
    return 'Errore: $error';
  }

  @override
  String bankTitle(String regionCode) {
    return 'Coordinate bancarie ($regionCode)';
  }

  @override
  String get bankSafeTitle => '100% sicuro e protetto';

  @override
  String get bankSafeDescription =>
      'QuidSplit non tocca mai i tuoi soldi. I tuoi dati sono visibili solo ai membri dei tuoi gruppi così possono copiare le coordinate o scansionare il tuo QR code di pagamento.';

  @override
  String bankYourDetailsTitle(String flag, String regionCode) {
    return 'I tuoi dati di ricezione ($flag $regionCode)';
  }

  @override
  String get bankEditButton => 'Modifica / Aggiungi link di pagamento';

  @override
  String get bankRemoveButton => 'Rimuovi dati di pagamento';

  @override
  String get bankInstantLinkTitle =>
      'Link di pagamento rapido per QR (Opzionale)';

  @override
  String get bankInstantLinkSubtitle =>
      'Scegli il tuo fornitore e incolla il link di pagamento per generare un QR code scansionabile.';

  @override
  String bankProviderLinkLabel(String provider) {
    return 'Link di pagamento $provider';
  }

  @override
  String get bankSaveButton => 'Salva dati in sicurezza';

  @override
  String bankInvalidProviderLink(String provider) {
    return 'Inserisci un link $provider valido.';
  }

  @override
  String get bankEnterUkOrLink =>
      'Inserisci le coordinate bancarie UK o un link di pagamento per salvare.';

  @override
  String get bankSortCodeLengthError => 'Il Sort Code deve avere 6 cifre.';

  @override
  String get bankAccountNumberLengthError =>
      'Il numero di conto deve avere 8 cifre.';

  @override
  String get bankEnterPlOrLink =>
      'Inserisci il numero BLIK, il numero di conto o un link di pagamento.';

  @override
  String get bankBlikLengthError =>
      'Il numero BLIK deve avere 9 cifre (es. 600123456).';

  @override
  String get bankNrbLengthError =>
      'Il numero di conto polacco (NRB) deve avere 26 cifre.';

  @override
  String get bankEnterEuOrLink =>
      'Inserisci il tuo IBAN o un link di pagamento per salvare.';

  @override
  String get bankIbanInvalidError =>
      'Inserisci un IBAN valido (es. DE89370400440532013000).';

  @override
  String get bankDetailsSaved => 'Dati di pagamento salvati in sicurezza.';

  @override
  String bankErrorSaving(String error) {
    return 'Errore durante il salvataggio: $error';
  }

  @override
  String get bankRemoveDialogTitle => 'Rimuovere i dati di pagamento?';

  @override
  String get bankRemoveDialogContent =>
      'Questo eliminerà in modo permanente le coordinate bancarie e il link di pagamento per questa regione dal database. Potrai aggiungerli di nuovo in qualsiasi momento.';

  @override
  String get bankDetailsRemoved => 'Dati di pagamento rimossi.';

  @override
  String get bankSummarySortCode => 'SORT CODE';

  @override
  String get bankSummaryAccountNumber => 'NUMERO DI CONTO';

  @override
  String get bankSummaryBlikPhone => 'TELEFONO BLIK';

  @override
  String get bankSummaryNrb => 'NUMERO DI CONTO (NRB)';

  @override
  String get bankSummaryAccountHolder => 'INTESTATARIO CONTO';

  @override
  String get bankSummaryIban => 'IBAN (SEPA)';

  @override
  String bankSummaryProviderLink(String provider) {
    return 'LINK DI PAGAMENTO $provider (QR)';
  }

  @override
  String get bankPlSectionTitle => 'BLIK e bonifico polacco';

  @override
  String get bankBlikPhoneLabel => 'Numero di telefono per BLIK';

  @override
  String get bankNrbLabel => 'Numero di conto NRB (Opzionale)';

  @override
  String get bankNrbHint => '26 cifre';

  @override
  String get bankEuSectionTitle => 'Bonifico SEPA (IBAN)';

  @override
  String get bankAccountHolderLabel => 'Nome dell\'intestatario';

  @override
  String get bankAccountHolderHint => 'es. Mario Rossi';

  @override
  String get bankIbanLabel => 'IBAN';

  @override
  String get bankUkSectionTitle => 'Bonifico bancario UK (Opzionale)';

  @override
  String get bankSortCodeLabel => 'Sort Code';

  @override
  String get bankAccountNumberLabel => 'Numero di conto';

  @override
  String get transferSessionRestart =>
      'Sessione utente non trovata. Riavvia l\'app.';

  @override
  String transferDbError(String error) {
    return 'Errore di connessione al database: $error';
  }

  @override
  String get transferSessionNotFound => 'Sessione utente non trovata.';

  @override
  String get transferNoPaymentDetails =>
      'Nessun dato di pagamento trovato. Aggiungi il link di pagamento, il telefono BLIK o l\'IBAN in Profilo e impostazioni -> Coordinate bancarie.';

  @override
  String get transferEnterAmount => 'Inserisci un importo.';

  @override
  String get transferEnterValidAmount => 'Inserisci un importo valido.';

  @override
  String get transferNoDetailsSet => 'Nessun dato di pagamento impostato';

  @override
  String transferActiveLinkProvider(String provider) {
    return 'Link attivo: $provider';
  }

  @override
  String get transferActivePaymentLink => 'Link di pagamento attivo';

  @override
  String get transferActiveSepaIban => 'IBAN SEPA attivo (QR EPC)';

  @override
  String transferActiveBlik(String phone) {
    return 'BLIK attivo: $phone';
  }

  @override
  String transferTitle(String regionCode) {
    return 'Trasferimento amico ($regionCode)';
  }

  @override
  String get transferHistoryButton => 'Cronologia';

  @override
  String get transferHeading => 'Bonifico bancario gratuito';

  @override
  String get transferSubheading =>
      'Trasferimento diretto tramite i tuoi dati salvati. Nessun limite, nessuna commissione.';

  @override
  String get transferUnlimited => 'Illimitato';

  @override
  String transferAmountLabel(String symbol) {
    return 'Importo ($symbol)';
  }

  @override
  String get transferGenerateQrButton => 'Genera QR Code gratuito';

  @override
  String get transferScanSepaQr => 'Scansiona con app bancaria UE (SEPA QR)';

  @override
  String get transferScanCamera => 'Scansiona con la fotocamera del telefono';

  @override
  String get transferBlikPhoneTitle => 'BLIK na telefon';

  @override
  String get transferBlikCopied => 'Numero BLIK copiato!';

  @override
  String get transferCopyPhone => 'Copia numero';

  @override
  String get transferAmountCopied => 'Importo copiato!';

  @override
  String get transferCopyAmount => 'Copia importo';

  @override
  String get transferZeroCommission =>
      '0% di commissione. Trasferimento istantaneo.';

  @override
  String transferCurrencyLabel(String currency) {
    return 'Valuta: $currency';
  }

  @override
  String get transferDoneReset => 'Fatto / Azzera';

  @override
  String get transferDeleteDialogTitle => 'Eliminare il trasferimento?';

  @override
  String get transferDeleteDialogContent =>
      'Rimuovere questo trasferimento QR dalla cronologia?';

  @override
  String get transferHistoryTitle => 'Cronologia trasferimenti';

  @override
  String get transferHistoryLoginRequired =>
      'Accedi per visualizzare la cronologia trasferimenti.';

  @override
  String get transferHistoryLoadError =>
      'Errore nel caricamento dei trasferimenti.';

  @override
  String get transferHistoryEmpty => 'Nessun trasferimento QR ancora.';

  @override
  String get transferDeleteTooltip => 'Elimina trasferimento';

  @override
  String get commonUnknown => 'Sconosciuto';

  @override
  String get commonAdd => 'Aggiungi';

  @override
  String get commonSave => 'Salva';

  @override
  String get commonClose => 'Chiudi';

  @override
  String get commonShare => 'Condividi';

  @override
  String get groupCurrencyGbp => 'Sterlina britannica (£)';

  @override
  String get groupCurrencyPln => 'Złoty polacco (zł)';

  @override
  String get groupCurrencyEur => 'Euro (€)';

  @override
  String get groupTripCurrency => 'Valuta del viaggio';

  @override
  String groupErrorUpdatingCurrency(String error) {
    return 'Errore nell\'aggiornamento della valuta: $error';
  }

  @override
  String groupPersonAdded(String name) {
    return '$name aggiunto/a al gruppo!';
  }

  @override
  String groupErrorAddingPerson(String error) {
    return 'Errore nell\'aggiunta della persona: $error';
  }

  @override
  String get groupAddPerson => 'Aggiungi persona';

  @override
  String get groupAddPersonHint =>
      'Aggiungi qualcuno che non ha l\'app. Potrai assegnargli delle spese in seguito.';

  @override
  String get groupFriendNameLabel => 'Nome (es. Giulia)';

  @override
  String get groupAddNewExpense => 'Aggiungi nuova spesa';

  @override
  String get groupExpenseWhatForHint => 'Per cosa? (es. Pizza, Taxi)';

  @override
  String get groupWhoPaid => 'Chi ha pagato?';

  @override
  String groupErrorAddingExpense(String error) {
    return 'Errore nell\'aggiunta della spesa: $error';
  }

  @override
  String get groupEditDeleteExpense => 'Modifica / Elimina spesa';

  @override
  String get groupExpenseWhatFor => 'Per cosa?';

  @override
  String get groupExpenseDeleted => 'Spesa eliminata con successo';

  @override
  String groupErrorDeletingExpense(String error) {
    return 'Errore nell\'eliminazione della spesa: $error';
  }

  @override
  String get groupExpenseUpdated => 'Spesa aggiornata con successo';

  @override
  String groupErrorUpdatingExpense(String error) {
    return 'Errore nell\'aggiornamento della spesa: $error';
  }

  @override
  String get groupSettledSuccess => 'Gruppo saldato con successo!';

  @override
  String groupErrorSettling(String error) {
    return 'Errore nel saldo del gruppo: $error';
  }

  @override
  String get groupUserNoAccount => 'Questo utente non ha un account.';

  @override
  String groupNoBankDetails(String name) {
    return 'Nessuna coordinata bancaria salvata per $name.';
  }

  @override
  String groupShareSettlementHeader(String amount, String name) {
    return 'Saldo QuidSplit: $amount a $name.';
  }

  @override
  String groupSharePayOnline(String link) {
    return 'Paga online: $link';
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
    return 'Beneficiario: $name';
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
    return 'Conto: $account';
  }

  @override
  String groupPayUser(String name) {
    return 'Paga $name';
  }

  @override
  String get groupBlikHeading => 'BLIK NA TELEFON';

  @override
  String get groupBlikPhoneCopied => 'Numero BLIK copiato!';

  @override
  String get groupNrbCopied => 'NRB copiato!';

  @override
  String get groupSepaEpcQrCode => 'QR Code SEPA EPC';

  @override
  String get groupIbanCopied => 'IBAN copiato!';

  @override
  String get groupCopySortCode => 'Copia Sort Code';

  @override
  String get groupSortCodeCopied => 'Sort Code copiato!';

  @override
  String get groupCopyAccountNumber => 'Copia numero di conto';

  @override
  String get groupAccountNumberCopied => 'Numero di conto copiato!';

  @override
  String get groupCopyForWhatsapp => 'Copia per WhatsApp / SMS';

  @override
  String get groupPaymentMessageCopied =>
      'Messaggio copiato! Incollalo su WhatsApp o SMS.';

  @override
  String groupSummaryHeadingName(String tripName) {
    return 'QuidSplit — $tripName';
  }

  @override
  String groupSummaryHeadingPin(String pin) {
    return 'QuidSplit — Riepilogo viaggio (PIN: $pin)';
  }

  @override
  String groupSummaryTotalSpent(String amount, String people) {
    return 'Totale speso: $amount ($people)';
  }

  @override
  String groupSummaryPerPerson(String amount) {
    return 'Quota a persona: $amount';
  }

  @override
  String get groupSummaryWhoPaid => 'Chi ha pagato:';

  @override
  String get groupSummaryFinalSettlement => 'Saldo finale:';

  @override
  String get groupSummaryEveryoneEven =>
      'Tutti in pari — nessun trasferimento necessario!';

  @override
  String get groupSummaryPaidSuffix => ' (Pagato)';

  @override
  String groupErrorSharingSummary(String error) {
    return 'Errore nella condivisione del riepilogo: $error';
  }

  @override
  String get groupTotalSpentLabel => 'TOTALE SPESO';

  @override
  String groupExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spese',
      one: '1 spesa',
    );
    return '$_temp0';
  }

  @override
  String get groupPerPersonLabel => 'A PERSONA';

  @override
  String groupPersonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String get groupWhoPaidWhat => 'Chi ha pagato cosa';

  @override
  String get groupFinalSettlement => 'Saldo finale';

  @override
  String get groupSettledEven => 'Gruppo saldato! Tutti sono in pari.';

  @override
  String groupMustPay(String fromName, String toName) {
    return '$fromName deve pagare $toName';
  }

  @override
  String get groupPaymentDetailsTooltip => 'Dettagli pagamento';

  @override
  String get groupAddExpense => 'Aggiungi spesa';

  @override
  String get groupSettleUpButton => 'Salda gruppo';

  @override
  String groupOnlyAdminCanSettle(String adminName) {
    return 'Solo l\'amministratore del gruppo ($adminName) può saldare e chiudere questo viaggio.';
  }

  @override
  String get groupDashboardTitle => 'Dashboard gruppo';

  @override
  String get groupErrorLoadingData =>
      'Errore nel caricamento dei dati del gruppo.';

  @override
  String get groupNotFound => 'Gruppo non trovato.';

  @override
  String get groupPinLabel => 'PIN gruppo';

  @override
  String groupAdminBadge(String adminName, String currencyCode) {
    return 'Admin: $adminName • $currencyCode';
  }

  @override
  String get groupSettledClosedBadge => 'SALDATO E CHIUSO';

  @override
  String get groupErrorLoadingExpenses => 'Errore nel caricamento delle spese.';

  @override
  String get groupNoExpensesYet => 'Nessuna spesa ancora. Aggiungi la prima!';

  @override
  String get groupCannotEditSettled =>
      'Non è possibile modificare le spese in un gruppo saldato.';

  @override
  String groupPaidByTapToEdit(String name) {
    return 'Pagato da: $name (Tocca per modificare)';
  }

  @override
  String groupPaidBy(String name) {
    return 'Pagato da: $name';
  }

  @override
  String get gatewayEnterGroupName => 'Inserisci un nome per il tuo gruppo.';

  @override
  String gatewayGroupCreated(String groupName) {
    return 'Gruppo «$groupName» creato con successo!';
  }

  @override
  String get gatewayPinLengthError =>
      'Il PIN deve essere di esattamente 6 caratteri.';

  @override
  String get gatewayJoinedSuccess => 'Ti sei unito al gruppo!';

  @override
  String get gatewayTitle => 'Impostazioni gruppo';

  @override
  String get gatewayStartNewGroup => 'Crea un nuovo gruppo';

  @override
  String get gatewayStartNewGroupSubtitle =>
      'Dai un nome al tuo viaggio o alla tua serata per ritrovarlo facilmente.';

  @override
  String get gatewayGroupNameHint => 'es. Spagna 2026, Venerdì al pub...';

  @override
  String get gatewayCreateButton => 'Crea nuovo gruppo';

  @override
  String get gatewayOrDivider => 'OPPURE';

  @override
  String get gatewayJoinExistingGroup => 'Unisciti a un gruppo esistente';

  @override
  String get gatewayJoinExistingSubtitle =>
      'Inserisci il PIN a 6 caratteri fornito dal creatore del gruppo.';

  @override
  String get gatewayJoinButton => 'Unisciti al gruppo';

  @override
  String get homeSelectRegionCurrency => 'Seleziona regione e valuta';

  @override
  String get homeHeroTitle => 'Cosa ti serve fare oggi?';

  @override
  String get homeHeroSubtitle =>
      'Scegli come dividere i conti o saldare le spese oggi.';

  @override
  String get homeQuickSplitBadge => 'OCR • VOCE PER VOCE';

  @override
  String get homeQuickSplitTitle => 'Divisione rapida';

  @override
  String get homeQuickSplitSubtitle =>
      'Scansiona uno scontrino, assegna piatti e bevande, aggiungi la mancia e condividi il QR.';

  @override
  String get homeTransferBadge => '0% COMMISSIONI • ILLIMITATO';

  @override
  String get homeTransferTitle => 'Bonifico bancario gratuito';

  @override
  String get homeTransferSubtitle =>
      'Genera un QR code istantaneo con Revolut, Starling, Monzo o PayPal.';

  @override
  String get homeGroupsBadge => 'CONDIVISO • ILLIMITATO';

  @override
  String get homeGroupsTitle => 'Viaggi di gruppo';

  @override
  String get homeGroupsSubtitle =>
      'Crea o unisciti a un gruppo per giri al pub, vacanze e spese condivise.';

  @override
  String get homeHistoryBadge => 'TUTTO IN UNO • REGISTRO';

  @override
  String get homeHistoryTitle => 'Cronologia conti';

  @override
  String get homeHistorySubtitle =>
      'Controlla conti salvati, viaggi e trasferimenti QR in un unico posto e segna chi ha pagato.';

  @override
  String get homeFooterCredit => 'PaG Studio • Creato nel Regno Unito 🇬🇧';

  @override
  String get homeHeaderTagline => 'SALDI VELOCI E SEMPLICI';

  @override
  String get commonContinue => 'Continua';

  @override
  String get commonApply => 'Applica';

  @override
  String get liveTableCurrency => 'Valuta del tavolo';

  @override
  String liveErrorUpdatingCurrency(String error) {
    return 'Impossibile aggiornare la valuta: $error';
  }

  @override
  String liveShareHeader(String title, String code) {
    return 'QuidSplit Live — $title (Codice: $code)';
  }

  @override
  String liveShareTransfer(String from, String to, String amount) {
    return 'Trasferimento: $from deve $amount a $to';
  }

  @override
  String liveShareItemsBreakdown(String name) {
    return 'Dettaglio voci per $name:';
  }

  @override
  String liveShareTipShare(String amount) {
    return '- Quota mancia / servizio: $amount';
  }

  @override
  String liveSharePaidOutOfPocket(String amount) {
    return '- Anticipato di tasca propria: $amount';
  }

  @override
  String get liveShareWhoOwesWhom => 'Chi deve a chi:';

  @override
  String get liveSharePaidVsShare => 'Pagato vs Quota:';

  @override
  String liveSharePersonPaidVsShare(String person, String paid, String share) {
    return '- $person: Pagato $paid | Quota $share';
  }

  @override
  String liveSharePayHostOnline(String hostName, String link) {
    return 'Paga $hostName online: $link';
  }

  @override
  String get liveSepaBankTransferQr => 'Bonifico SEPA QR (EPC)';

  @override
  String get liveAddOneItemBeforeSave =>
      'Aggiungi almeno una voce prima di salvare il conto.';

  @override
  String liveSavedToSavedBills(String title) {
    return '«$title» salvato in Conti salvati!';
  }

  @override
  String liveUpdatedInSavedBills(String title) {
    return '«$title» aggiornato in Conti salvati!';
  }

  @override
  String liveErrorSavingBill(String error) {
    return 'Impossibile salvare il conto: $error';
  }

  @override
  String liveInviteShareText(String title, String code) {
    return 'Unisciti al nostro conto live «$title» su QuidSplit!\nCodice tavolo: $code';
  }

  @override
  String liveTableCodeTitle(String code) {
    return 'Codice tavolo: $code';
  }

  @override
  String get liveInviteDescription =>
      'Gli amici possono inserire questo codice in QuidSplit per toccare le proprie voci in tempo reale.';

  @override
  String get liveShareTableCode => 'Condividi codice tavolo';

  @override
  String get liveCopyCode => 'Copia codice';

  @override
  String get liveTableCodeCopied => 'Codice tavolo copiato!';

  @override
  String liveSettlementAndPay(String hostName) {
    return 'Saldo e paga $hostName';
  }

  @override
  String get liveScanQrPaymentLink =>
      'Scansiona il QR code per aprire il link di pagamento';

  @override
  String get livePaidVsShareSummary => 'Riepilogo: Pagato vs Quota';

  @override
  String livePaidAndShareRow(String paid, String share) {
    return 'Pagato $paid • Quota $share';
  }

  @override
  String get liveShareSettlementDetails => 'Condividi saldo e dettagli';

  @override
  String get liveCopySettlementText => 'Copia testo saldo';

  @override
  String get liveSettlementCopied => 'Saldo copiato!';

  @override
  String get liveWhoPaidReceiptTitle => 'Chi ha pagato questo scontrino?';

  @override
  String get liveWhoPaidReceiptSubtitle =>
      'Seleziona chi ha pagato questo giro / scontrino per calcolare automaticamente i saldi:';

  @override
  String get liveOrTypeAnotherName => 'Oppure scrivi un altro nome';

  @override
  String get liveScanNoItemsError =>
      'Impossibile leggere le voci chiaramente. Prova con una luce migliore o aggiungile a mano.';

  @override
  String liveScanAddedItems(int count, String payer) {
    return 'Aggiunte $count voci pagate da $payer!';
  }

  @override
  String liveErrorScanningReceipt(String error) {
    return 'Errore durante la scansione dello scontrino: $error';
  }

  @override
  String get liveAddReceipt => 'Aggiungi scontrino';

  @override
  String get liveTakePhoto => 'Scatta una foto';

  @override
  String get liveTakePhotoSubtitle =>
      'Scansiona un giro al pub o il conto del ristorante';

  @override
  String get liveChooseGallery => 'Scegli dalla galleria';

  @override
  String get liveChooseGallerySubtitle =>
      'Seleziona una foto di scontrino esistente';

  @override
  String get liveScanTip =>
      'Consiglio: Controlla sempre le voci scansionate rispetto al totale dello scontrino — pieghe, riflessi o stampe sbiadite possono alterare una cifra. Tocca una voce per modificarla.';

  @override
  String get liveAddRoundItem => 'Aggiungi giro / voce';

  @override
  String get liveEditItem => 'Modifica voce';

  @override
  String get liveItemRoundHint => 'Voce / Giro (es. 3 birre, Anatra)';

  @override
  String livePriceDiscountHint(String symbol) {
    return 'Prezzo ($symbol) — usa il meno per lo sconto';
  }

  @override
  String get livePaidByLabel => 'Pagato da:';

  @override
  String liveErrorDeletingItem(String error) {
    return 'Errore nell\'eliminazione della voce: $error';
  }

  @override
  String liveRoundReceiptLabel(int count) {
    return 'Giro / Scontrino $count';
  }

  @override
  String liveErrorSavingItem(String error) {
    return 'Errore nel salvataggio della voce: $error';
  }

  @override
  String get liveCustomTipTitle => 'Mancia / Servizio personalizzato';

  @override
  String liveErrorUpdatingTip(String error) {
    return 'Errore nell\'aggiornamento della mancia: $error';
  }

  @override
  String liveBreakdownFor(String name) {
    return 'Dettaglio per $name';
  }

  @override
  String get liveTipServiceCharge => 'Mancia / Servizio';

  @override
  String get liveAlreadyPaidOutOfPocket => 'Già pagato di tasca propria';

  @override
  String get liveScanQrPayOnline => 'Scansiona il QR per pagare online';

  @override
  String get liveShareSettlementBreakdown => 'Condividi saldo e dettaglio';

  @override
  String get liveCopyText => 'Copia testo';

  @override
  String get liveCloseTableTitle => 'Chiudere il tavolo live?';

  @override
  String get liveCloseTableContent =>
      'La chiusura blocca il conto così nessuno può più modificare le voci. Tutti potranno comunque vedere i saldi finali.';

  @override
  String liveErrorClosingSession(String error) {
    return 'Errore nella chiusura della sessione: $error';
  }

  @override
  String get liveCloseSessionButton => 'Chiudi sessione';

  @override
  String get liveTableSplitTitle => 'Divisione tavolo live';

  @override
  String get liveSessionNotFound =>
      'Questa sessione del tavolo live non è stata trovata o è scaduta.';

  @override
  String get liveCloseSessionTooltip => 'Chiudi sessione live';

  @override
  String get liveSessionClosed => 'Sessione chiusa';

  @override
  String liveSyncActive(String name) {
    return 'Sincronizzazione live attiva • Sei $name';
  }

  @override
  String get liveHostModeSubtitle =>
      'Modalità host • Scansiona scontrini, aggiungi giri, modifica voci e spunta i saldi';

  @override
  String get liveGuestModeSubtitle =>
      'Modalità ospite • Tocca le tue voci o aggiungi un giro che hai pagato';

  @override
  String get liveShareCodePrompt =>
      'Condividi questo codice per far entrare gli altri:';

  @override
  String get liveAddItem => 'Aggiungi voce';

  @override
  String liveUnassignedWarning(String amount) {
    return 'Voci non assegnate: $amount — tocca i nomi sotto ciascuna voce.';
  }

  @override
  String get liveEmptyTableHint =>
      'Il tavolo è aperto! Aggiungi un giro al pub o scansiona uno scontrino quando vuoi.';

  @override
  String liveItemReceiptPaidBy(String receiptLabel, String payer) {
    return '$receiptLabel • Pagato da $payer';
  }

  @override
  String liveErrorUpdatingItem(String error) {
    return 'Errore nell\'aggiornamento della voce: $error';
  }

  @override
  String get liveServiceChargeTip => 'Servizio / Mancia';

  @override
  String liveCustomCurrency(String symbol) {
    return 'Altro ($symbol)';
  }

  @override
  String get liveSettlementsTitle => 'Saldi live';

  @override
  String liveTotalLabel(String amount) {
    return 'Totale: $amount';
  }

  @override
  String get liveAllSquare =>
      'Tutto in pari! Assegna le voci qui sopra per vedere chi deve a chi.';

  @override
  String liveTransferOwes(String from, String to) {
    return '$from deve a $to';
  }

  @override
  String get liveSettledTapDetails => 'Saldato • Tocca per i dettagli';

  @override
  String get liveTapForBreakdown => 'Tocca per dettaglio, QR e condivisione';

  @override
  String liveErrorUpdatingSettlement(String error) {
    return 'Errore nell\'aggiornamento del saldo: $error';
  }

  @override
  String get livePaidVsShareBreakdown => 'Dettaglio: Pagato vs Quota';

  @override
  String get liveShowPaymentQrButton =>
      'Mostra QR pagamento, riepilogo e condividi';

  @override
  String get liveSaveToSavedBills => 'Salva in Conti salvati';

  @override
  String get liveUpdateSavedBill => 'Aggiorna conto salvato';

  @override
  String get liveScanningReceipt => 'Scansione scontrino...';

  @override
  String get myGroupsTitle => 'I miei viaggi di gruppo';

  @override
  String get myGroupsArchiveButton => 'Archivio';

  @override
  String get myGroupsNewJoinButton => 'Nuovo / Unisciti';

  @override
  String get myGroupsArchivedTitle => 'Viaggi archiviati';

  @override
  String myGroupsRenamedSuccess(String name) {
    return 'Gruppo rinominato in «$name».';
  }

  @override
  String myGroupsErrorRenaming(String error) {
    return 'Errore nella rinomina del gruppo: $error';
  }

  @override
  String get myGroupsDeleteConfirmContent =>
      'Questo eliminerà in modo permanente questo viaggio chiuso e tutte le sue spese dall\'archivio. L\'azione non può essere annullata.';

  @override
  String get myGroupsDeletedSuccess => 'Viaggio eliminato dall\'archivio.';

  @override
  String myGroupsErrorDeleting(String error) {
    return 'Errore nell\'eliminazione del viaggio: $error';
  }

  @override
  String get myGroupsErrorLoading => 'Errore nel caricamento dei gruppi';

  @override
  String get myGroupsArchiveEmpty => 'L\'archivio è vuoto.';

  @override
  String get myGroupsNoActiveTrips => 'Nessun viaggio attivo.';

  @override
  String get myGroupsUnknownTrip => 'Viaggio sconosciuto';

  @override
  String myGroupsPinLabel(String pin) {
    return 'PIN: $pin';
  }

  @override
  String get myGroupsRenameTitle => 'Rinomina gruppo';

  @override
  String get myGroupsDeleteTooltip => 'Elimina gruppo';

  @override
  String get myGroupsRenameHint => 'Inserisci il nuovo nome del gruppo';

  @override
  String get profileUnknownUser => 'Utente sconosciuto';

  @override
  String get profileKeyNotFound => 'ERRORE: Chiave non trovata';

  @override
  String get profileDbReset => 'Database azzerato (Esci dall\'account)';

  @override
  String get profileErrorLoading => 'Errore nel caricamento del profilo';

  @override
  String profileCopiedToClipboard(String type) {
    return '$type copiato negli appunti';
  }

  @override
  String get profileDeleteAccountTitle => 'Eliminare l\'account?';

  @override
  String get profileDeleteAccountContent =>
      'Questo eliminerà in modo permanente il tuo profilo utente e ti rimuoverà da tutti i viaggi attivi. L\'azione non può essere annullata.';

  @override
  String get profileDeletePermanently => 'Elimina per sempre';

  @override
  String get profileTitle => 'Profilo e impostazioni';

  @override
  String get profileDisplayName => 'Nome visualizzato';

  @override
  String get profileRecoveryKey => 'Chiave di recupero';

  @override
  String get profileRecoveryKeyHint =>
      'Conserva questa chiave al sicuro. Ti servirà per ripristinare l\'account se cambi telefono.';

  @override
  String get profileRegionCurrency => 'Regione e valuta';

  @override
  String get profileBankDetails => 'Coordinate bancarie';

  @override
  String get profileBankDetailsSubtitle =>
      'Gestisci il conto per ricevere denaro';

  @override
  String get profileTermsTitle => 'Termini e note legali';

  @override
  String get profileTermsSubtitle =>
      'Come funziona QuidSplit e regole di pagamento';

  @override
  String get profileAboutStudioSubtitle =>
      'La nostra storia, sito web e altre app';

  @override
  String get profileLogOut => 'Esci';

  @override
  String get profileDeleteAccount => 'Elimina account';

  @override
  String quickSplitDefaultBillTitle(String date) {
    return 'Conto - $date';
  }

  @override
  String get quickSplitStartLiveTitle => 'Avvia tavolo live';

  @override
  String get quickSplitGoLive => 'Vai live';

  @override
  String get quickSplitDefaultHost => 'Host';

  @override
  String get quickSplitReceiptOne => 'Scontrino 1';

  @override
  String quickSplitErrorStartingLive(String error) {
    return 'Impossibile avviare il tavolo live: $error';
  }

  @override
  String get quickSplitJoinLiveTitle => 'Unisciti a un tavolo live';

  @override
  String get quickSplitTableCodeLabel => 'Codice tavolo a 6 caratteri';

  @override
  String get quickSplitTableCodeHint => 'es. X7K9P2';

  @override
  String get quickSplitScanQr => 'Scansiona QR';

  @override
  String get quickSplitYourNameLabel => 'Il tuo nome';

  @override
  String get quickSplitYourNameHint => 'es. Giulia, Marco';

  @override
  String get quickSplitEnterCodeAndName =>
      'Inserisci il codice tavolo e il tuo nome.';

  @override
  String get quickSplitJoinButton => 'Unisciti';

  @override
  String get quickSplitSaveBill => 'Salva conto';

  @override
  String quickSplitSavedSuccess(String title) {
    return '«$title» salvato! Controlla i pagamenti in Conti salvati.';
  }

  @override
  String quickSplitErrorSavingBill(String error) {
    return 'Errore nel salvataggio del conto: $error';
  }

  @override
  String get quickSplitUpdatedSuccess => 'Conto salvato aggiornato!';

  @override
  String quickSplitErrorUpdatingBill(String error) {
    return 'Errore nell\'aggiornamento del conto: $error';
  }

  @override
  String get quickSplitRenameSavedBill => 'Rinomina conto salvato';

  @override
  String quickSplitRenamedSuccess(String title) {
    return 'Rinominato in «$title».';
  }

  @override
  String quickSplitErrorRenamingBill(String error) {
    return 'Errore nella rinomina del conto: $error';
  }

  @override
  String quickSplitErrorUpdatingPayment(String error) {
    return 'Errore nell\'aggiornamento dello stato di pagamento: $error';
  }

  @override
  String get quickSplitStartNewBillTitle => 'Iniziare un nuovo conto?';

  @override
  String get quickSplitClearBillTitle => 'Svuotare il conto attuale?';

  @override
  String quickSplitStartNewBillContent(String title) {
    return 'Questo pulirà la schermata per un nuovo conto. Il tuo conto salvato «$title» resterà al sicuro in Conti salvati.';
  }

  @override
  String get quickSplitClearBillContent =>
      'Questo rimuoverà tutte le voci e azzererà il conto.';

  @override
  String get quickSplitNewBillButton => 'Nuovo conto';

  @override
  String get quickSplitClearButton => 'Svuota';

  @override
  String get quickSplitNewReceiptScanned => 'Nuovo scontrino scansionato';

  @override
  String quickSplitFoundItemsPrompt(int count) {
    return 'Trovate $count voci. Vuoi sostituire il conto attuale o aggiungerle a questo conto?';
  }

  @override
  String get quickSplitAddToCurrent => 'Aggiungi all\'attuale';

  @override
  String get quickSplitReplaceBill => 'Sostituisci conto';

  @override
  String quickSplitScannedItemsSuccess(int count) {
    return '$count voci scansionate! Tocca i nomi sotto ogni voce per assegnarle.';
  }

  @override
  String get quickSplitScanReceipt => 'Scansiona scontrino';

  @override
  String get quickSplitTakePhotoSubtitle =>
      'Usa la fotocamera per scansionare uno scontrino cartaceo';

  @override
  String get quickSplitFriendNameHint => 'Nome (es. Giulia, Marco)';

  @override
  String quickSplitAlreadyAtTable(String name) {
    return '$name è già al tavolo.';
  }

  @override
  String get quickSplitItemNameHint => 'Nome voce (es. Pizza Margherita)';

  @override
  String quickSplitShareHeadingNamed(String title, String person) {
    return 'QuidSplit ($title) — Dettaglio per $person:';
  }

  @override
  String quickSplitShareHeadingDefault(String person) {
    return 'Dettaglio conto QuidSplit per $person:';
  }

  @override
  String quickSplitSplitWays(int count) {
    return ' (diviso in $count)';
  }

  @override
  String quickSplitShareTipLine(String amount) {
    return '- Servizio / Mancia: $amount';
  }

  @override
  String quickSplitTotalToPay(String name, String amount) {
    return 'Totale da pagare a $name: $amount';
  }

  @override
  String quickSplitPersonShareTitle(String person) {
    return 'Quota di $person';
  }

  @override
  String get quickSplitShareBreakdownWhatsapp =>
      'Condividi dettaglio (WhatsApp / SMS)';

  @override
  String get quickSplitBreakdownCopied => 'Dettaglio copiato!';

  @override
  String get quickSplitSavedButton => 'Salvati';

  @override
  String get quickSplitStartNewBillTooltip => 'Nuovo conto';

  @override
  String get quickSplitClearBillTooltip => 'Svuota conto';

  @override
  String get quickSplitSavedBillFallback => 'Conto salvato';

  @override
  String get quickSplitUnsavedEdits =>
      'Modifiche non salvate — tocca «Salva modifiche» qui sotto';

  @override
  String get quickSplitSyncedLive =>
      'Sincronizzato con il tavolo Live • I pagamenti si aggiornano in tempo reale';

  @override
  String get quickSplitSavedInHistory =>
      'Salvato in cronologia • Le spunte di pagamento si salvano in automatico';

  @override
  String get quickSplitJoinLive => 'Unisciti Live';

  @override
  String get quickSplitPeopleAtTable => 'Persone al tavolo';

  @override
  String get quickSplitUnassignedTip =>
      'Consiglio: Controlla sempre le voci scansionate rispetto al totale dello scontrino — pieghe o riflessi possono alterare una cifra.';

  @override
  String get quickSplitEmptyHint =>
      'Scansiona uno scontrino cartaceo, aggiungi voci a mano o tocca Vai live per aprire subito un tavolo.';

  @override
  String get quickSplitSummaryTitle => 'Riepilogo divisione';

  @override
  String get quickSplitPaidTapBreakdown => 'Pagato • Tocca per il dettaglio';

  @override
  String get quickSplitTapQrWhatsapp => 'Tocca per QR e dettaglio WhatsApp';

  @override
  String get quickSplitNothingAssigned => 'Ancora nulla assegnato';

  @override
  String get quickSplitSaveChanges => 'Salva modifiche';

  @override
  String get quickSplitSupportTitle => 'Ti abbiamo risparmiato i conti al pub?';

  @override
  String get quickSplitSupportSubtitle =>
      'Mantieni QuidSplit senza pubblicità — offri una pinta al creatore';

  @override
  String get quickSplitScanTableQrTitle => 'Scansiona QR tavolo';

  @override
  String get quickSplitScanTableQrHint =>
      'Inquadra il QR code del tavolo QuidSplit dell\'host.';

  @override
  String get quickSplitBillNameHint => 'Nome conto (es. Cena, Serata al pub)';

  @override
  String get savedBillsDeleteConfirmContent =>
      'Questo rimuoverà in modo permanente questo conto salvato dalla cronologia. L\'azione non può essere annullata.';

  @override
  String get savedBillsDeletedSuccess => 'Conto salvato eliminato.';

  @override
  String savedBillsErrorDeleting(String error) {
    return 'Errore nell\'eliminazione del conto: $error';
  }

  @override
  String get savedBillsNoFriendsAssigned => 'Nessun amico assegnato';

  @override
  String savedBillsAllSettled(int paid, int total) {
    return 'Tutto saldato ($paid/$total)';
  }

  @override
  String get savedBillsTitle => 'Conti salvati';

  @override
  String savedBillsErrorLoading(String error) {
    return 'Errore nel caricamento dei conti salvati: $error';
  }

  @override
  String get savedBillsEmptyTitle => 'Nessun conto salvato ancora.';

  @override
  String get savedBillsEmptySubtitle =>
      'Dividi uno scontrino e tocca «Salva conto» per tenere traccia di chi ti ha rimborsato.';

  @override
  String savedBillsMeta(String date, int items, int people) {
    return '$date • $items voc. • $people pers.';
  }

  @override
  String get savedBillsDeleteTooltip => 'Elimina conto salvato';

  @override
  String get supportTipCoffeeTitle => 'Offri un caffè';

  @override
  String get supportTipCoffeeSubtitle =>
      'Carburante per una sessione di codice notturna';

  @override
  String get supportTipPintTitle => 'Offri una pinta UK';

  @override
  String get supportTipPintSubtitle => 'Cin cin da PaG Studio!';

  @override
  String get supportTipMealTitle => 'Offri una cena';

  @override
  String get supportTipMealSubtitle =>
      'Aiuta a mantenere server e aggiornamenti';

  @override
  String get supportPurchaseError => 'Impossibile completare l\'acquisto.';

  @override
  String get supportStoreNotReady =>
      'Le mance sullo store sono in fase di configurazione. Grazie per volerci sostenere!';

  @override
  String get supportCheckoutError =>
      'Impossibile avviare il pagamento al momento.';

  @override
  String get supportThankYouTitle => 'Grazie!';

  @override
  String get supportThankYouMessage =>
      'Il tuo supporto significa tantissimo per uno sviluppatore indipendente e aiuta a mantenere QuidSplit gratuito e senza pubblicità per tutti.';

  @override
  String get supportYouAreWelcome => 'Prego!';

  @override
  String get supportTitle => 'Sostieni QuidSplit';

  @override
  String get supportNoAdsTitle => 'Zero pubblicità. Zero abbonamenti.';

  @override
  String get supportParagraph1 =>
      'QuidSplit è sviluppato da un autore indipendente con una promessa semplice: nessuna pubblicità invasiva, nessun account obbligatorio e nessun paywall quando vuoi solo dividere un conto con gli amici.';

  @override
  String get supportParagraph2 =>
      'Riusciamo a mantenere l\'app completamente senza pubblicità grazie alle mance volontarie di utenti come te. Se QuidSplit ti ha fatto risparmiare tempo oggi, puoi offrire un caffè, una pinta o una cena qui sotto.';

  @override
  String get supportChooseTip => 'Scegli una mancia';

  @override
  String get supportDisclaimer =>
      'Questa è una mancia singola 100% facoltativa elaborata in sicurezza tramite il tuo account dello store. Non sblocca funzioni extra né avvia un abbonamento.';

  @override
  String termsErrorSaving(String error) {
    return 'Errore nel salvataggio dell\'accettazione: $error';
  }

  @override
  String get termsCardDisclaimerTitle => 'Termini d\'uso e note legali';

  @override
  String get termsCardDisclaimerBody =>
      'QuidSplit (di PaG Studio) è esclusivamente un calcolatore per dividere i conti e un generatore di QR code / link. Non siamo una banca né un istituto di pagamento e non tratteniamo, riceviamo o elaboriamo mai direttamente i tuoi fondi.';

  @override
  String get termsCard1Title => '1. Divisione rapida (OCR e dettagliata)';

  @override
  String get termsCard1Body =>
      'Scansiona scontrini cartacei o inserisci le voci a mano, assegna piatti e bevande a chi è al tavolo e calcola mance o servizi proporzionali. Il riconoscimento del testo avviene in locale sul dispositivo e i rimborsi avvengono fuori da QuidSplit tramite la tua app bancaria o link di pagamento.';

  @override
  String get termsCard2Title => '2. Bonifico bancario gratuito (QR / Link)';

  @override
  String get termsCard2Body =>
      'QuidSplit genera un QR code o un link di pagamento per trasferimenti diretti senza limiti di importo o utilizzo. Per usare questa funzione serve un account Revolut, Monzo, Starling Bank o PayPal, poiché quei provider eseguono il trasferimento reale fuori dalla nostra app.';

  @override
  String get termsCard3Title => '3. Viaggi di gruppo e coordinate bancarie';

  @override
  String get termsCard3Body =>
      'Viaggi di gruppo tiene traccia delle spese condivise e calcola chi deve quanto a chi. I saldi finali avvengono fuori da QuidSplit — tramite Revolut, Monzo, Starling Bank, PayPal o un normale bonifico nella tua app bancaria. Per facilitare i bonifici, l\'app può mostrare le coordinate del destinatario (solo se salvate nel profilo).';

  @override
  String termsVersionFooter(String version) {
    return 'Termini Versione $version • PaG Studio • Creato nel Regno Unito 🇬🇧';
  }

  @override
  String get termsHeaderReadOnlySubtitle => 'COME FUNZIONA QUIDSPLIT';

  @override
  String get termsHeaderAcceptSubtitle => 'LEGGI E ACCETTA PER CONTINUARE';

  @override
  String get termsCheckboxLabel =>
      'Capisco come funziona QuidSplit e accetto i Termini e le note legali qui sopra.';

  @override
  String get termsAcceptContinueButton => 'Accetta e continua';

  @override
  String get welcomeEnterDisplayName => 'Inserisci il tuo nome visualizzato.';

  @override
  String get welcomeEnterRecoveryKey => 'Inserisci la tua chiave di recupero.';

  @override
  String get welcomeRestoreAccountTitle => 'Ripristina account';

  @override
  String get welcomeTitle => 'Benvenuto';

  @override
  String get welcomeRestoreSubtitle =>
      'Incolla la tua chiave di recupero a 16 caratteri.';

  @override
  String get welcomeSubtitle => 'Come devono chiamarti i tuoi amici?';

  @override
  String get welcomeDisplayNameHint => 'Nome visualizzato (es. Paolo)';

  @override
  String get welcomeRestoreButton => 'Ripristina';

  @override
  String get welcomeCreateNewAccount =>
      'Non ho una chiave. Crea un nuovo account.';

  @override
  String get welcomeRestoreViaKey =>
      'Hai già un account? Ripristina con la chiave';

  @override
  String get supportBannerDefaultTitle =>
      'Ti piace QuidSplit senza pubblicità?';

  @override
  String get supportBannerDefaultSubtitle =>
      'Offri un caffè o una pinta al creatore indipendente';

  @override
  String get profileLanguageTitle => 'Lingua';

  @override
  String get profileSelectLanguageTitle => 'Seleziona lingua';
}
