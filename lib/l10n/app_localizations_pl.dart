// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'QuidSplit';

  @override
  String get aboutStudioTitle => 'O PaG Studio';

  @override
  String get aboutCouldNotOpenLink => 'Nie udało się otworzyć linku';

  @override
  String get aboutViewOnAppStore => 'Zobacz w App Store';

  @override
  String get aboutGetItOnGooglePlay => 'Pobierz z Google Play';

  @override
  String get aboutStudioSubtitle => 'Niezależne studio mobilne i webowe · UK';

  @override
  String get aboutStudioDescription =>
      'PaG Studio tworzy praktyczne aplikacje stawiające na prywatność, które upraszczają codzienność. Bez bałaganu i zbędnych rejestracji — tylko niezawodne narzędzia dopracowane z sercem.';

  @override
  String get aboutVisitWebsite => 'Odwiedź pagstudio.app';

  @override
  String get aboutOurOtherApps => 'Nasze pozostałe aplikacje';

  @override
  String get aboutVintageOrganizerSubtitle => 'Klasyczny organizer i notatnik';

  @override
  String get aboutVintageOrganizerDescription =>
      'Ponadczasowy cyfrowy organizer łączący książkę adresową, kalendarz i rozbudowany notatnik ze skanerem OCR oraz listami zakupów — stworzony w klasycznym stylu.';

  @override
  String get aboutPantryMasterSubtitle =>
      'Inteligentna spiżarnia, zakupy i skaner składu';

  @override
  String get aboutPantryMasterDescription =>
      'Kontroluj domowe zapasy, udostępniaj rodzinne listy zakupów na żywo i skanuj kody kreskowe lub etykiety składników, by błyskawicznie sprawdzać ich skład.';

  @override
  String get commonCancel => 'Anuluj';

  @override
  String get commonDelete => 'Usuń';

  @override
  String get historyTitle => 'Historia rachunków';

  @override
  String get historyLoginRequired =>
      'Zaloguj się, aby zobaczyć swoją historię.';

  @override
  String get historyFilterAll => 'Wszystkie';

  @override
  String get historyFilterQuickSplit => 'Szybki podział';

  @override
  String get historyFilterGroupTrips => 'Wyjazdy grupowe';

  @override
  String get historyFilterTransfers => 'Przelewy';

  @override
  String historyAllPaid(int paid, int total) {
    return 'Wszyscy zapłacili ($paid/$total)';
  }

  @override
  String historyPartialPaid(int paid, int total, String amount) {
    return 'Zapłacono $paid/$total • zostało $amount';
  }

  @override
  String historyQuickBillSplitSubtitle(String date) {
    return 'Szybki podział rachunku • $date';
  }

  @override
  String get historyDefaultGroupTrip => 'Wyjazd grupowy';

  @override
  String get historyOpenTrip => 'Otwarty wyjazd';

  @override
  String get historySettled => 'Rozliczone';

  @override
  String historyPendingCount(int count) {
    return 'Oczekujące: $count';
  }

  @override
  String historyGroupTripsSubtitle(String date) {
    return 'Wyjazdy grupowe • $date';
  }

  @override
  String historyProviderQrTransfer(String provider) {
    return 'Przelew QR ($provider)';
  }

  @override
  String get historyDirectQrTransfer => 'Bezpośredni przelew QR';

  @override
  String historyFreeBankTransferSubtitle(String date) {
    return 'Darmowy przelew bankowy • $date';
  }

  @override
  String get historyQrGenerated => 'Kod QR wygenerowany';

  @override
  String historyDeleteGroupConfirm(String title) {
    return 'To trwale usunie rozliczoną grupę „$title” oraz jej wydatki z historii i archiwum. Tej operacji nie można cofnąć.';
  }

  @override
  String historyDeleteQuickSplitConfirm(String title) {
    return 'Usunąć „$title” z zapisanych rachunków i historii?';
  }

  @override
  String historyDeleteTransferConfirm(String title) {
    return 'Usunąć „$title” z historii przelewów?';
  }

  @override
  String historyDeleteTitle(String title) {
    return 'Usunąć „$title”?';
  }

  @override
  String get historyEntryDeleted => 'Wpis usunięty z historii.';

  @override
  String historyErrorDeleting(String error) {
    return 'Błąd usuwania wpisu: $error';
  }

  @override
  String get historyEmptyTitle => 'Nic tu jeszcze nie ma.';

  @override
  String get historyEmptySubtitle =>
      'Zapisane szybkie rachunki, wyjazdy grupowe i przelewy QR pojawią się tutaj.';

  @override
  String get historyDeleteTooltip => 'Usuń wpis';

  @override
  String get lockSecuredConnection => 'Połączenie zabezpieczone';

  @override
  String get lockAuthenticating => 'Uwierzytelnianie...';

  @override
  String get lockLocalizedReason => 'Uwierzytelnij się, aby otworzyć QuidSplit';

  @override
  String get lockAuthError => 'Błąd uwierzytelniania. Spróbuj ponownie.';

  @override
  String get lockAuthFailed =>
      'Uwierzytelnianie nie powiodło się. Spróbuj ponownie.';

  @override
  String get lockTitle => 'QuidSplit zablokowany';

  @override
  String get lockUnlockButton => 'Odblokuj';

  @override
  String get commonRemove => 'Usuń';

  @override
  String commonError(String error) {
    return 'Błąd: $error';
  }

  @override
  String bankTitle(String regionCode) {
    return 'Dane bankowe ($regionCode)';
  }

  @override
  String get bankSafeTitle => '100% bezpiecznie';

  @override
  String get bankSafeDescription =>
      'QuidSplit nigdy nie ma dostępu do Twoich pieniędzy. Twoje dane są widoczne wyłącznie dla członków Twoich grup, aby mogli skopiować dane do przelewu lub zeskanować kod QR.';

  @override
  String bankYourDetailsTitle(String flag, String regionCode) {
    return 'Twoje dane do odbioru ($flag $regionCode)';
  }

  @override
  String get bankEditButton => 'Edytuj / Dodaj link do płatności';

  @override
  String get bankRemoveButton => 'Usuń dane do płatności';

  @override
  String get bankInstantLinkTitle =>
      'Link do szybkiej płatności QR (opcjonalnie)';

  @override
  String get bankInstantLinkSubtitle =>
      'Wybierz dostawcę i wklej swój link do płatności, aby wygenerować kod QR do zeskanowania.';

  @override
  String bankProviderLinkLabel(String provider) {
    return 'Link do płatności $provider';
  }

  @override
  String get bankSaveButton => 'Zapisz dane bezpiecznie';

  @override
  String bankInvalidProviderLink(String provider) {
    return 'Wpisz poprawny link $provider.';
  }

  @override
  String get bankEnterUkOrLink =>
      'Wpisz dane brytyjskiego konta lub link do płatności, aby zapisać.';

  @override
  String get bankSortCodeLengthError => 'Sort Code musi mieć 6 cyfr.';

  @override
  String get bankAccountNumberLengthError => 'Numer konta musi mieć 8 cyfr.';

  @override
  String get bankEnterPlOrLink =>
      'Wpisz numer telefonu BLIK, numer konta lub link do płatności.';

  @override
  String get bankBlikLengthError =>
      'Numer telefonu BLIK musi mieć 9 cyfr (np. 600123456).';

  @override
  String get bankNrbLengthError =>
      'Polski numer konta (NRB) musi mieć 26 cyfr.';

  @override
  String get bankEnterEuOrLink =>
      'Wpisz swój IBAN lub link do płatności, aby zapisać.';

  @override
  String get bankIbanInvalidError =>
      'Wpisz poprawny IBAN (np. DE89370400440532013000).';

  @override
  String get bankDetailsSaved =>
      'Dane do płatności zostały bezpiecznie zapisane.';

  @override
  String bankErrorSaving(String error) {
    return 'Błąd zapisu: $error';
  }

  @override
  String get bankRemoveDialogTitle => 'Usunąć dane do płatności?';

  @override
  String get bankRemoveDialogContent =>
      'To trwale usunie Twoje dane bankowe i link do płatności dla tego regionu z bazy danych. Możesz je dodać ponownie w dowolnym momencie.';

  @override
  String get bankDetailsRemoved => 'Dane do płatności zostały usunięte.';

  @override
  String get bankSummarySortCode => 'SORT CODE';

  @override
  String get bankSummaryAccountNumber => 'NUMER KONTA';

  @override
  String get bankSummaryBlikPhone => 'NUMER TELEFONU BLIK';

  @override
  String get bankSummaryNrb => 'NUMER KONTA (NRB)';

  @override
  String get bankSummaryAccountHolder => 'WŁAŚCICIEL KONTA';

  @override
  String get bankSummaryIban => 'IBAN (SEPA)';

  @override
  String bankSummaryProviderLink(String provider) {
    return 'LINK DO PŁATNOŚCI $provider (QR)';
  }

  @override
  String get bankPlSectionTitle => 'BLIK i polski przelew bankowy';

  @override
  String get bankBlikPhoneLabel => 'Numer telefonu do BLIK';

  @override
  String get bankNrbLabel => 'Numer konta NRB (opcjonalnie)';

  @override
  String get bankNrbHint => '26 cyfr';

  @override
  String get bankEuSectionTitle => 'Przelew SEPA (IBAN)';

  @override
  String get bankAccountHolderLabel => 'Imię i nazwisko właściciela konta';

  @override
  String get bankAccountHolderHint => 'np. Jan Kowalski';

  @override
  String get bankIbanLabel => 'IBAN';

  @override
  String get bankUkSectionTitle => 'Przelew bankowy UK (opcjonalnie)';

  @override
  String get bankSortCodeLabel => 'Sort Code';

  @override
  String get bankAccountNumberLabel => 'Numer konta';

  @override
  String get transferSessionRestart =>
      'Nie znaleziono sesji użytkownika. Uruchom ponownie aplikację.';

  @override
  String transferDbError(String error) {
    return 'Błąd połączenia z bazą danych: $error';
  }

  @override
  String get transferSessionNotFound => 'Nie znaleziono sesji użytkownika.';

  @override
  String get transferNoPaymentDetails =>
      'Brak danych do płatności. Dodaj link do płatności, telefon BLIK lub IBAN w Profil i ustawienia -> Dane bankowe.';

  @override
  String get transferEnterAmount => 'Wpisz kwotę.';

  @override
  String get transferEnterValidAmount => 'Wpisz poprawną kwotę.';

  @override
  String get transferNoDetailsSet => 'Brak zapisanych danych do płatności';

  @override
  String transferActiveLinkProvider(String provider) {
    return 'Aktywny link: $provider';
  }

  @override
  String get transferActivePaymentLink => 'Aktywny link do płatności';

  @override
  String get transferActiveSepaIban => 'Aktywny SEPA IBAN (EPC QR)';

  @override
  String transferActiveBlik(String phone) {
    return 'Aktywny BLIK: $phone';
  }

  @override
  String transferTitle(String regionCode) {
    return 'Przelew do znajomego ($regionCode)';
  }

  @override
  String get transferHistoryButton => 'Historia';

  @override
  String get transferHeading => 'Darmowy przelew bankowy';

  @override
  String get transferSubheading =>
      'Bezpośredni przelew na zapisane dane. Bez limitów i bez prowizji.';

  @override
  String get transferUnlimited => 'Bez limitu';

  @override
  String transferAmountLabel(String symbol) {
    return 'Kwota ($symbol)';
  }

  @override
  String get transferGenerateQrButton => 'Wygeneruj darmowy kod QR';

  @override
  String get transferScanSepaQr => 'Zeskanuj w aplikacji bankowej UE (SEPA QR)';

  @override
  String get transferScanCamera => 'Zeskanuj aparatem telefonu';

  @override
  String get transferBlikPhoneTitle => 'BLIK na telefon';

  @override
  String get transferBlikCopied => 'Numer telefonu BLIK skopiowany!';

  @override
  String get transferCopyPhone => 'Kopiuj telefon';

  @override
  String get transferAmountCopied => 'Kwota skopiowana!';

  @override
  String get transferCopyAmount => 'Kopiuj kwotę';

  @override
  String get transferZeroCommission => '0% prowizji. Natychmiastowy przelew.';

  @override
  String transferCurrencyLabel(String currency) {
    return 'Waluta: $currency';
  }

  @override
  String get transferDoneReset => 'Gotowe / Wyczyść';

  @override
  String get transferDeleteDialogTitle => 'Usunąć przelew?';

  @override
  String get transferDeleteDialogContent =>
      'Usunąć ten wpis przelewu QR z historii?';

  @override
  String get transferHistoryTitle => 'Historia przelewów';

  @override
  String get transferHistoryLoginRequired =>
      'Zaloguj się, aby zobaczyć historię przelewów.';

  @override
  String get transferHistoryLoadError => 'Błąd wczytywania przelewów.';

  @override
  String get transferHistoryEmpty => 'Brak przelewów QR.';

  @override
  String get transferDeleteTooltip => 'Usuń przelew';

  @override
  String get commonUnknown => 'Nieznany';

  @override
  String get commonAdd => 'Dodaj';

  @override
  String get commonSave => 'Zapisz';

  @override
  String get commonClose => 'Zamknij';

  @override
  String get commonShare => 'Udostępnij';

  @override
  String get groupCurrencyGbp => 'Funt brytyjski (£)';

  @override
  String get groupCurrencyPln => 'Polski Złoty (zł)';

  @override
  String get groupCurrencyEur => 'Euro (€)';

  @override
  String get groupTripCurrency => 'Waluta wyjazdu';

  @override
  String groupErrorUpdatingCurrency(String error) {
    return 'Błąd zmiany waluty: $error';
  }

  @override
  String groupPersonAdded(String name) {
    return 'Dodano $name do grupy!';
  }

  @override
  String groupErrorAddingPerson(String error) {
    return 'Błąd dodawania osoby: $error';
  }

  @override
  String get groupAddPerson => 'Dodaj osobę';

  @override
  String get groupAddPersonHint =>
      'Dodaj kogoś, kto nie ma aplikacji. Możesz później przypisywać mu wydatki.';

  @override
  String get groupFriendNameLabel => 'Imię znajomego (np. Aga)';

  @override
  String get groupAddNewExpense => 'Dodaj nowy wydatek';

  @override
  String get groupExpenseWhatForHint => 'Za co? (np. Pizza, Taxi)';

  @override
  String get groupWhoPaid => 'Kto zapłacił?';

  @override
  String groupErrorAddingExpense(String error) {
    return 'Błąd dodawania wydatku: $error';
  }

  @override
  String get groupEditDeleteExpense => 'Edytuj / Usuń wydatek';

  @override
  String get groupExpenseWhatFor => 'Za co?';

  @override
  String get groupExpenseDeleted => 'Wydatek został usunięty';

  @override
  String groupErrorDeletingExpense(String error) {
    return 'Błąd usuwania wydatku: $error';
  }

  @override
  String get groupExpenseUpdated => 'Wydatek został zaktualizowany';

  @override
  String groupErrorUpdatingExpense(String error) {
    return 'Błąd aktualizacji wydatku: $error';
  }

  @override
  String get groupSettledSuccess => 'Grupa została rozliczona!';

  @override
  String groupErrorSettling(String error) {
    return 'Błąd rozliczania grupy: $error';
  }

  @override
  String get groupUserNoAccount => 'Ten użytkownik nie posiada konta.';

  @override
  String groupNoBankDetails(String name) {
    return 'Brak zapisanych danych bankowych dla $name.';
  }

  @override
  String groupShareSettlementHeader(String amount, String name) {
    return 'Rozliczenie QuidSplit: $amount dla $name.';
  }

  @override
  String groupSharePayOnline(String link) {
    return 'Zapłać online: $link';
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
    return 'Odbiorca: $name';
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
    return 'Numer konta: $account';
  }

  @override
  String groupPayUser(String name) {
    return 'Zapłać dla $name';
  }

  @override
  String get groupBlikHeading => 'BLIK NA TELEFON';

  @override
  String get groupBlikPhoneCopied => 'Telefon BLIK skopiowany!';

  @override
  String get groupNrbCopied => 'NRB skopiowany!';

  @override
  String get groupSepaEpcQrCode => 'Kod QR SEPA EPC';

  @override
  String get groupIbanCopied => 'IBAN skopiowany!';

  @override
  String get groupCopySortCode => 'Kopiuj Sort Code';

  @override
  String get groupSortCodeCopied => 'Sort Code skopiowany!';

  @override
  String get groupCopyAccountNumber => 'Kopiuj numer konta';

  @override
  String get groupAccountNumberCopied => 'Numer konta skopiowany!';

  @override
  String get groupCopyForWhatsapp => 'Kopiuj do WhatsApp / SMS';

  @override
  String get groupPaymentMessageCopied =>
      'Wiadomość skopiowana! Wklej ją w WhatsApp lub SMS.';

  @override
  String groupSummaryHeadingName(String tripName) {
    return 'QuidSplit — $tripName';
  }

  @override
  String groupSummaryHeadingPin(String pin) {
    return 'QuidSplit — Podsumowanie wyjazdu (PIN: $pin)';
  }

  @override
  String groupSummaryTotalSpent(String amount, String people) {
    return 'Wydano łącznie: $amount ($people)';
  }

  @override
  String groupSummaryPerPerson(String amount) {
    return 'Na osobę: $amount';
  }

  @override
  String get groupSummaryWhoPaid => 'Kto ile zapłacił:';

  @override
  String get groupSummaryFinalSettlement => 'Końcowe rozliczenie:';

  @override
  String get groupSummaryEveryoneEven =>
      'Wszyscy są na zero — żadne przelewy nie są potrzebne!';

  @override
  String get groupSummaryPaidSuffix => ' (Zapłacono)';

  @override
  String groupErrorSharingSummary(String error) {
    return 'Błąd udostępniania podsumowania: $error';
  }

  @override
  String get groupTotalSpentLabel => 'WYDANO ŁĄCZNIE';

  @override
  String groupExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wydatków',
      few: '$count wydatki',
      one: '1 wydatek',
    );
    return '$_temp0';
  }

  @override
  String get groupPerPersonLabel => 'NA OSOBĘ';

  @override
  String groupPersonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osób',
      few: '$count osoby',
      one: '1 osoba',
    );
    return '$_temp0';
  }

  @override
  String get groupWhoPaidWhat => 'Kto ile zapłacił';

  @override
  String get groupFinalSettlement => 'Końcowe rozliczenie';

  @override
  String get groupSettledEven => 'Grupa rozliczona! Wszyscy są na zero.';

  @override
  String groupMustPay(String fromName, String toName) {
    return '$fromName płaci dla $toName';
  }

  @override
  String get groupPaymentDetailsTooltip => 'Dane do płatności';

  @override
  String get groupAddExpense => 'Dodaj wydatek';

  @override
  String get groupSettleUpButton => 'Rozlicz grupę';

  @override
  String groupOnlyAdminCanSettle(String adminName) {
    return 'Tylko administrator grupy ($adminName) może rozliczyć i zamknąć ten wyjazd.';
  }

  @override
  String get groupDashboardTitle => 'Panel grupy';

  @override
  String get groupErrorLoadingData => 'Błąd wczytywania danych grupy.';

  @override
  String get groupNotFound => 'Nie znaleziono grupy.';

  @override
  String get groupPinLabel => 'PIN grupy';

  @override
  String groupAdminBadge(String adminName, String currencyCode) {
    return 'Admin: $adminName • $currencyCode';
  }

  @override
  String get groupSettledClosedBadge => 'ROZLICZONA I ZAMKNIĘTA';

  @override
  String get groupErrorLoadingExpenses => 'Błąd wczytywania wydatków.';

  @override
  String get groupNoExpensesYet => 'Brak wydatków. Dodaj pierwszy!';

  @override
  String get groupCannotEditSettled =>
      'Nie można edytować wydatków w rozliczonej grupie.';

  @override
  String groupPaidByTapToEdit(String name) {
    return 'Zapłacił(a): $name (Kliknij, by edytować)';
  }

  @override
  String groupPaidBy(String name) {
    return 'Zapłacił(a): $name';
  }

  @override
  String get gatewayEnterGroupName => 'Wpisz nazwę swojej grupy.';

  @override
  String gatewayGroupCreated(String groupName) {
    return 'Grupa „$groupName” została utworzona!';
  }

  @override
  String get gatewayPinLengthError => 'PIN musi mieć dokładnie 6 znaków.';

  @override
  String get gatewayJoinedSuccess => 'Dołączono do grupy!';

  @override
  String get gatewayTitle => 'Ustawienia grupy';

  @override
  String get gatewayStartNewGroup => 'Utwórz nową grupę';

  @override
  String get gatewayStartNewGroupSubtitle =>
      'Nadaj nazwę wyjazdowi lub wyjściu, aby łatwo go później znaleźć.';

  @override
  String get gatewayGroupNameHint => 'np. Hiszpania 2026, Piątkowy pub...';

  @override
  String get gatewayCreateButton => 'Utwórz nową grupę';

  @override
  String get gatewayOrDivider => 'LUB';

  @override
  String get gatewayJoinExistingGroup => 'Dołącz do istniejącej grupy';

  @override
  String get gatewayJoinExistingSubtitle =>
      'Wpisz 6-znakowy kod PIN od założyciela grupy.';

  @override
  String get gatewayJoinButton => 'Dołącz do grupy';

  @override
  String get homeSelectRegionCurrency => 'Wybierz region i walutę';

  @override
  String get homeHeroTitle => 'Co chcesz dzisiaj zrobić?';

  @override
  String get homeHeroSubtitle =>
      'Wybierz, jak chcesz podzielić rachunek lub rozliczyć się ze znajomymi.';

  @override
  String get homeQuickSplitBadge => 'OCR • POZYCJA PO POZYCJI';

  @override
  String get homeQuickSplitTitle => 'Szybki podział rachunku';

  @override
  String get homeQuickSplitSubtitle =>
      'Zeskanuj paragon, przypisz dania i napoje, dodaj napiwek i udostępnij podział z kodem QR.';

  @override
  String get homeTransferBadge => '0% PROWIZJI • BEZ LIMITU';

  @override
  String get homeTransferTitle => 'Darmowy przelew bankowy';

  @override
  String get homeTransferSubtitle =>
      'Wygeneruj błyskawiczny kod QR przez Revolut, Starling, Monzo lub PayPal.';

  @override
  String get homeGroupsBadge => 'WSPÓLNE • BEZ LIMITU';

  @override
  String get homeGroupsTitle => 'Wyjazdy grupowe';

  @override
  String get homeGroupsSubtitle =>
      'Utwórz lub dołącz do grupy na kolejki w pubie, wakacje i wspólne wydatki.';

  @override
  String get homeHistoryBadge => 'WSZYSTKO W JEDNYM • REJESTR';

  @override
  String get homeHistoryTitle => 'Historia rachunków';

  @override
  String get homeHistorySubtitle =>
      'Sprawdź zapisane rachunki, wyjazdy grupowe i przelewy QR w jednym miejscu oraz śledź, kto zapłacił.';

  @override
  String get homeFooterCredit => 'PaG Studio • Stworzone w UK 🇬🇧';

  @override
  String get homeHeaderTagline => 'SZYBKIE I PROSTE ROZLICZENIA';

  @override
  String get commonContinue => 'Kontynuuj';

  @override
  String get commonApply => 'Zastosuj';

  @override
  String get liveTableCurrency => 'Waluta stolika';

  @override
  String liveErrorUpdatingCurrency(String error) {
    return 'Nie udało się zmienić waluty: $error';
  }

  @override
  String liveShareHeader(String title, String code) {
    return 'QuidSplit Live — $title (Kod: $code)';
  }

  @override
  String liveShareTransfer(String from, String to, String amount) {
    return 'Przelew: $from jest winien $to $amount';
  }

  @override
  String liveShareItemsBreakdown(String name) {
    return 'Rozbicie pozycji dla $name:';
  }

  @override
  String liveShareTipShare(String amount) {
    return '- Udział w napiwku / serwisie: $amount';
  }

  @override
  String liveSharePaidOutOfPocket(String amount) {
    return '- Zapłacono z własnej kieszeni: $amount';
  }

  @override
  String get liveShareWhoOwesWhom => 'Kto komu ile winny:';

  @override
  String get liveSharePaidVsShare => 'Zapłacono vs. Udział:';

  @override
  String liveSharePersonPaidVsShare(String person, String paid, String share) {
    return '- $person: Zapłacono $paid | Udział $share';
  }

  @override
  String liveSharePayHostOnline(String hostName, String link) {
    return 'Zapłać dla $hostName online: $link';
  }

  @override
  String get liveSepaBankTransferQr => 'Przelew SEPA QR (EPC)';

  @override
  String get liveAddOneItemBeforeSave =>
      'Dodaj co najmniej jedną pozycję przed zapisaniem rachunku.';

  @override
  String liveSavedToSavedBills(String title) {
    return 'Zapisano „$title” w Zapisanych rachunkach!';
  }

  @override
  String liveUpdatedInSavedBills(String title) {
    return 'Zaktualizowano „$title” w Zapisanych rachunkach!';
  }

  @override
  String liveErrorSavingBill(String error) {
    return 'Nie udało się zapisać rachunku: $error';
  }

  @override
  String liveInviteShareText(String title, String code) {
    return 'Dołącz do naszego rachunku na żywo „$title” w QuidSplit!\nKod stolika: $code';
  }

  @override
  String liveTableCodeTitle(String code) {
    return 'Kod stolika: $code';
  }

  @override
  String get liveInviteDescription =>
      'Znajomi mogą wpisać ten kod w QuidSplit, aby na żywo zaznaczać swoje pozycje.';

  @override
  String get liveShareTableCode => 'Udostępnij kod stolika';

  @override
  String get liveCopyCode => 'Kopiuj kod';

  @override
  String get liveTableCodeCopied => 'Kod stolika skopiowany!';

  @override
  String liveSettlementAndPay(String hostName) {
    return 'Rozliczenie i płatność dla $hostName';
  }

  @override
  String get liveScanQrPaymentLink =>
      'Zeskanuj kod QR, aby otworzyć link do płatności';

  @override
  String get livePaidVsShareSummary => 'Podsumowanie: Zapłacono vs. Udział';

  @override
  String livePaidAndShareRow(String paid, String share) {
    return 'Zapłacono $paid • Udział $share';
  }

  @override
  String get liveShareSettlementDetails => 'Udostępnij rozliczenie i dane';

  @override
  String get liveCopySettlementText => 'Kopiuj treść rozliczenia';

  @override
  String get liveSettlementCopied => 'Rozliczenie skopiowane!';

  @override
  String get liveWhoPaidReceiptTitle => 'Kto zapłacił za ten paragon?';

  @override
  String get liveWhoPaidReceiptSubtitle =>
      'Wybierz osobę, która zapłaciła za tę kolejkę / paragon, aby rozliczenie policzyło się samo:';

  @override
  String get liveOrTypeAnotherName => 'Lub wpisz inne imię';

  @override
  String get liveScanNoItemsError =>
      'Nie udało się wyraźnie odczytać pozycji. Spróbuj w lepszym świetle lub dodaj pozycje ręcznie.';

  @override
  String liveScanAddedItems(int count, String payer) {
    return 'Dodano $count poz. opłaconych przez $payer!';
  }

  @override
  String liveErrorScanningReceipt(String error) {
    return 'Błąd skanowania paragonu: $error';
  }

  @override
  String get liveAddReceipt => 'Dodaj paragon';

  @override
  String get liveTakePhoto => 'Zrób zdjęcie';

  @override
  String get liveTakePhotoSubtitle =>
      'Zeskanuj kolejkę w pubie lub rachunek z restauracji';

  @override
  String get liveChooseGallery => 'Wybierz z galerii';

  @override
  String get liveChooseGallerySubtitle => 'Wybierz istniejące zdjęcie paragonu';

  @override
  String get liveScanTip =>
      'Wskazówka: Zawsze sprawdź zeskanowane pozycje z sumą na paragonie — zagięcia, odblaski lub słaby wydruk mogą czasem przekłamać cyfrę. Kliknij dowolną pozycję, by ją poprawić.';

  @override
  String get liveAddRoundItem => 'Dodaj kolejkę / pozycję';

  @override
  String get liveEditItem => 'Edytuj pozycję';

  @override
  String get liveItemRoundHint => 'Pozycja / Kolejka (np. 3 piwa, Kaczka)';

  @override
  String livePriceDiscountHint(String symbol) {
    return 'Cena ($symbol) — wpisz minus dla rabatu';
  }

  @override
  String get livePaidByLabel => 'Zapłacił(a):';

  @override
  String liveErrorDeletingItem(String error) {
    return 'Błąd usuwania pozycji: $error';
  }

  @override
  String liveRoundReceiptLabel(int count) {
    return 'Kolejka / Paragon $count';
  }

  @override
  String liveErrorSavingItem(String error) {
    return 'Błąd zapisywania pozycji: $error';
  }

  @override
  String get liveCustomTipTitle => 'Własny napiwek / serwis';

  @override
  String liveErrorUpdatingTip(String error) {
    return 'Błąd aktualizacji napiwku: $error';
  }

  @override
  String liveBreakdownFor(String name) {
    return 'Rozbicie dla $name';
  }

  @override
  String get liveTipServiceCharge => 'Napiwek / Serwis';

  @override
  String get liveAlreadyPaidOutOfPocket => 'Już zapłacono z własnej kieszeni';

  @override
  String get liveScanQrPayOnline => 'Zeskanuj QR, aby zapłacić online';

  @override
  String get liveShareSettlementBreakdown =>
      'Udostępnij rozliczenie i szczegóły';

  @override
  String get liveCopyText => 'Kopiuj tekst';

  @override
  String get liveCloseTableTitle => 'Zamknąć stolik na żywo?';

  @override
  String get liveCloseTableContent =>
      'Zamknięcie blokuje rachunek — nikt nie będzie już mógł zmieniać pozycji. Wszyscy nadal będą widzieć końcowe rozliczenia.';

  @override
  String liveErrorClosingSession(String error) {
    return 'Błąd zamykania sesji: $error';
  }

  @override
  String get liveCloseSessionButton => 'Zamknij sesję';

  @override
  String get liveTableSplitTitle => 'Podział stolika na żywo';

  @override
  String get liveSessionNotFound =>
      'Nie znaleziono tej sesji stolika lub już wygasła.';

  @override
  String get liveCloseSessionTooltip => 'Zamknij sesję na żywo';

  @override
  String get liveSessionClosed => 'Sesja zamknięta';

  @override
  String liveSyncActive(String name) {
    return 'Synchronizacja na żywo • Jesteś jako $name';
  }

  @override
  String get liveHostModeSubtitle =>
      'Tryb gospodarza • Skanuj paragony, dodawaj kolejki, edytuj pozycje i odhaczaj spłaty';

  @override
  String get liveGuestModeSubtitle =>
      'Tryb gościa • Zaznaczaj swoje pozycje lub dodaj kolejkę, za którą zapłaciłeś';

  @override
  String get liveShareCodePrompt => 'Udostępnij ten kod innym, aby dołączyli:';

  @override
  String get liveAddItem => 'Dodaj pozycję';

  @override
  String liveUnassignedWarning(String amount) {
    return 'Nieprzypisane pozycje: $amount — kliknij imiona pod każdą pozycją.';
  }

  @override
  String get liveEmptyTableHint =>
      'Stolik jest otwarty! Dodaj kolejkę w pubie lub zeskanuj paragon, kiedy będziesz gotowy.';

  @override
  String liveItemReceiptPaidBy(String receiptLabel, String payer) {
    return '$receiptLabel • Zapłacił(a): $payer';
  }

  @override
  String liveErrorUpdatingItem(String error) {
    return 'Błąd aktualizacji pozycji: $error';
  }

  @override
  String get liveServiceChargeTip => 'Serwis / Napiwek';

  @override
  String liveCustomCurrency(String symbol) {
    return 'Własna ($symbol)';
  }

  @override
  String get liveSettlementsTitle => 'Rozliczenia na żywo';

  @override
  String liveTotalLabel(String amount) {
    return 'Razem: $amount';
  }

  @override
  String get liveAllSquare =>
      'Wszystko na czysto! Przypisz pozycje powyżej, aby zobaczyć, kto komu ile wisi.';

  @override
  String liveTransferOwes(String from, String to) {
    return '$from jest winien $to';
  }

  @override
  String get liveSettledTapDetails => 'Rozliczone • Kliknij po szczegóły';

  @override
  String get liveTapForBreakdown => 'Kliknij po szczegóły, QR i udostępnianie';

  @override
  String liveErrorUpdatingSettlement(String error) {
    return 'Błąd aktualizacji rozliczenia: $error';
  }

  @override
  String get livePaidVsShareBreakdown => 'Zestawienie: Zapłacono vs. Udział';

  @override
  String get liveShowPaymentQrButton =>
      'Pokaż kod QR płatności, podsumowanie i udostępnij';

  @override
  String get liveSaveToSavedBills => 'Zapisz w Zapisanych rachunkach';

  @override
  String get liveUpdateSavedBill => 'Zaktualizuj zapisany rachunek';

  @override
  String get liveScanningReceipt => 'Skanowanie paragonu...';

  @override
  String get myGroupsTitle => 'Moje wyjazdy grupowe';

  @override
  String get myGroupsArchiveButton => 'Archiwum';

  @override
  String get myGroupsNewJoinButton => 'Nowa / Dołącz';

  @override
  String get myGroupsArchivedTitle => 'Zarchiwizowane wyjazdy';

  @override
  String myGroupsRenamedSuccess(String name) {
    return 'Zmieniono nazwę grupy na „$name”.';
  }

  @override
  String myGroupsErrorRenaming(String error) {
    return 'Błąd zmiany nazwy grupy: $error';
  }

  @override
  String get myGroupsDeleteConfirmContent =>
      'To trwale usunie ten zamknięty wyjazd oraz wszystkie jego wydatki z archiwum. Tej operacji nie można cofnąć.';

  @override
  String get myGroupsDeletedSuccess => 'Wyjazd usunięty z archiwum.';

  @override
  String myGroupsErrorDeleting(String error) {
    return 'Błąd usuwania wyjazdu: $error';
  }

  @override
  String get myGroupsErrorLoading => 'Błąd wczytywania grup';

  @override
  String get myGroupsArchiveEmpty => 'Archiwum jest puste.';

  @override
  String get myGroupsNoActiveTrips => 'Brak aktywnych wyjazdów.';

  @override
  String get myGroupsUnknownTrip => 'Nieznany wyjazd';

  @override
  String myGroupsPinLabel(String pin) {
    return 'PIN: $pin';
  }

  @override
  String get myGroupsRenameTitle => 'Zmień nazwę grupy';

  @override
  String get myGroupsDeleteTooltip => 'Usuń grupę';

  @override
  String get myGroupsRenameHint => 'Wpisz nową nazwę grupy';

  @override
  String get profileUnknownUser => 'Nieznany użytkownik';

  @override
  String get profileKeyNotFound => 'BŁĄD: Nie znaleziono klucza';

  @override
  String get profileDbReset => 'Reset bazy danych (wyloguj się)';

  @override
  String get profileErrorLoading => 'Błąd wczytywania profilu';

  @override
  String profileCopiedToClipboard(String type) {
    return '$type skopiowano do schowka';
  }

  @override
  String get profileDeleteAccountTitle => 'Usunąć konto?';

  @override
  String get profileDeleteAccountContent =>
      'To trwale usunie Twój profil użytkownika i wypisze Cię ze wszystkich aktywnych wyjazdów. Tej operacji nie można cofnąć.';

  @override
  String get profileDeletePermanently => 'Usuń trwale';

  @override
  String get profileTitle => 'Profil i ustawienia';

  @override
  String get profileDisplayName => 'Wyświetlana nazwa';

  @override
  String get profileRecoveryKey => 'Klucz odzyskiwania';

  @override
  String get profileRecoveryKeyHint =>
      'Zachowaj ten klucz w bezpiecznym miejscu. Będzie potrzebny do odzyskania konta po zmianie telefonu.';

  @override
  String get profileRegionCurrency => 'Region i waluta';

  @override
  String get profileBankDetails => 'Dane bankowe';

  @override
  String get profileBankDetailsSubtitle =>
      'Zarządzaj kontem do odbioru przelewów';

  @override
  String get profileTermsTitle => 'Regulamin i zasady';

  @override
  String get profileTermsSubtitle => 'Jak działa QuidSplit i zasady płatności';

  @override
  String get profileAboutStudioSubtitle =>
      'Nasza historia, strona i inne aplikacje';

  @override
  String get profileLogOut => 'Wyloguj się';

  @override
  String get profileDeleteAccount => 'Usuń konto';

  @override
  String quickSplitDefaultBillTitle(String date) {
    return 'Rachunek - $date';
  }

  @override
  String get quickSplitStartLiveTitle => 'Uruchom stolik na żywo';

  @override
  String get quickSplitGoLive => 'Na żywo';

  @override
  String get quickSplitDefaultHost => 'Gospodarz';

  @override
  String get quickSplitReceiptOne => 'Paragon 1';

  @override
  String quickSplitErrorStartingLive(String error) {
    return 'Nie udało się uruchomić stolika na żywo: $error';
  }

  @override
  String get quickSplitJoinLiveTitle => 'Dołącz do stolika na żywo';

  @override
  String get quickSplitTableCodeLabel => '6-znakowy kod stolika';

  @override
  String get quickSplitTableCodeHint => 'np. X7K9P2';

  @override
  String get quickSplitScanQr => 'Skanuj QR';

  @override
  String get quickSplitYourNameLabel => 'Twoje imię';

  @override
  String get quickSplitYourNameHint => 'np. Aga, Marek';

  @override
  String get quickSplitEnterCodeAndName => 'Wpisz kod stolika oraz swoje imię.';

  @override
  String get quickSplitJoinButton => 'Dołącz';

  @override
  String get quickSplitSaveBill => 'Zapisz rachunek';

  @override
  String quickSplitSavedSuccess(String title) {
    return 'Zapisano „$title”! Śledź spłaty w Zapisanych rachunkach.';
  }

  @override
  String quickSplitErrorSavingBill(String error) {
    return 'Błąd zapisywania rachunku: $error';
  }

  @override
  String get quickSplitUpdatedSuccess =>
      'Zapisany rachunek został zaktualizowany!';

  @override
  String quickSplitErrorUpdatingBill(String error) {
    return 'Błąd aktualizacji rachunku: $error';
  }

  @override
  String get quickSplitRenameSavedBill => 'Zmień nazwę rachunku';

  @override
  String quickSplitRenamedSuccess(String title) {
    return 'Zmieniono nazwę na „$title”.';
  }

  @override
  String quickSplitErrorRenamingBill(String error) {
    return 'Błąd zmiany nazwy rachunku: $error';
  }

  @override
  String quickSplitErrorUpdatingPayment(String error) {
    return 'Błąd aktualizacji statusu płatności: $error';
  }

  @override
  String get quickSplitStartNewBillTitle => 'Zacząć nowy rachunek?';

  @override
  String get quickSplitClearBillTitle => 'Wyczyścić bieżący rachunek?';

  @override
  String quickSplitStartNewBillContent(String title) {
    return 'To wyczyści ekran pod nowy rachunek. Twój zapisany rachunek „$title” pozostanie bezpieczny w Zapisanych rachunkach.';
  }

  @override
  String get quickSplitClearBillContent =>
      'To usunie wszystkie pozycje i wyzeruje rachunek.';

  @override
  String get quickSplitNewBillButton => 'Nowy rachunek';

  @override
  String get quickSplitClearButton => 'Wyczyść';

  @override
  String get quickSplitNewReceiptScanned => 'Zeskanowano nowy paragon';

  @override
  String quickSplitFoundItemsPrompt(int count) {
    return 'Znaleziono $count poz. Czy chcesz zastąpić bieżący rachunek, czy dopisać te pozycje?';
  }

  @override
  String get quickSplitAddToCurrent => 'Dopisz do obecnego';

  @override
  String get quickSplitReplaceBill => 'Zastąp rachunek';

  @override
  String quickSplitScannedItemsSuccess(int count) {
    return 'Zeskanowano $count poz.! Kliknij imiona pod pozycjami, by je przypisać.';
  }

  @override
  String get quickSplitScanReceipt => 'Skanuj paragon';

  @override
  String get quickSplitTakePhotoSubtitle =>
      'Użyj aparatu do zeskanowania papierowego paragonu';

  @override
  String get quickSplitFriendNameHint => 'Imię znajomego (np. Aga, Marek)';

  @override
  String quickSplitAlreadyAtTable(String name) {
    return '$name już jest przy stoliku.';
  }

  @override
  String get quickSplitItemNameHint => 'Nazwa pozycji (np. Pizza Margherita)';

  @override
  String quickSplitShareHeadingNamed(String title, String person) {
    return 'QuidSplit ($title) — Rozliczenie dla $person:';
  }

  @override
  String quickSplitShareHeadingDefault(String person) {
    return 'Rozliczenie rachunku QuidSplit dla $person:';
  }

  @override
  String quickSplitSplitWays(int count) {
    return ' (podzielone na $count)';
  }

  @override
  String quickSplitShareTipLine(String amount) {
    return '- Serwis / Napiwek: $amount';
  }

  @override
  String quickSplitTotalToPay(String name, String amount) {
    return 'Łącznie do zapłaty dla $name: $amount';
  }

  @override
  String quickSplitPersonShareTitle(String person) {
    return 'Udział: $person';
  }

  @override
  String get quickSplitShareBreakdownWhatsapp =>
      'Udostępnij rozliczenie (WhatsApp / SMS)';

  @override
  String get quickSplitBreakdownCopied => 'Rozliczenie skopiowane!';

  @override
  String get quickSplitSavedButton => 'Zapisane';

  @override
  String get quickSplitStartNewBillTooltip => 'Zacznij nowy rachunek';

  @override
  String get quickSplitClearBillTooltip => 'Wyczyść rachunek';

  @override
  String get quickSplitSavedBillFallback => 'Zapisany rachunek';

  @override
  String get quickSplitUnsavedEdits =>
      'Niezapisane zmiany — kliknij „Zapisz zmiany” poniżej';

  @override
  String get quickSplitSyncedLive =>
      'Zsynchronizowano ze stolikiem Live • Spłaty aktualizują się na żywo';

  @override
  String get quickSplitSavedInHistory =>
      'Zapisano w historii • Odhaczenia spłat zapisują się automatycznie';

  @override
  String get quickSplitJoinLive => 'Dołącz Live';

  @override
  String get quickSplitPeopleAtTable => 'Osoby przy stoliku';

  @override
  String get quickSplitUnassignedTip =>
      'Wskazówka: Zawsze sprawdź zeskanowane pozycje z sumą na paragonie — zagięcia lub odblaski mogą czasem przekłamać cyfrę.';

  @override
  String get quickSplitEmptyHint =>
      'Zeskanuj papierowy paragon, dodaj pozycje ręcznie lub kliknij Na żywo, aby od razu otworzyć wspólny stolik.';

  @override
  String get quickSplitSummaryTitle => 'Podsumowanie podziału';

  @override
  String get quickSplitPaidTapBreakdown => 'Zapłacono • Kliknij po szczegóły';

  @override
  String get quickSplitTapQrWhatsapp =>
      'Kliknij po kod QR i wysyłkę na WhatsApp';

  @override
  String get quickSplitNothingAssigned => 'Nic jeszcze nie przypisano';

  @override
  String get quickSplitSaveChanges => 'Zapisz zmiany';

  @override
  String get quickSplitSupportTitle => 'Oszczędziliśmy Ci liczenia w pubie?';

  @override
  String get quickSplitSupportSubtitle =>
      'Pomóż utrzymać QuidSplit bez reklam — postaw twórcy piwo';

  @override
  String get quickSplitScanTableQrTitle => 'Skanuj QR stolika';

  @override
  String get quickSplitScanTableQrHint =>
      'Skieruj aparat na kod QR stolika QuidSplit u gospodarza.';

  @override
  String get quickSplitBillNameHint =>
      'Nazwa rachunku (np. Obiad, Piątkowy pub)';

  @override
  String get savedBillsDeleteConfirmContent =>
      'To trwale usunie ten zapisany rachunek z Twojej historii. Tej operacji nie można cofnąć.';

  @override
  String get savedBillsDeletedSuccess => 'Zapisany rachunek usunięty.';

  @override
  String savedBillsErrorDeleting(String error) {
    return 'Błąd usuwania rachunku: $error';
  }

  @override
  String get savedBillsNoFriendsAssigned => 'Brak przypisanych znajomych';

  @override
  String savedBillsAllSettled(int paid, int total) {
    return 'Wszystko rozliczone ($paid/$total)';
  }

  @override
  String get savedBillsTitle => 'Zapisane rachunki';

  @override
  String savedBillsErrorLoading(String error) {
    return 'Błąd wczytywania zapisanych rachunków: $error';
  }

  @override
  String get savedBillsEmptyTitle => 'Brak zapisanych rachunków.';

  @override
  String get savedBillsEmptySubtitle =>
      'Podziel paragon i kliknij „Zapisz rachunek”, aby śledzić, kto już Ci oddał pieniądze.';

  @override
  String savedBillsMeta(String date, int items, int people) {
    return '$date • $items poz. • $people os.';
  }

  @override
  String get savedBillsDeleteTooltip => 'Usuń zapisany rachunek';

  @override
  String get supportTipCoffeeTitle => 'Postaw kawę';

  @override
  String get supportTipCoffeeSubtitle => 'Paliwo na nocną sesję kodowania';

  @override
  String get supportTipPintTitle => 'Postaw brytyjskiego pinta';

  @override
  String get supportTipPintSubtitle => 'Na zdrowie od PaG Studio!';

  @override
  String get supportTipMealTitle => 'Zaproś na obiad';

  @override
  String get supportTipMealSubtitle =>
      'Wsparcie serwerów i kolejnych aktualizacji';

  @override
  String get supportPurchaseError => 'Nie udało się dokończyć zakupu.';

  @override
  String get supportStoreNotReady =>
      'Napiwki w sklepie są właśnie konfigurowane. Dziękujemy za chęć wsparcia!';

  @override
  String get supportCheckoutError => 'Nie można teraz rozpocząć płatności.';

  @override
  String get supportThankYouTitle => 'Dziękujemy!';

  @override
  String get supportThankYouMessage =>
      'Twoje wsparcie znaczy bardzo wiele dla niezależnego twórcy i pomaga utrzymać QuidSplit całkowicie za darmo i bez reklam dla wszystkich.';

  @override
  String get supportYouAreWelcome => 'Nie ma za co!';

  @override
  String get supportTitle => 'Wesprzyj QuidSplit';

  @override
  String get supportNoAdsTitle => 'Zero reklam. Zero subskrypcji.';

  @override
  String get supportParagraph1 =>
      'QuidSplit tworzy niezależny programista z prostą obietnicą: bez natrętnych reklam, bez obowiązkowych kont i bez płatnych blokad, gdy chcesz po prostu podzielić rachunek ze znajomymi.';

  @override
  String get supportParagraph2 =>
      'Możemy utrzymywać aplikację całkowicie bez reklam dzięki dobrowolnym napiwkom od takich użytkowników jak Ty. Jeśli QuidSplit zaoszczędził Ci dziś czas, możesz postawić twórcy kawę, piwo lub obiad poniżej.';

  @override
  String get supportChooseTip => 'Wybierz napiwek';

  @override
  String get supportDisclaimer =>
      'To w 100% dobrowolny, jednorazowy napiwek realizowany bezpiecznie przez Twoje konto w sklepie z aplikacjami. Nie odblokowuje dodatkowych funkcji ani nie uruchamia subskrypcji.';

  @override
  String termsErrorSaving(String error) {
    return 'Błąd zapisywania akceptacji: $error';
  }

  @override
  String get termsCardDisclaimerTitle => 'Regulamin i zastrzeżenia';

  @override
  String get termsCardDisclaimerBody =>
      'QuidSplit (od PaG Studio) jest wyłącznie kalkulatorem podziału rachunków oraz generatorem kodów QR i linków. Nie jesteśmy bankiem ani instytucją płatniczą i nigdy nie przechowujemy, nie przyjmujemy ani nie przetwarzamy Twoich środków.';

  @override
  String get termsCard1Title => '1. Szybki podział rachunku (OCR i pozycje)';

  @override
  String get termsCard1Body =>
      'Skanuj papierowe paragony lub wpisuj pozycje ręcznie, przypisuj dania i napoje osobom przy stoliku i wyliczaj proporcjonalny napiwek lub serwis. Rozpoznawanie tekstu działa lokalnie na Twoim urządzeniu, a ostateczne rozliczenia odbywają się poza QuidSplit w Twojej aplikacji bankowej lub przez link płatniczy.';

  @override
  String get termsCard2Title => '2. Darmowy przelew bankowy (QR / Link)';

  @override
  String get termsCard2Body =>
      'QuidSplit generuje kod QR lub link do bezpośredniego przelewu bez limitów kwotowych i ilościowych. Aby skorzystać z tej funkcji, potrzebujesz konta w Revolut, Monzo, Starling Bank lub PayPal, ponieważ to ci dostawcy realizują właściwy przelew poza naszą aplikacją.';

  @override
  String get termsCard3Title => '3. Wyjazdy grupowe i dane bankowe';

  @override
  String get termsCard3Body =>
      'Wyjazdy grupowe śledzą wspólne wydatki i wyliczają, kto komu ile wisi. Końcowe rozliczenia odbywają się poza QuidSplit — przez Revolut, Monzo, Starling Bank, PayPal lub zwykły przelew w Twojej aplikacji bankowej. Aby ułatwić tradycyjne przelewy, aplikacja może wyświetlać dane konta odbiorcy (wyłącznie jeśli sam zapisał je w swoim profilu).';

  @override
  String termsVersionFooter(String version) {
    return 'Wersja regulaminu $version • PaG Studio • Stworzone w UK 🇬🇧';
  }

  @override
  String get termsHeaderReadOnlySubtitle => 'JAK DZIAŁA QUIDSPLIT';

  @override
  String get termsHeaderAcceptSubtitle =>
      'PRZECZYTAJ I ZAAKCEPTUJ, ABY KONTYNUOWAĆ';

  @override
  String get termsCheckboxLabel =>
      'Rozumiem, jak działa QuidSplit i akceptuję powyższy regulamin oraz zasady.';

  @override
  String get termsAcceptContinueButton => 'Akceptuj i kontynuuj';

  @override
  String get welcomeEnterDisplayName => 'Wpisz swoją wyświetlaną nazwę.';

  @override
  String get welcomeEnterRecoveryKey => 'Wpisz swój klucz odzyskiwania.';

  @override
  String get welcomeRestoreAccountTitle => 'Odzyskaj konto';

  @override
  String get welcomeTitle => 'Witaj';

  @override
  String get welcomeRestoreSubtitle =>
      'Wklej swój 16-znakowy klucz odzyskiwania.';

  @override
  String get welcomeSubtitle => 'Jak mają się do Ciebie zwracać znajomi?';

  @override
  String get welcomeDisplayNameHint => 'Wyświetlana nazwa (np. Paweł)';

  @override
  String get welcomeRestoreButton => 'Odzyskaj';

  @override
  String get welcomeCreateNewAccount => 'Nie mam klucza. Utwórz nowe konto.';

  @override
  String get welcomeRestoreViaKey =>
      'Masz już konto? Odzyskaj za pomocą klucza';

  @override
  String get supportBannerDefaultTitle => 'Podoba Ci się QuidSplit bez reklam?';

  @override
  String get supportBannerDefaultSubtitle =>
      'Postaw niezależnemu twórcy kawę lub piwo';

  @override
  String get profileLanguageTitle => 'Język';

  @override
  String get profileSelectLanguageTitle => 'Wybierz język';
}
