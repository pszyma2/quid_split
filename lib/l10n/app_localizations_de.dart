// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'QuidSplit';

  @override
  String get aboutStudioTitle => 'Über PaG Studio';

  @override
  String get aboutCouldNotOpenLink => 'Link konnte nicht geöffnet werden';

  @override
  String get aboutViewOnAppStore => 'Im App Store ansehen';

  @override
  String get aboutGetItOnGooglePlay => 'Bei Google Play holen';

  @override
  String get aboutStudioSubtitle => 'Unabhängiges Mobile- & Web-Studio · UK';

  @override
  String get aboutStudioDescription =>
      'PaG Studio entwickelt praktische, datenschutzfreundliche Apps für den Alltag. Kein Ballast, keine unnötigen Anmeldungen — einfach zuverlässige Werkzeuge mit Sorgfalt gemacht.';

  @override
  String get aboutVisitWebsite => 'pagstudio.app besuchen';

  @override
  String get aboutOurOtherApps => 'Unsere weiteren Apps';

  @override
  String get aboutVintageOrganizerSubtitle =>
      'Klassischer Organizer & Notizbuch';

  @override
  String get aboutVintageOrganizerDescription =>
      'Ein zeitloser digitaler Organizer mit Adressbuch, Kalender und umfangreichem Notizbuch samt OCR-Scanner und Einkaufslisten — klassisch und durchdacht.';

  @override
  String get aboutPantryMasterSubtitle =>
      'Smarte Vorratskammer, Einkauf & Zutaten-Scanner';

  @override
  String get aboutPantryMasterDescription =>
      'Behalte Vorräte im Blick, teile Einkaufslisten in Echtzeit mit der Familie und scanne Barcodes oder Zutatenlisten für schnelle Gesundheits- und Sicherheitsinfos.';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonDelete => 'Löschen';

  @override
  String get historyTitle => 'Rechnungsverlauf';

  @override
  String get historyLoginRequired =>
      'Bitte melde dich an, um deinen Verlauf zu sehen.';

  @override
  String get historyFilterAll => 'Alle';

  @override
  String get historyFilterQuickSplit => 'Schnell-Split';

  @override
  String get historyFilterGroupTrips => 'Gruppenreisen';

  @override
  String get historyFilterTransfers => 'Überweisungen';

  @override
  String historyAllPaid(int paid, int total) {
    return 'Alle bezahlt ($paid/$total)';
  }

  @override
  String historyPartialPaid(int paid, int total, String amount) {
    return '$paid/$total bezahlt • $amount offen';
  }

  @override
  String historyQuickBillSplitSubtitle(String date) {
    return 'Schnell-Split • $date';
  }

  @override
  String get historyDefaultGroupTrip => 'Gruppenreise';

  @override
  String get historyOpenTrip => 'Offene Reise';

  @override
  String get historySettled => 'Beglichen';

  @override
  String historyPendingCount(int count) {
    return '$count ausstehend';
  }

  @override
  String historyGroupTripsSubtitle(String date) {
    return 'Gruppenreisen • $date';
  }

  @override
  String historyProviderQrTransfer(String provider) {
    return '$provider QR-Überweisung';
  }

  @override
  String get historyDirectQrTransfer => 'Direkte QR-Überweisung';

  @override
  String historyFreeBankTransferSubtitle(String date) {
    return 'Kostenlose Überweisung • $date';
  }

  @override
  String get historyQrGenerated => 'QR erstellt';

  @override
  String historyDeleteGroupConfirm(String title) {
    return 'Dadurch wird die beglichene Gruppe „$title“ samt aller Ausgaben dauerhaft aus Verlauf und Archiv gelöscht. Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String historyDeleteQuickSplitConfirm(String title) {
    return '„$title“ aus gespeicherten Rechnungen und Verlauf entfernen?';
  }

  @override
  String historyDeleteTransferConfirm(String title) {
    return '„$title“ aus deinem Überweisungsverlauf entfernen?';
  }

  @override
  String historyDeleteTitle(String title) {
    return '„$title“ löschen?';
  }

  @override
  String get historyEntryDeleted => 'Eintrag aus dem Verlauf gelöscht.';

  @override
  String historyErrorDeleting(String error) {
    return 'Fehler beim Löschen: $error';
  }

  @override
  String get historyEmptyTitle => 'Hier ist noch nichts.';

  @override
  String get historyEmptySubtitle =>
      'Gespeicherte Schnell-Rechnungen, Gruppenreisen und QR-Überweisungen erscheinen hier.';

  @override
  String get historyDeleteTooltip => 'Eintrag löschen';

  @override
  String get lockSecuredConnection => 'Gesicherte Verbindung';

  @override
  String get lockAuthenticating => 'Authentifizierung...';

  @override
  String get lockLocalizedReason =>
      'Bitte authentifiziere dich, um QuidSplit zu öffnen';

  @override
  String get lockAuthError => 'Authentifizierungsfehler. Erneut versuchen.';

  @override
  String get lockAuthFailed =>
      'Authentifizierung fehlgeschlagen. Erneut versuchen.';

  @override
  String get lockTitle => 'QuidSplit gesperrt';

  @override
  String get lockUnlockButton => 'Entsperren';

  @override
  String get commonRemove => 'Entfernen';

  @override
  String commonError(String error) {
    return 'Fehler: $error';
  }

  @override
  String bankTitle(String regionCode) {
    return 'Bankdaten ($regionCode)';
  }

  @override
  String get bankSafeTitle => '100% sicher';

  @override
  String get bankSafeDescription =>
      'QuidSplit greift niemals auf dein Geld zu. Deine Daten werden nur Mitgliedern deiner Gruppen angezeigt, damit sie deine Überweisungsdaten kopieren oder deinen Zahlungs-QR-Code scannen können.';

  @override
  String bankYourDetailsTitle(String flag, String regionCode) {
    return 'Deine Empfangsdaten ($flag $regionCode)';
  }

  @override
  String get bankEditButton => 'Bearbeiten / Zahlungslink hinzufügen';

  @override
  String get bankRemoveButton => 'Zahlungsdaten entfernen';

  @override
  String get bankInstantLinkTitle => 'Direktzahlungslink für QR (Optional)';

  @override
  String get bankInstantLinkSubtitle =>
      'Wähle deinen Anbieter und füge deinen Zahlungslink ein, um einen scanbaren QR-Code zu erstellen.';

  @override
  String bankProviderLinkLabel(String provider) {
    return '$provider-Zahlungslink';
  }

  @override
  String get bankSaveButton => 'Daten sicher speichern';

  @override
  String bankInvalidProviderLink(String provider) {
    return 'Gib einen gültigen $provider-Link ein.';
  }

  @override
  String get bankEnterUkOrLink =>
      'Gib deine UK-Bankdaten oder einen Zahlungslink ein.';

  @override
  String get bankSortCodeLengthError => 'Sort Code muss 6 Ziffern haben.';

  @override
  String get bankAccountNumberLengthError =>
      'Kontonummer muss 8 Ziffern haben.';

  @override
  String get bankEnterPlOrLink =>
      'Gib deine BLIK-Telefonnummer, Kontonummer oder einen Zahlungslink ein.';

  @override
  String get bankBlikLengthError =>
      'BLIK-Telefonnummer muss 9 Ziffern haben (z. B. 600123456).';

  @override
  String get bankNrbLengthError =>
      'Polnische Kontonummer (NRB) muss 26 Ziffern haben.';

  @override
  String get bankEnterEuOrLink => 'Gib deine IBAN oder einen Zahlungslink ein.';

  @override
  String get bankIbanInvalidError =>
      'Gib eine gültige IBAN ein (z. B. DE89370400440532013000).';

  @override
  String get bankDetailsSaved => 'Zahlungsdaten sicher gespeichert.';

  @override
  String bankErrorSaving(String error) {
    return 'Fehler beim Speichern: $error';
  }

  @override
  String get bankRemoveDialogTitle => 'Zahlungsdaten entfernen?';

  @override
  String get bankRemoveDialogContent =>
      'Dadurch werden deine Empfangs-Bankdaten und dein Zahlungslink für diese Region dauerhaft gelöscht. Du kannst sie jederzeit wieder hinzufügen.';

  @override
  String get bankDetailsRemoved => 'Zahlungsdaten entfernt.';

  @override
  String get bankSummarySortCode => 'SORT CODE';

  @override
  String get bankSummaryAccountNumber => 'KONTONUMMER';

  @override
  String get bankSummaryBlikPhone => 'BLIK-TELEFONNUMMER';

  @override
  String get bankSummaryNrb => 'KONTONUMMER (NRB)';

  @override
  String get bankSummaryAccountHolder => 'KONTOINHABER';

  @override
  String get bankSummaryIban => 'IBAN (SEPA)';

  @override
  String bankSummaryProviderLink(String provider) {
    return '$provider-ZAHLUNGSLINK (QR)';
  }

  @override
  String get bankPlSectionTitle => 'BLIK & Polnische Überweisung';

  @override
  String get bankBlikPhoneLabel => 'Telefonnummer für BLIK';

  @override
  String get bankNrbLabel => 'Kontonummer NRB (Optional)';

  @override
  String get bankNrbHint => '26 Ziffern';

  @override
  String get bankEuSectionTitle => 'SEPA-Überweisung (IBAN)';

  @override
  String get bankAccountHolderLabel => 'Name des Kontoinhabers';

  @override
  String get bankAccountHolderHint => 'z. B. Max Mustermann';

  @override
  String get bankIbanLabel => 'IBAN';

  @override
  String get bankUkSectionTitle => 'UK-Überweisung (Optional)';

  @override
  String get bankSortCodeLabel => 'Sort Code';

  @override
  String get bankAccountNumberLabel => 'Kontonummer';

  @override
  String get transferSessionRestart =>
      'Benutzersitzung nicht gefunden. Bitte App neu starten.';

  @override
  String transferDbError(String error) {
    return 'Datenbankfehler: $error';
  }

  @override
  String get transferSessionNotFound => 'Benutzersitzung nicht gefunden.';

  @override
  String get transferNoPaymentDetails =>
      'Keine Zahlungsdaten gefunden. Füge deinen Zahlungslink, BLIK oder IBAN unter Profil & Einstellungen -> Bankdaten hinzu.';

  @override
  String get transferEnterAmount => 'Bitte gib einen Betrag ein.';

  @override
  String get transferEnterValidAmount => 'Bitte gib einen gültigen Betrag ein.';

  @override
  String get transferNoDetailsSet => 'Keine Zahlungsdaten hinterlegt';

  @override
  String transferActiveLinkProvider(String provider) {
    return 'Aktiver Link: $provider';
  }

  @override
  String get transferActivePaymentLink => 'Aktiver Zahlungslink';

  @override
  String get transferActiveSepaIban => 'Aktive SEPA-IBAN (EPC QR)';

  @override
  String transferActiveBlik(String phone) {
    return 'Aktives BLIK: $phone';
  }

  @override
  String transferTitle(String regionCode) {
    return 'Freundes-Überweisung ($regionCode)';
  }

  @override
  String get transferHistoryButton => 'Verlauf';

  @override
  String get transferHeading => 'Kostenlose Überweisung';

  @override
  String get transferSubheading =>
      'Direkte Überweisung über deine gespeicherten Zahlungsdaten. Ohne Limits, ohne Gebühren.';

  @override
  String get transferUnlimited => 'Unbegrenzt';

  @override
  String transferAmountLabel(String symbol) {
    return 'Betrag ($symbol)';
  }

  @override
  String get transferGenerateQrButton => 'Kostenlosen QR-Code erstellen';

  @override
  String get transferScanSepaQr => 'Mit EU-Banking-App scannen (SEPA QR)';

  @override
  String get transferScanCamera => 'Mit Handykamera scannen';

  @override
  String get transferBlikPhoneTitle => 'BLIK na telefon';

  @override
  String get transferBlikCopied => 'BLIK-Telefonnummer kopiert!';

  @override
  String get transferCopyPhone => 'Nummer kopieren';

  @override
  String get transferAmountCopied => 'Betrag kopiert!';

  @override
  String get transferCopyAmount => 'Betrag kopieren';

  @override
  String get transferZeroCommission => '0% Gebühren. Sofortüberweisung.';

  @override
  String transferCurrencyLabel(String currency) {
    return 'Währung: $currency';
  }

  @override
  String get transferDoneReset => 'Fertig / Zurücksetzen';

  @override
  String get transferDeleteDialogTitle => 'Überweisung löschen?';

  @override
  String get transferDeleteDialogContent =>
      'Diesen QR-Überweisungseintrag aus dem Verlauf entfernen?';

  @override
  String get transferHistoryTitle => 'Überweisungsverlauf';

  @override
  String get transferHistoryLoginRequired =>
      'Bitte melde dich an, um den Verlauf zu sehen.';

  @override
  String get transferHistoryLoadError => 'Fehler beim Laden der Überweisungen.';

  @override
  String get transferHistoryEmpty => 'Noch keine QR-Überweisungen.';

  @override
  String get transferDeleteTooltip => 'Überweisung löschen';

  @override
  String get commonUnknown => 'Unbekannt';

  @override
  String get commonAdd => 'Hinzufügen';

  @override
  String get commonSave => 'Speichern';

  @override
  String get commonClose => 'Schließen';

  @override
  String get commonShare => 'Teilen';

  @override
  String get groupCurrencyGbp => 'Britisches Pfund (£)';

  @override
  String get groupCurrencyPln => 'Polnischer Złoty (zł)';

  @override
  String get groupCurrencyEur => 'Euro (€)';

  @override
  String get groupTripCurrency => 'Reisewährung';

  @override
  String groupErrorUpdatingCurrency(String error) {
    return 'Fehler beim Ändern der Währung: $error';
  }

  @override
  String groupPersonAdded(String name) {
    return '$name zur Gruppe hinzugefügt!';
  }

  @override
  String groupErrorAddingPerson(String error) {
    return 'Fehler beim Hinzufügen: $error';
  }

  @override
  String get groupAddPerson => 'Person hinzufügen';

  @override
  String get groupAddPersonHint =>
      'Füge jemanden ohne App hinzu. Du kannst dieser Person später Ausgaben zuweisen.';

  @override
  String get groupFriendNameLabel => 'Name (z. B. Anna)';

  @override
  String get groupAddNewExpense => 'Neue Ausgabe hinzufügen';

  @override
  String get groupExpenseWhatForHint => 'Wofür? (z. B. Pizza, Taxi)';

  @override
  String get groupWhoPaid => 'Wer hat bezahlt?';

  @override
  String groupErrorAddingExpense(String error) {
    return 'Fehler beim Hinzufügen der Ausgabe: $error';
  }

  @override
  String get groupEditDeleteExpense => 'Ausgabe bearbeiten / löschen';

  @override
  String get groupExpenseWhatFor => 'Wofür?';

  @override
  String get groupExpenseDeleted => 'Ausgabe erfolgreich gelöscht';

  @override
  String groupErrorDeletingExpense(String error) {
    return 'Fehler beim Löschen der Ausgabe: $error';
  }

  @override
  String get groupExpenseUpdated => 'Ausgabe erfolgreich aktualisiert';

  @override
  String groupErrorUpdatingExpense(String error) {
    return 'Fehler beim Aktualisieren der Ausgabe: $error';
  }

  @override
  String get groupSettledSuccess => 'Gruppe erfolgreich abgerechnet!';

  @override
  String groupErrorSettling(String error) {
    return 'Fehler beim Abrechnen der Gruppe: $error';
  }

  @override
  String get groupUserNoAccount => 'Dieser Benutzer hat kein Konto.';

  @override
  String groupNoBankDetails(String name) {
    return 'Keine Bankdaten für $name gespeichert.';
  }

  @override
  String groupShareSettlementHeader(String amount, String name) {
    return 'QuidSplit-Abrechnung: $amount an $name.';
  }

  @override
  String groupSharePayOnline(String link) {
    return 'Online bezahlen: $link';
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
    return 'Empfänger: $name';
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
    return 'Konto: $account';
  }

  @override
  String groupPayUser(String name) {
    return '$name bezahlen';
  }

  @override
  String get groupBlikHeading => 'BLIK NA TELEFON';

  @override
  String get groupBlikPhoneCopied => 'BLIK-Nummer kopiert!';

  @override
  String get groupNrbCopied => 'NRB kopiert!';

  @override
  String get groupSepaEpcQrCode => 'SEPA EPC QR-Code';

  @override
  String get groupIbanCopied => 'IBAN kopiert!';

  @override
  String get groupCopySortCode => 'Sort Code kopieren';

  @override
  String get groupSortCodeCopied => 'Sort Code kopiert!';

  @override
  String get groupCopyAccountNumber => 'Kontonummer kopieren';

  @override
  String get groupAccountNumberCopied => 'Kontonummer kopiert!';

  @override
  String get groupCopyForWhatsapp => 'Für WhatsApp / SMS kopieren';

  @override
  String get groupPaymentMessageCopied =>
      'Nachricht kopiert! Füge sie in WhatsApp oder SMS ein.';

  @override
  String groupSummaryHeadingName(String tripName) {
    return 'QuidSplit — $tripName';
  }

  @override
  String groupSummaryHeadingPin(String pin) {
    return 'QuidSplit — Reiseübersicht (PIN: $pin)';
  }

  @override
  String groupSummaryTotalSpent(String amount, String people) {
    return 'Gesamtausgaben: $amount ($people)';
  }

  @override
  String groupSummaryPerPerson(String amount) {
    return 'Anteil pro Person: $amount';
  }

  @override
  String get groupSummaryWhoPaid => 'Wer hat bezahlt:';

  @override
  String get groupSummaryFinalSettlement => 'Endabrechnung:';

  @override
  String get groupSummaryEveryoneEven =>
      'Alle sind quitt — keine Überweisungen nötig!';

  @override
  String get groupSummaryPaidSuffix => ' (Bezahlt)';

  @override
  String groupErrorSharingSummary(String error) {
    return 'Fehler beim Teilen der Übersicht: $error';
  }

  @override
  String get groupTotalSpentLabel => 'GESAMT AUSGEGEBEN';

  @override
  String groupExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ausgaben',
      one: '1 Ausgabe',
    );
    return '$_temp0';
  }

  @override
  String get groupPerPersonLabel => 'PRO PERSON';

  @override
  String groupPersonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Personen',
      one: '1 Person',
    );
    return '$_temp0';
  }

  @override
  String get groupWhoPaidWhat => 'Wer hat was bezahlt';

  @override
  String get groupFinalSettlement => 'Endabrechnung';

  @override
  String get groupSettledEven => 'Gruppe abgerechnet! Alle sind quitt.';

  @override
  String groupMustPay(String fromName, String toName) {
    return '$fromName zahlt an $toName';
  }

  @override
  String get groupPaymentDetailsTooltip => 'Zahlungsdetails';

  @override
  String get groupAddExpense => 'Ausgabe hinzufügen';

  @override
  String get groupSettleUpButton => 'Gruppe abrechnen';

  @override
  String groupOnlyAdminCanSettle(String adminName) {
    return 'Nur der Gruppen-Admin ($adminName) kann diese Reise abrechnen und schließen.';
  }

  @override
  String get groupDashboardTitle => 'Gruppen-Übersicht';

  @override
  String get groupErrorLoadingData => 'Fehler beim Laden der Gruppendaten.';

  @override
  String get groupNotFound => 'Gruppe nicht gefunden.';

  @override
  String get groupPinLabel => 'Gruppen-PIN';

  @override
  String groupAdminBadge(String adminName, String currencyCode) {
    return 'Admin: $adminName • $currencyCode';
  }

  @override
  String get groupSettledClosedBadge => 'ABGERECHNET & GESCHLOSSEN';

  @override
  String get groupErrorLoadingExpenses => 'Fehler beim Laden der Ausgaben.';

  @override
  String get groupNoExpensesYet => 'Noch keine Ausgaben. Füge die erste hinzu!';

  @override
  String get groupCannotEditSettled =>
      'Ausgaben in einer abgerechneten Gruppe können nicht bearbeitet werden.';

  @override
  String groupPaidByTapToEdit(String name) {
    return 'Bezahlt von: $name (Tippen zum Bearbeiten)';
  }

  @override
  String groupPaidBy(String name) {
    return 'Bezahlt von: $name';
  }

  @override
  String get gatewayEnterGroupName => 'Bitte gib einen Gruppennamen ein.';

  @override
  String gatewayGroupCreated(String groupName) {
    return 'Gruppe „$groupName“ erfolgreich erstellt!';
  }

  @override
  String get gatewayPinLengthError => 'PIN muss genau 6 Zeichen lang sein.';

  @override
  String get gatewayJoinedSuccess => 'Gruppe erfolgreich beigetreten!';

  @override
  String get gatewayTitle => 'Gruppe einrichten';

  @override
  String get gatewayStartNewGroup => 'Neue Gruppe starten';

  @override
  String get gatewayStartNewGroupSubtitle =>
      'Gib deiner Reise oder deinem Abend einen Namen, damit du ihn später leicht findest.';

  @override
  String get gatewayGroupNameHint => 'z. B. Spanien 2026, Freitagspub...';

  @override
  String get gatewayCreateButton => 'Neue Gruppe erstellen';

  @override
  String get gatewayOrDivider => 'ODER';

  @override
  String get gatewayJoinExistingGroup => 'Bestehender Gruppe beitreten';

  @override
  String get gatewayJoinExistingSubtitle =>
      'Gib die 6-stellige PIN des Gruppenerstellers ein.';

  @override
  String get gatewayJoinButton => 'Gruppe beitreten';

  @override
  String get homeSelectRegionCurrency => 'Region & Währung wählen';

  @override
  String get homeHeroTitle => 'Was möchtest du tun?';

  @override
  String get homeHeroSubtitle =>
      'Wähle aus, wie du heute Rechnungen teilen oder begleichen möchtest.';

  @override
  String get homeQuickSplitBadge => 'OCR • POSTEN FÜR POSTEN';

  @override
  String get homeQuickSplitTitle => 'Schnell-Split';

  @override
  String get homeQuickSplitSubtitle =>
      'Beleg scannen, Speisen & Getränke zuweisen, Trinkgeld hinzufügen und QR-Übersicht teilen.';

  @override
  String get homeTransferBadge => '0% GEBÜHR • UNBEGRENZT';

  @override
  String get homeTransferTitle => 'Kostenlose Überweisung';

  @override
  String get homeTransferSubtitle =>
      'Erstelle sofort einen QR-Code für Revolut, Starling, Monzo oder PayPal.';

  @override
  String get homeGroupsBadge => 'GETEILT • UNBEGRENZT';

  @override
  String get homeGroupsTitle => 'Gruppenreisen';

  @override
  String get homeGroupsSubtitle =>
      'Erstelle oder tritt einer Gruppe für Runden, Urlaub und gemeinsame Ausgaben bei.';

  @override
  String get homeHistoryBadge => 'ALLES AN EINEM ORT';

  @override
  String get homeHistoryTitle => 'Rechnungsverlauf';

  @override
  String get homeHistorySubtitle =>
      'Alle gespeicherten Rechnungen, Gruppenreisen und QR-Überweisungen im Überblick.';

  @override
  String get homeFooterCredit => 'PaG Studio • Made in the UK 🇬🇧';

  @override
  String get homeHeaderTagline => 'SCHNELL & EINFACH ABRECHNEN';

  @override
  String get commonContinue => 'Weiter';

  @override
  String get commonApply => 'Anwenden';

  @override
  String get liveTableCurrency => 'Tischwährung';

  @override
  String liveErrorUpdatingCurrency(String error) {
    return 'Währung konnte nicht aktualisiert werden: $error';
  }

  @override
  String liveShareHeader(String title, String code) {
    return 'QuidSplit Live — $title (Code: $code)';
  }

  @override
  String liveShareTransfer(String from, String to, String amount) {
    return 'Überweisung: $from schuldet $to $amount';
  }

  @override
  String liveShareItemsBreakdown(String name) {
    return 'Aufschlüsselung für $name:';
  }

  @override
  String liveShareTipShare(String amount) {
    return '- Trinkgeld / Serviceanteil: $amount';
  }

  @override
  String liveSharePaidOutOfPocket(String amount) {
    return '- Selbst ausgelegt: $amount';
  }

  @override
  String get liveShareWhoOwesWhom => 'Wer schuldet wem:';

  @override
  String get liveSharePaidVsShare => 'Bezahlt vs. Anteil:';

  @override
  String liveSharePersonPaidVsShare(String person, String paid, String share) {
    return '- $person: Bezahlt $paid | Anteil $share';
  }

  @override
  String liveSharePayHostOnline(String hostName, String link) {
    return '$hostName online bezahlen: $link';
  }

  @override
  String get liveSepaBankTransferQr => 'SEPA-Überweisung QR (EPC)';

  @override
  String get liveAddOneItemBeforeSave =>
      'Füge mindestens einen Posten hinzu, bevor du speicherst.';

  @override
  String liveSavedToSavedBills(String title) {
    return '„$title“ unter Gespeicherte Rechnungen gesichert!';
  }

  @override
  String liveUpdatedInSavedBills(String title) {
    return '„$title“ in Gespeicherte Rechnungen aktualisiert!';
  }

  @override
  String liveErrorSavingBill(String error) {
    return 'Rechnung konnte nicht gespeichert werden: $error';
  }

  @override
  String liveInviteShareText(String title, String code) {
    return 'Tritt unserer Live-Rechnung „$title“ auf QuidSplit bei!\nTischcode: $code';
  }

  @override
  String liveTableCodeTitle(String code) {
    return 'Tischcode: $code';
  }

  @override
  String get liveInviteDescription =>
      'Freunde können diesen Code in QuidSplit eingeben, um ihre eigenen Posten live anzutippen.';

  @override
  String get liveShareTableCode => 'Tischcode teilen';

  @override
  String get liveCopyCode => 'Code kopieren';

  @override
  String get liveTableCodeCopied => 'Tischcode kopiert!';

  @override
  String liveSettlementAndPay(String hostName) {
    return 'Abrechnung & $hostName bezahlen';
  }

  @override
  String get liveScanQrPaymentLink =>
      'QR-Code scannen, um Zahlungslink zu öffnen';

  @override
  String get livePaidVsShareSummary => 'Übersicht: Bezahlt vs. Anteil';

  @override
  String livePaidAndShareRow(String paid, String share) {
    return 'Bezahlt $paid • Anteil $share';
  }

  @override
  String get liveShareSettlementDetails => 'Abrechnung & Details teilen';

  @override
  String get liveCopySettlementText => 'Abrechnungstext kopieren';

  @override
  String get liveSettlementCopied => 'Abrechnung kopiert!';

  @override
  String get liveWhoPaidReceiptTitle => 'Wer hat diesen Beleg bezahlt?';

  @override
  String get liveWhoPaidReceiptSubtitle =>
      'Wähle aus, wer diese Runde / Rechnung bezahlt hat, damit alles automatisch berechnet wird:';

  @override
  String get liveOrTypeAnotherName => 'Oder anderen Namen eingeben';

  @override
  String get liveScanNoItemsError =>
      'Posten konnten nicht klar erkannt werden. Versuche besseres Licht oder füge sie manuell hinzu.';

  @override
  String liveScanAddedItems(int count, String payer) {
    return '$count Posten hinzugefügt (bezahlt von $payer)!';
  }

  @override
  String liveErrorScanningReceipt(String error) {
    return 'Fehler beim Scannen des Belegs: $error';
  }

  @override
  String get liveAddReceipt => 'Beleg hinzufügen';

  @override
  String get liveTakePhoto => 'Foto aufnehmen';

  @override
  String get liveTakePhotoSubtitle =>
      'Scanne eine Pub-Runde oder Restaurantrechnung';

  @override
  String get liveChooseGallery => 'Aus Galerie wählen';

  @override
  String get liveChooseGallerySubtitle => 'Vorhandenes Belegfoto auswählen';

  @override
  String get liveScanTip =>
      'Tipp: Prüfe gescannte Posten immer gegen die Gesamtsumme — Knicke, Blendung oder schwacher Druck können einzelne Ziffern verfälschen. Tippe zum Bearbeiten.';

  @override
  String get liveAddRoundItem => 'Runde / Posten hinzufügen';

  @override
  String get liveEditItem => 'Posten bearbeiten';

  @override
  String get liveItemRoundHint => 'Posten / Runde (z. B. 3 Bier, Ente)';

  @override
  String livePriceDiscountHint(String symbol) {
    return 'Preis ($symbol) — Minus für Rabatt';
  }

  @override
  String get livePaidByLabel => 'Bezahlt von:';

  @override
  String liveErrorDeletingItem(String error) {
    return 'Fehler beim Löschen des Postens: $error';
  }

  @override
  String liveRoundReceiptLabel(int count) {
    return 'Runde / Beleg $count';
  }

  @override
  String liveErrorSavingItem(String error) {
    return 'Fehler beim Speichern des Postens: $error';
  }

  @override
  String get liveCustomTipTitle => 'Eigenes Trinkgeld / Service';

  @override
  String liveErrorUpdatingTip(String error) {
    return 'Fehler beim Aktualisieren des Trinkgelds: $error';
  }

  @override
  String liveBreakdownFor(String name) {
    return 'Aufschlüsselung für $name';
  }

  @override
  String get liveTipServiceCharge => 'Trinkgeld / Service';

  @override
  String get liveAlreadyPaidOutOfPocket => 'Bereits selbst ausgelegt';

  @override
  String get liveScanQrPayOnline => 'QR scannen zum Online-Bezahlen';

  @override
  String get liveShareSettlementBreakdown => 'Abrechnung & Details teilen';

  @override
  String get liveCopyText => 'Text kopieren';

  @override
  String get liveCloseTableTitle => 'Live-Tisch schließen?';

  @override
  String get liveCloseTableContent =>
      'Durch das Schließen wird die Rechnung gesperrt. Niemand kann mehr Posten ändern, aber alle sehen weiterhin die Endabrechnung.';

  @override
  String liveErrorClosingSession(String error) {
    return 'Fehler beim Schließen der Sitzung: $error';
  }

  @override
  String get liveCloseSessionButton => 'Sitzung schließen';

  @override
  String get liveTableSplitTitle => 'Live-Tisch-Split';

  @override
  String get liveSessionNotFound =>
      'Diese Live-Tisch-Sitzung wurde nicht gefunden oder ist abgelaufen.';

  @override
  String get liveCloseSessionTooltip => 'Live-Sitzung schließen';

  @override
  String get liveSessionClosed => 'Sitzung geschlossen';

  @override
  String liveSyncActive(String name) {
    return 'Live-Sync aktiv • Du bist $name';
  }

  @override
  String get liveHostModeSubtitle =>
      'Gastgeber-Modus • Belege scannen, Runden hinzufügen, Posten bearbeiten & Zahlungen abhaken';

  @override
  String get liveGuestModeSubtitle =>
      'Gast-Modus • Tippe deine Posten an oder füge eine bezahlte Runde hinzu';

  @override
  String get liveShareCodePrompt =>
      'Teile diesen Code, damit andere beitreten können:';

  @override
  String get liveAddItem => 'Posten hinzufügen';

  @override
  String liveUnassignedWarning(String amount) {
    return 'Nicht zugewiesene Posten: $amount — tippe unten auf die Namen.';
  }

  @override
  String get liveEmptyTableHint =>
      'Der Tisch ist offen! Füge eine Runde hinzu oder scanne einen Beleg, sobald du bereit bist.';

  @override
  String liveItemReceiptPaidBy(String receiptLabel, String payer) {
    return '$receiptLabel • Bezahlt von $payer';
  }

  @override
  String liveErrorUpdatingItem(String error) {
    return 'Fehler beim Aktualisieren des Postens: $error';
  }

  @override
  String get liveServiceChargeTip => 'Service / Trinkgeld';

  @override
  String liveCustomCurrency(String symbol) {
    return 'Eigener Betrag ($symbol)';
  }

  @override
  String get liveSettlementsTitle => 'Live-Abrechnungen';

  @override
  String liveTotalLabel(String amount) {
    return 'Gesamt: $amount';
  }

  @override
  String get liveAllSquare =>
      'Alles ausgeglichen! Weise oben Posten zu, um zu sehen, wer wem etwas schuldet.';

  @override
  String liveTransferOwes(String from, String to) {
    return '$from schuldet $to';
  }

  @override
  String get liveSettledTapDetails => 'Beglichen • Tippen für Details';

  @override
  String get liveTapForBreakdown => 'Tippen für Details, QR & Teilen';

  @override
  String liveErrorUpdatingSettlement(String error) {
    return 'Fehler beim Aktualisieren der Abrechnung: $error';
  }

  @override
  String get livePaidVsShareBreakdown => 'Übersicht: Bezahlt vs. Anteil';

  @override
  String get liveShowPaymentQrButton =>
      'Zahlungs-QR, Übersicht & Teilen anzeigen';

  @override
  String get liveSaveToSavedBills => 'In Gespeicherte Rechnungen sichern';

  @override
  String get liveUpdateSavedBill => 'Gespeicherte Rechnung aktualisieren';

  @override
  String get liveScanningReceipt => 'Beleg wird gescannt...';

  @override
  String get myGroupsTitle => 'Meine Gruppenreisen';

  @override
  String get myGroupsArchiveButton => 'Archiv';

  @override
  String get myGroupsNewJoinButton => 'Neu / Beitreten';

  @override
  String get myGroupsArchivedTitle => 'Archivierte Reisen';

  @override
  String myGroupsRenamedSuccess(String name) {
    return 'Gruppe umbenannt in „$name“.';
  }

  @override
  String myGroupsErrorRenaming(String error) {
    return 'Fehler beim Umbenennen der Gruppe: $error';
  }

  @override
  String get myGroupsDeleteConfirmContent =>
      'Dadurch werden diese geschlossene Reise und alle ihre Ausgaben dauerhaft aus dem Archiv gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get myGroupsDeletedSuccess => 'Reise aus dem Archiv gelöscht.';

  @override
  String myGroupsErrorDeleting(String error) {
    return 'Fehler beim Löschen der Reise: $error';
  }

  @override
  String get myGroupsErrorLoading => 'Fehler beim Laden der Gruppen';

  @override
  String get myGroupsArchiveEmpty => 'Das Archiv ist leer.';

  @override
  String get myGroupsNoActiveTrips => 'Keine aktiven Reisen.';

  @override
  String get myGroupsUnknownTrip => 'Unbekannte Reise';

  @override
  String myGroupsPinLabel(String pin) {
    return 'PIN: $pin';
  }

  @override
  String get myGroupsRenameTitle => 'Gruppe umbenennen';

  @override
  String get myGroupsDeleteTooltip => 'Gruppe löschen';

  @override
  String get myGroupsRenameHint => 'Neuen Gruppennamen eingeben';

  @override
  String get profileUnknownUser => 'Unbekannter Benutzer';

  @override
  String get profileKeyNotFound => 'FEHLER: Schlüssel nicht gefunden';

  @override
  String get profileDbReset => 'Datenbank zurückgesetzt (Bitte abmelden)';

  @override
  String get profileErrorLoading => 'Fehler beim Laden des Profils';

  @override
  String profileCopiedToClipboard(String type) {
    return '$type in die Zwischenablage kopiert';
  }

  @override
  String get profileDeleteAccountTitle => 'Konto löschen?';

  @override
  String get profileDeleteAccountContent =>
      'Dadurch wird dein Benutzerprofil dauerhaft gelöscht und du wirst aus allen aktiven Reisen entfernt. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get profileDeletePermanently => 'Dauerhaft löschen';

  @override
  String get profileTitle => 'Profil & Einstellungen';

  @override
  String get profileDisplayName => 'Anzeigename';

  @override
  String get profileRecoveryKey => 'Wiederherstellungsschlüssel';

  @override
  String get profileRecoveryKeyHint =>
      'Bewahre diesen Schlüssel sicher auf. Du brauchst ihn, um dein Konto auf einem neuen Handy wiederherzustellen.';

  @override
  String get profileRegionCurrency => 'Region & Währung';

  @override
  String get profileBankDetails => 'Bankdaten';

  @override
  String get profileBankDetailsSubtitle =>
      'Konto für eingehende Zahlungen verwalten';

  @override
  String get profileTermsTitle => 'Nutzungsbedingungen & Hinweis';

  @override
  String get profileTermsSubtitle =>
      'Wie QuidSplit funktioniert & Zahlungsregeln';

  @override
  String get profileAboutStudioSubtitle =>
      'Unsere Geschichte, Website & weitere Apps';

  @override
  String get profileLogOut => 'Abmelden';

  @override
  String get profileDeleteAccount => 'Konto löschen';

  @override
  String quickSplitDefaultBillTitle(String date) {
    return 'Rechnung - $date';
  }

  @override
  String get quickSplitStartLiveTitle => 'Live-Tisch starten';

  @override
  String get quickSplitGoLive => 'Live gehen';

  @override
  String get quickSplitDefaultHost => 'Gastgeber';

  @override
  String get quickSplitReceiptOne => 'Beleg 1';

  @override
  String quickSplitErrorStartingLive(String error) {
    return 'Live-Tisch konnte nicht gestartet werden: $error';
  }

  @override
  String get quickSplitJoinLiveTitle => 'Live-Tisch beitreten';

  @override
  String get quickSplitTableCodeLabel => '6-stelliger Tischcode';

  @override
  String get quickSplitTableCodeHint => 'z. B. X7K9P2';

  @override
  String get quickSplitScanQr => 'QR scannen';

  @override
  String get quickSplitYourNameLabel => 'Dein Name';

  @override
  String get quickSplitYourNameHint => 'z. B. Anna, Markus';

  @override
  String get quickSplitEnterCodeAndName =>
      'Gib den Tischcode und deinen Namen ein.';

  @override
  String get quickSplitJoinButton => 'Beitreten';

  @override
  String get quickSplitSaveBill => 'Rechnung speichern';

  @override
  String quickSplitSavedSuccess(String title) {
    return '„$title“ gespeichert! Verfolge Zahlungen jederzeit unter Gespeicherte Rechnungen.';
  }

  @override
  String quickSplitErrorSavingBill(String error) {
    return 'Fehler beim Speichern der Rechnung: $error';
  }

  @override
  String get quickSplitUpdatedSuccess => 'Gespeicherte Rechnung aktualisiert!';

  @override
  String quickSplitErrorUpdatingBill(String error) {
    return 'Fehler beim Aktualisieren der Rechnung: $error';
  }

  @override
  String get quickSplitRenameSavedBill => 'Gespeicherte Rechnung umbenennen';

  @override
  String quickSplitRenamedSuccess(String title) {
    return 'Umbenannt in „$title“.';
  }

  @override
  String quickSplitErrorRenamingBill(String error) {
    return 'Fehler beim Umbenennen: $error';
  }

  @override
  String quickSplitErrorUpdatingPayment(String error) {
    return 'Fehler beim Aktualisieren des Zahlungsstatus: $error';
  }

  @override
  String get quickSplitStartNewBillTitle => 'Neue Rechnung starten?';

  @override
  String get quickSplitClearBillTitle => 'Aktuelle Rechnung leeren?';

  @override
  String quickSplitStartNewBillContent(String title) {
    return 'Der Bildschirm wird für eine neue Rechnung geleert. Deine gespeicherte Rechnung „$title“ bleibt sicher erhalten.';
  }

  @override
  String get quickSplitClearBillContent =>
      'Alle Posten werden entfernt und die Rechnung wird zurückgesetzt.';

  @override
  String get quickSplitNewBillButton => 'Neue Rechnung';

  @override
  String get quickSplitClearButton => 'Leeren';

  @override
  String get quickSplitNewReceiptScanned => 'Neuer Beleg gescannt';

  @override
  String quickSplitFoundItemsPrompt(int count) {
    return '$count Posten gefunden. Möchtest du die aktuelle Rechnung ersetzen oder die Posten hinzufügen?';
  }

  @override
  String get quickSplitAddToCurrent => 'Hinzufügen';

  @override
  String get quickSplitReplaceBill => 'Rechnung ersetzen';

  @override
  String quickSplitScannedItemsSuccess(int count) {
    return '$count Posten gescannt! Tippe unten auf die Namen zum Zuweisen.';
  }

  @override
  String get quickSplitScanReceipt => 'Beleg scannen';

  @override
  String get quickSplitTakePhotoSubtitle =>
      'Kamera zum Scannen des Papierbelegs nutzen';

  @override
  String get quickSplitFriendNameHint => 'Name (z. B. Anna, Markus)';

  @override
  String quickSplitAlreadyAtTable(String name) {
    return '$name sitzt bereits am Tisch.';
  }

  @override
  String get quickSplitItemNameHint => 'Artikelname (z. B. Pizza Margherita)';

  @override
  String quickSplitShareHeadingNamed(String title, String person) {
    return 'QuidSplit ($title) — Aufschlüsselung für $person:';
  }

  @override
  String quickSplitShareHeadingDefault(String person) {
    return 'QuidSplit-Rechnungsaufschlüsselung für $person:';
  }

  @override
  String quickSplitSplitWays(int count) {
    return ' (durch $count geteilt)';
  }

  @override
  String quickSplitShareTipLine(String amount) {
    return '- Service / Trinkgeld: $amount';
  }

  @override
  String quickSplitTotalToPay(String name, String amount) {
    return 'Gesamtbetrag an $name: $amount';
  }

  @override
  String quickSplitPersonShareTitle(String person) {
    return 'Anteil von $person';
  }

  @override
  String get quickSplitShareBreakdownWhatsapp =>
      'Aufschlüsselung teilen (WhatsApp / SMS)';

  @override
  String get quickSplitBreakdownCopied => 'Aufschlüsselung kopiert!';

  @override
  String get quickSplitSavedButton => 'Gespeichert';

  @override
  String get quickSplitStartNewBillTooltip => 'Neue Rechnung starten';

  @override
  String get quickSplitClearBillTooltip => 'Rechnung leeren';

  @override
  String get quickSplitSavedBillFallback => 'Gespeicherte Rechnung';

  @override
  String get quickSplitUnsavedEdits =>
      'Ungespeicherte Änderungen — unten auf „Änderungen speichern“ tippen';

  @override
  String get quickSplitSyncedLive =>
      'Mit Live-Tisch synchronisiert • Zahlungen werden live aktualisiert';

  @override
  String get quickSplitSavedInHistory =>
      'Im Verlauf gespeichert • Zahlungshäkchen werden automatisch gespeichert';

  @override
  String get quickSplitJoinLive => 'Live beitreten';

  @override
  String get quickSplitPeopleAtTable => 'Personen am Tisch';

  @override
  String get quickSplitUnassignedTip =>
      'Tipp: Prüfe gescannte Posten immer gegen die Gesamtsumme — Knicke oder Blendung können einzelne Ziffern verfälschen.';

  @override
  String get quickSplitEmptyHint =>
      'Scanne einen Papierbeleg, füge Posten manuell hinzu oder tippe auf Live gehen für einen gemeinsamen Tisch.';

  @override
  String get quickSplitSummaryTitle => 'Aufteilung';

  @override
  String get quickSplitPaidTapBreakdown => 'Bezahlt • Tippen für Details';

  @override
  String get quickSplitTapQrWhatsapp => 'Tippen für QR & WhatsApp-Übersicht';

  @override
  String get quickSplitNothingAssigned => 'Noch nichts zugewiesen';

  @override
  String get quickSplitSaveChanges => 'Änderungen speichern';

  @override
  String get quickSplitSupportTitle => 'Hat dir das Rechnen im Pub erspart?';

  @override
  String get quickSplitSupportSubtitle =>
      'Halte QuidSplit werbefrei — spendiere dem Entwickler ein Bier';

  @override
  String get quickSplitScanTableQrTitle => 'Tisch-QR scannen';

  @override
  String get quickSplitScanTableQrHint =>
      'Richte deine Kamera auf den QuidSplit-Tisch-QR-Code des Gastgebers.';

  @override
  String get quickSplitBillNameHint =>
      'Rechnungsname (z. B. Abendessen, Pub-Abend)';

  @override
  String get savedBillsDeleteConfirmContent =>
      'Dadurch wird diese gespeicherte Rechnung dauerhaft aus deinem Verlauf entfernt. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get savedBillsDeletedSuccess => 'Gespeicherte Rechnung gelöscht.';

  @override
  String savedBillsErrorDeleting(String error) {
    return 'Fehler beim Löschen der Rechnung: $error';
  }

  @override
  String get savedBillsNoFriendsAssigned => 'Keine Freunde zugewiesen';

  @override
  String savedBillsAllSettled(int paid, int total) {
    return 'Alles beglichen ($paid/$total)';
  }

  @override
  String get savedBillsTitle => 'Gespeicherte Rechnungen';

  @override
  String savedBillsErrorLoading(String error) {
    return 'Fehler beim Laden gespeicherter Rechnungen: $error';
  }

  @override
  String get savedBillsEmptyTitle => 'Noch keine gespeicherten Rechnungen.';

  @override
  String get savedBillsEmptySubtitle =>
      'Teile einen Beleg und tippe auf „Rechnung speichern“, um den Überblick über Zahlungen zu behalten.';

  @override
  String savedBillsMeta(String date, int items, int people) {
    return '$date • $items Posten • $people Pers.';
  }

  @override
  String get savedBillsDeleteTooltip => 'Gespeicherte Rechnung löschen';

  @override
  String get supportTipCoffeeTitle => 'Kaffee spendieren';

  @override
  String get supportTipCoffeeSubtitle =>
      'Treibstoff für eine lange Coding-Nacht';

  @override
  String get supportTipPintTitle => 'Ein UK-Pint spendieren';

  @override
  String get supportTipPintSubtitle => 'Prost von PaG Studio!';

  @override
  String get supportTipMealTitle => 'Zum Essen einladen';

  @override
  String get supportTipMealSubtitle => 'Hält Server & Updates am Laufen';

  @override
  String get supportPurchaseError => 'Kauf konnte nicht abgeschlossen werden.';

  @override
  String get supportStoreNotReady =>
      'Trinkgelder im Store werden gerade eingerichtet. Vielen Dank für deine Unterstützung!';

  @override
  String get supportCheckoutError =>
      'Bezahlvorgang konnte gerade nicht gestartet werden.';

  @override
  String get supportThankYouTitle => 'Vielen Dank!';

  @override
  String get supportThankYouMessage =>
      'Deine Unterstützung bedeutet einem unabhängigen Entwickler die Welt und hilft, QuidSplit für alle kostenlos und werbefrei zu halten.';

  @override
  String get supportYouAreWelcome => 'Gern geschehen!';

  @override
  String get supportTitle => 'QuidSplit unterstützen';

  @override
  String get supportNoAdsTitle => 'Keine Werbung. Keine Abos.';

  @override
  String get supportParagraph1 =>
      'QuidSplit wird von einem unabhängigen Entwickler mit einem klaren Versprechen gebaut: keine aufdringliche Werbung, kein Kontozwang und keine Bezahlschranken beim Teilen von Rechnungen.';

  @override
  String get supportParagraph2 =>
      'Dank freiwilliger Trinkgelder von Nutzern wie dir bleibt die App komplett werbefrei. Wenn dir QuidSplit heute Zeit gespart hat, kannst du dem Entwickler unten einen Kaffee, ein Bier oder ein Essen spendieren.';

  @override
  String get supportChooseTip => 'Trinkgeld wählen';

  @override
  String get supportDisclaimer =>
      'Dies ist ein 100% freiwilliges, einmaliges Trinkgeld über dein App-Store-Konto. Es schaltet keine Zusatzfunktionen frei und startet kein Abo.';

  @override
  String termsErrorSaving(String error) {
    return 'Fehler beim Speichern der Zustimmung: $error';
  }

  @override
  String get termsCardDisclaimerTitle =>
      'Nutzungsbedingungen & Haftungsausschluss';

  @override
  String get termsCardDisclaimerBody =>
      'QuidSplit (von PaG Studio) ist ausschließlich ein Rechner zum Aufteilen von Rechnungen sowie ein QR-/Link-Generator. Wir sind keine Bank oder Zahlungsinstitut und halten, empfangen oder verarbeiten niemals direkt dein Geld.';

  @override
  String get termsCard1Title => '1. Schnell-Split (OCR & Einzelposten)';

  @override
  String get termsCard1Body =>
      'Scanne Papierbelege oder gib Posten manuell ein, weise Speisen und Getränke den Personen am Tisch zu und berechne anteiliges Trinkgeld. Die Texterkennung läuft lokal auf deinem Gerät, und die eigentliche Zahlung erfolgt außerhalb von QuidSplit über deine eigene Banking-App oder einen Zahlungslink.';

  @override
  String get termsCard2Title => '2. Kostenlose Überweisung (QR / Link)';

  @override
  String get termsCard2Body =>
      'QuidSplit erstellt einen QR-Code oder Zahlungslink für direkte Überweisungen ohne Betrags- oder Nutzungslimits. Dafür benötigst du ein Konto bei Revolut, Monzo, Starling Bank oder PayPal, da diese Anbieter die eigentliche Überweisung außerhalb unserer App ausführen.';

  @override
  String get termsCard3Title => '3. Gruppenreisen & Bankdaten';

  @override
  String get termsCard3Body =>
      'Gruppenreisen erfasst gemeinsame Ausgaben und berechnet, wer wem wie viel schuldet. Die endgültige Zahlung erfolgt außerhalb von QuidSplit — über Revolut, Monzo, Starling Bank, PayPal oder per normaler Überweisung in deiner Banking-App. Zur Erleichterung kann die App die Kontodaten des Empfängers anzeigen (nur wenn dieser sie im Profil gespeichert hat).';

  @override
  String termsVersionFooter(String version) {
    return 'Bedingungen Version $version • PaG Studio • Made in the UK 🇬🇧';
  }

  @override
  String get termsHeaderReadOnlySubtitle => 'SO FUNKTIONIERT QUIDSPLIT';

  @override
  String get termsHeaderAcceptSubtitle =>
      'BITTE LESEN & AKZEPTIEREN UM FORTZUFAHREN';

  @override
  String get termsCheckboxLabel =>
      'Ich verstehe, wie QuidSplit funktioniert, und akzeptiere die obigen Nutzungsbedingungen.';

  @override
  String get termsAcceptContinueButton => 'Akzeptieren & Weiter';

  @override
  String get welcomeEnterDisplayName => 'Bitte gib deinen Anzeigenamen ein.';

  @override
  String get welcomeEnterRecoveryKey =>
      'Bitte gib deinen Wiederherstellungsschlüssel ein.';

  @override
  String get welcomeRestoreAccountTitle => 'Konto wiederherstellen';

  @override
  String get welcomeTitle => 'Willkommen';

  @override
  String get welcomeRestoreSubtitle =>
      'Füge deinen 16-stelligen Wiederherstellungsschlüssel ein.';

  @override
  String get welcomeSubtitle => 'Wie sollen dich deine Freunde nennen?';

  @override
  String get welcomeDisplayNameHint => 'Anzeigename (z. B. Paul)';

  @override
  String get welcomeRestoreButton => 'Wiederherstellen';

  @override
  String get welcomeCreateNewAccount =>
      'Ich habe keinen Schlüssel. Neues Konto erstellen.';

  @override
  String get welcomeRestoreViaKey =>
      'Du hast schon ein Konto? Mit Schlüssel wiederherstellen';

  @override
  String get supportBannerDefaultTitle => 'Gefällt dir QuidSplit ohne Werbung?';

  @override
  String get supportBannerDefaultSubtitle =>
      'Spendiere dem Indie-Entwickler einen Kaffee oder ein Bier';

  @override
  String get profileLanguageTitle => 'Sprache';

  @override
  String get profileSelectLanguageTitle => 'Sprache wählen';
}
