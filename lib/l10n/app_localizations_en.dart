// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'QuidSplit';

  @override
  String get aboutStudioTitle => 'About PaG Studio';

  @override
  String get aboutCouldNotOpenLink => 'Could not open link';

  @override
  String get aboutViewOnAppStore => 'View on App Store';

  @override
  String get aboutGetItOnGooglePlay => 'Get it on Google Play';

  @override
  String get aboutStudioSubtitle => 'Independent Mobile & Web Studio · UK';

  @override
  String get aboutStudioDescription =>
      'PaG Studio builds practical, privacy-first apps designed to simplify everyday life. No clutter, no unnecessary sign-ups — just reliable tools crafted with care.';

  @override
  String get aboutVisitWebsite => 'Visit pagstudio.app';

  @override
  String get aboutOurOtherApps => 'Our Other Apps';

  @override
  String get aboutVintageOrganizerSubtitle =>
      'Classic Personal Organizer & Notes';

  @override
  String get aboutVintageOrganizerDescription =>
      'A timeless digital organizer combining an address book, calendar, and a rich notebook with OCR scanning and shopping lists — built with classic craftsmanship.';

  @override
  String get aboutPantryMasterSubtitle =>
      'Smart Pantry, Shopping & Ingredient Scanner';

  @override
  String get aboutPantryMasterDescription =>
      'Track household groceries, share real-time family shopping lists, and scan product barcodes or ingredient labels for instant health and safety insights.';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get historyTitle => 'Bill History';

  @override
  String get historyLoginRequired => 'Please log in to view your history.';

  @override
  String get historyFilterAll => 'All';

  @override
  String get historyFilterQuickSplit => 'Quick Split';

  @override
  String get historyFilterGroupTrips => 'Group Trips';

  @override
  String get historyFilterTransfers => 'Transfers';

  @override
  String historyAllPaid(int paid, int total) {
    return 'All paid ($paid/$total)';
  }

  @override
  String historyPartialPaid(int paid, int total, String amount) {
    return '$paid/$total paid • $amount left';
  }

  @override
  String historyQuickBillSplitSubtitle(String date) {
    return 'Quick Bill Split • $date';
  }

  @override
  String get historyDefaultGroupTrip => 'Group Trip';

  @override
  String get historyOpenTrip => 'Open trip';

  @override
  String get historySettled => 'Settled';

  @override
  String historyPendingCount(int count) {
    return '$count pending';
  }

  @override
  String historyGroupTripsSubtitle(String date) {
    return 'Group Trips • $date';
  }

  @override
  String historyProviderQrTransfer(String provider) {
    return '$provider QR Transfer';
  }

  @override
  String get historyDirectQrTransfer => 'Direct QR Transfer';

  @override
  String historyFreeBankTransferSubtitle(String date) {
    return 'Free Bank Transfer • $date';
  }

  @override
  String get historyQrGenerated => 'QR Generated';

  @override
  String historyDeleteGroupConfirm(String title) {
    return 'This will permanently delete the settled group \"$title\" and its expenses from history and archive. This action cannot be undone.';
  }

  @override
  String historyDeleteQuickSplitConfirm(String title) {
    return 'Remove \"$title\" from your saved bills and history?';
  }

  @override
  String historyDeleteTransferConfirm(String title) {
    return 'Remove \"$title\" from your transfer history?';
  }

  @override
  String historyDeleteTitle(String title) {
    return 'Delete \"$title\"?';
  }

  @override
  String get historyEntryDeleted => 'Entry deleted from history.';

  @override
  String historyErrorDeleting(String error) {
    return 'Error deleting entry: $error';
  }

  @override
  String get historyEmptyTitle => 'Nothing here yet.';

  @override
  String get historyEmptySubtitle =>
      'Saved quick bills, group trips, and QR transfers will all show up here.';

  @override
  String get historyDeleteTooltip => 'Delete Entry';

  @override
  String get lockSecuredConnection => 'Secured connection';

  @override
  String get lockAuthenticating => 'Authenticating...';

  @override
  String get lockLocalizedReason => 'Please authenticate to access QuidSplit';

  @override
  String get lockAuthError => 'Authentication error. Try again.';

  @override
  String get lockAuthFailed => 'Authentication failed. Try again.';

  @override
  String get lockTitle => 'QuidSplit Locked';

  @override
  String get lockUnlockButton => 'Unlock';

  @override
  String get commonRemove => 'Remove';

  @override
  String commonError(String error) {
    return 'Error: $error';
  }

  @override
  String bankTitle(String regionCode) {
    return 'Bank Details ($regionCode)';
  }

  @override
  String get bankSafeTitle => '100% Safe & Secure';

  @override
  String get bankSafeDescription =>
      'QuidSplit never touches your money. Your details are only shown to members of your groups so they can copy your transfer details or scan your payment QR code.';

  @override
  String bankYourDetailsTitle(String flag, String regionCode) {
    return 'Your Receiving Details ($flag $regionCode)';
  }

  @override
  String get bankEditButton => 'Edit / Add Payment Link';

  @override
  String get bankRemoveButton => 'Remove Payment Details';

  @override
  String get bankInstantLinkTitle => 'Instant Payment Link for QR (Optional)';

  @override
  String get bankInstantLinkSubtitle =>
      'Choose your provider and paste your payment link to generate a scannable QR code.';

  @override
  String bankProviderLinkLabel(String provider) {
    return '$provider Payment Link';
  }

  @override
  String get bankSaveButton => 'Securely Save Details';

  @override
  String bankInvalidProviderLink(String provider) {
    return 'Enter a valid $provider link.';
  }

  @override
  String get bankEnterUkOrLink =>
      'Enter your UK bank details or a payment link to save.';

  @override
  String get bankSortCodeLengthError => 'Sort code must be 6 digits.';

  @override
  String get bankAccountNumberLengthError => 'Account number must be 8 digits.';

  @override
  String get bankEnterPlOrLink =>
      'Enter your BLIK phone number, account number or payment link.';

  @override
  String get bankBlikLengthError =>
      'BLIK phone number must be 9 digits (e.g. 600123456).';

  @override
  String get bankNrbLengthError =>
      'Polish account number (NRB) must be 26 digits.';

  @override
  String get bankEnterEuOrLink => 'Enter your IBAN or a payment link to save.';

  @override
  String get bankIbanInvalidError =>
      'Enter a valid IBAN (e.g. DE89370400440532013000).';

  @override
  String get bankDetailsSaved => 'Payment details securely saved.';

  @override
  String bankErrorSaving(String error) {
    return 'Error saving: $error';
  }

  @override
  String get bankRemoveDialogTitle => 'Remove Payment Details?';

  @override
  String get bankRemoveDialogContent =>
      'This will permanently delete your receiving bank details and payment link for this region from the database. You can add them again at any time.';

  @override
  String get bankDetailsRemoved => 'Payment details removed.';

  @override
  String get bankSummarySortCode => 'SORT CODE';

  @override
  String get bankSummaryAccountNumber => 'ACCOUNT NUMBER';

  @override
  String get bankSummaryBlikPhone => 'BLIK PHONE NUMBER';

  @override
  String get bankSummaryNrb => 'ACCOUNT NUMBER (NRB)';

  @override
  String get bankSummaryAccountHolder => 'ACCOUNT HOLDER';

  @override
  String get bankSummaryIban => 'IBAN (SEPA)';

  @override
  String bankSummaryProviderLink(String provider) {
    return '$provider PAYMENT LINK (QR)';
  }

  @override
  String get bankPlSectionTitle => 'BLIK & Polish Bank Transfer';

  @override
  String get bankBlikPhoneLabel => 'Phone Number for BLIK';

  @override
  String get bankNrbLabel => 'Bank Account Number NRB (Optional)';

  @override
  String get bankNrbHint => '26 digits';

  @override
  String get bankEuSectionTitle => 'SEPA Bank Transfer (IBAN)';

  @override
  String get bankAccountHolderLabel => 'Account Holder Name';

  @override
  String get bankAccountHolderHint => 'e.g. Jan Kowalski';

  @override
  String get bankIbanLabel => 'IBAN';

  @override
  String get bankUkSectionTitle => 'UK Bank Transfer (Optional)';

  @override
  String get bankSortCodeLabel => 'Sort Code';

  @override
  String get bankAccountNumberLabel => 'Account Number';

  @override
  String get transferSessionRestart =>
      'User session not found. Please restart the app.';

  @override
  String transferDbError(String error) {
    return 'Database connection error: $error';
  }

  @override
  String get transferSessionNotFound => 'User session not found.';

  @override
  String get transferNoPaymentDetails =>
      'No payment details found. Add your payment link, BLIK phone or IBAN in Profile & Settings -> Bank Details.';

  @override
  String get transferEnterAmount => 'Please enter an amount.';

  @override
  String get transferEnterValidAmount => 'Please enter a valid amount.';

  @override
  String get transferNoDetailsSet => 'No payment details set';

  @override
  String transferActiveLinkProvider(String provider) {
    return 'Active link: $provider';
  }

  @override
  String get transferActivePaymentLink => 'Active payment link';

  @override
  String get transferActiveSepaIban => 'Active SEPA IBAN (EPC QR)';

  @override
  String transferActiveBlik(String phone) {
    return 'Active BLIK: $phone';
  }

  @override
  String transferTitle(String regionCode) {
    return 'Friend Transfer ($regionCode)';
  }

  @override
  String get transferHistoryButton => 'History';

  @override
  String get transferHeading => 'Free Bank Transfer';

  @override
  String get transferSubheading =>
      'Direct transfer via your saved payment details. No limits, no fees.';

  @override
  String get transferUnlimited => 'Unlimited';

  @override
  String transferAmountLabel(String symbol) {
    return 'Amount ($symbol)';
  }

  @override
  String get transferGenerateQrButton => 'Generate Free QR Code';

  @override
  String get transferScanSepaQr => 'Scan with EU Banking App (SEPA QR)';

  @override
  String get transferScanCamera => 'Scan with Phone Camera';

  @override
  String get transferBlikPhoneTitle => 'BLIK na telefon';

  @override
  String get transferBlikCopied => 'BLIK phone number copied!';

  @override
  String get transferCopyPhone => 'Copy Phone';

  @override
  String get transferAmountCopied => 'Amount copied!';

  @override
  String get transferCopyAmount => 'Copy Amount';

  @override
  String get transferZeroCommission => '0% Commission. Instant Transfer.';

  @override
  String transferCurrencyLabel(String currency) {
    return 'Currency: $currency';
  }

  @override
  String get transferDoneReset => 'Done / Reset';

  @override
  String get transferDeleteDialogTitle => 'Delete transfer?';

  @override
  String get transferDeleteDialogContent =>
      'Remove this QR transfer entry from your history?';

  @override
  String get transferHistoryTitle => 'Transfer History';

  @override
  String get transferHistoryLoginRequired =>
      'Please log in to view transfer history.';

  @override
  String get transferHistoryLoadError => 'Error loading transfers.';

  @override
  String get transferHistoryEmpty => 'No QR transfers yet.';

  @override
  String get transferDeleteTooltip => 'Delete Transfer';

  @override
  String get commonUnknown => 'Unknown';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonSave => 'Save';

  @override
  String get commonClose => 'Close';

  @override
  String get commonShare => 'Share';

  @override
  String get groupCurrencyGbp => 'British Pound (£)';

  @override
  String get groupCurrencyPln => 'Polski Złoty (zł)';

  @override
  String get groupCurrencyEur => 'Euro (€)';

  @override
  String get groupTripCurrency => 'Trip Currency';

  @override
  String groupErrorUpdatingCurrency(String error) {
    return 'Error updating currency: $error';
  }

  @override
  String groupPersonAdded(String name) {
    return '$name added to the group!';
  }

  @override
  String groupErrorAddingPerson(String error) {
    return 'Error adding person: $error';
  }

  @override
  String get groupAddPerson => 'Add Person';

  @override
  String get groupAddPersonHint =>
      'Add someone who doesn\'t have the app. You can assign expenses to them later.';

  @override
  String get groupFriendNameLabel => 'Friend\'s Name (e.g., Aga)';

  @override
  String get groupAddNewExpense => 'Add New Expense';

  @override
  String get groupExpenseWhatForHint => 'What for? (e.g., Pizza, Taxi)';

  @override
  String get groupWhoPaid => 'Who paid?';

  @override
  String groupErrorAddingExpense(String error) {
    return 'Error adding expense: $error';
  }

  @override
  String get groupEditDeleteExpense => 'Edit / Delete Expense';

  @override
  String get groupExpenseWhatFor => 'What for?';

  @override
  String get groupExpenseDeleted => 'Expense deleted successfully';

  @override
  String groupErrorDeletingExpense(String error) {
    return 'Error deleting expense: $error';
  }

  @override
  String get groupExpenseUpdated => 'Expense updated successfully';

  @override
  String groupErrorUpdatingExpense(String error) {
    return 'Error updating expense: $error';
  }

  @override
  String get groupSettledSuccess => 'Group settled successfully!';

  @override
  String groupErrorSettling(String error) {
    return 'Error settling group: $error';
  }

  @override
  String get groupUserNoAccount => 'This user does not have an account.';

  @override
  String groupNoBankDetails(String name) {
    return 'No bank details saved for $name.';
  }

  @override
  String groupShareSettlementHeader(String amount, String name) {
    return 'QuidSplit settlement: $amount to $name.';
  }

  @override
  String groupSharePayOnline(String link) {
    return 'Pay online: $link';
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
    return 'Recipient: $name';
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
    return 'Account: $account';
  }

  @override
  String groupPayUser(String name) {
    return 'Pay $name';
  }

  @override
  String get groupBlikHeading => 'BLIK NA TELEFON';

  @override
  String get groupBlikPhoneCopied => 'BLIK phone copied!';

  @override
  String get groupNrbCopied => 'NRB copied!';

  @override
  String get groupSepaEpcQrCode => 'SEPA EPC QR Code';

  @override
  String get groupIbanCopied => 'IBAN copied!';

  @override
  String get groupCopySortCode => 'Copy Sort Code';

  @override
  String get groupSortCodeCopied => 'Sort Code copied!';

  @override
  String get groupCopyAccountNumber => 'Copy Account Number';

  @override
  String get groupAccountNumberCopied => 'Account Number copied!';

  @override
  String get groupCopyForWhatsapp => 'Copy for WhatsApp / SMS';

  @override
  String get groupPaymentMessageCopied =>
      'Payment message copied! Paste it into WhatsApp or SMS.';

  @override
  String groupSummaryHeadingName(String tripName) {
    return 'QuidSplit — $tripName';
  }

  @override
  String groupSummaryHeadingPin(String pin) {
    return 'QuidSplit — Trip Summary (PIN: $pin)';
  }

  @override
  String groupSummaryTotalSpent(String amount, String people) {
    return 'Total spent: $amount ($people)';
  }

  @override
  String groupSummaryPerPerson(String amount) {
    return 'Share per person: $amount';
  }

  @override
  String get groupSummaryWhoPaid => 'Who paid:';

  @override
  String get groupSummaryFinalSettlement => 'Final Settlement:';

  @override
  String get groupSummaryEveryoneEven =>
      'Everyone is even — no transfers needed!';

  @override
  String get groupSummaryPaidSuffix => ' (Paid)';

  @override
  String groupErrorSharingSummary(String error) {
    return 'Error sharing summary: $error';
  }

  @override
  String get groupTotalSpentLabel => 'TOTAL SPENT';

  @override
  String groupExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expenses',
      one: '1 expense',
    );
    return '$_temp0';
  }

  @override
  String get groupPerPersonLabel => 'PER PERSON';

  @override
  String groupPersonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String get groupWhoPaidWhat => 'Who paid what';

  @override
  String get groupFinalSettlement => 'Final Settlement';

  @override
  String get groupSettledEven => 'Group settled! Everyone is even.';

  @override
  String groupMustPay(String fromName, String toName) {
    return '$fromName must pay $toName';
  }

  @override
  String get groupPaymentDetailsTooltip => 'Payment Details';

  @override
  String get groupAddExpense => 'Add Expense';

  @override
  String get groupSettleUpButton => 'Settle Up Group';

  @override
  String groupOnlyAdminCanSettle(String adminName) {
    return 'Only the group admin ($adminName) can settle up and close this trip.';
  }

  @override
  String get groupDashboardTitle => 'Group Dashboard';

  @override
  String get groupErrorLoadingData => 'Error loading group data.';

  @override
  String get groupNotFound => 'Group not found.';

  @override
  String get groupPinLabel => 'Group PIN';

  @override
  String groupAdminBadge(String adminName, String currencyCode) {
    return 'Admin: $adminName • $currencyCode';
  }

  @override
  String get groupSettledClosedBadge => 'SETTLED & CLOSED';

  @override
  String get groupErrorLoadingExpenses => 'Error loading expenses.';

  @override
  String get groupNoExpensesYet => 'No expenses yet. Add the first one!';

  @override
  String get groupCannotEditSettled =>
      'Cannot edit expenses in a settled group.';

  @override
  String groupPaidByTapToEdit(String name) {
    return 'Paid by: $name (Tap to edit)';
  }

  @override
  String groupPaidBy(String name) {
    return 'Paid by: $name';
  }

  @override
  String get gatewayEnterGroupName => 'Please enter a name for your group.';

  @override
  String gatewayGroupCreated(String groupName) {
    return 'Group \"$groupName\" created successfully!';
  }

  @override
  String get gatewayPinLengthError => 'PIN must be exactly 6 characters.';

  @override
  String get gatewayJoinedSuccess => 'Joined group successfully!';

  @override
  String get gatewayTitle => 'Group Setup';

  @override
  String get gatewayStartNewGroup => 'Start a New Group';

  @override
  String get gatewayStartNewGroupSubtitle =>
      'Give your trip or night out a name so you can easily find it later.';

  @override
  String get gatewayGroupNameHint => 'e.g. Spain 2026, Pub Friday...';

  @override
  String get gatewayCreateButton => 'Create New Group';

  @override
  String get gatewayOrDivider => 'OR';

  @override
  String get gatewayJoinExistingGroup => 'Join Existing Group';

  @override
  String get gatewayJoinExistingSubtitle =>
      'Enter the 6-character PIN provided by the group creator.';

  @override
  String get gatewayJoinButton => 'Join Group';

  @override
  String get homeSelectRegionCurrency => 'Select Region & Currency';

  @override
  String get homeHeroTitle => 'What do you need to do?';

  @override
  String get homeHeroSubtitle =>
      'Choose how you want to split bills or settle up today.';

  @override
  String get homeQuickSplitBadge => 'OCR • ITEM BY ITEM';

  @override
  String get homeQuickSplitTitle => 'Quick Bill Split';

  @override
  String get homeQuickSplitSubtitle =>
      'Scan a receipt, assign dishes & drinks, add tip and share instant QR breakdowns.';

  @override
  String get homeTransferBadge => '0% FEE • UNLIMITED';

  @override
  String get homeTransferTitle => 'Free Bank Transfer';

  @override
  String get homeTransferSubtitle =>
      'Generate an instant QR code via Revolut, Starling, Monzo or PayPal.';

  @override
  String get homeGroupsBadge => 'SHARED • UNLIMITED';

  @override
  String get homeGroupsTitle => 'Group Trips';

  @override
  String get homeGroupsSubtitle =>
      'Create or join a group for pub rounds, holidays and shared expenses.';

  @override
  String get homeHistoryBadge => 'ALL IN ONE • LEDGER';

  @override
  String get homeHistoryTitle => 'Bill History';

  @override
  String get homeHistorySubtitle =>
      'Check every saved bill, group trip and QR transfer in one place and track who paid.';

  @override
  String get homeFooterCredit => 'PaG Studio • Made in the UK 🇬🇧';

  @override
  String get homeHeaderTagline => 'FAST & SIMPLE SETTLEMENTS';

  @override
  String get commonContinue => 'Continue';

  @override
  String get commonApply => 'Apply';

  @override
  String get liveTableCurrency => 'Table Currency';

  @override
  String liveErrorUpdatingCurrency(String error) {
    return 'Could not update currency: $error';
  }

  @override
  String liveShareHeader(String title, String code) {
    return 'QuidSplit Live — $title (Code: $code)';
  }

  @override
  String liveShareTransfer(String from, String to, String amount) {
    return 'Transfer: $from owes $to $amount';
  }

  @override
  String liveShareItemsBreakdown(String name) {
    return 'Items breakdown for $name:';
  }

  @override
  String liveShareTipShare(String amount) {
    return '- Tip / Service charge share: $amount';
  }

  @override
  String liveSharePaidOutOfPocket(String amount) {
    return '- Paid out of pocket: $amount';
  }

  @override
  String get liveShareWhoOwesWhom => 'Who owes whom:';

  @override
  String get liveSharePaidVsShare => 'Paid vs. Share:';

  @override
  String liveSharePersonPaidVsShare(String person, String paid, String share) {
    return '- $person: Paid $paid | Share $share';
  }

  @override
  String liveSharePayHostOnline(String hostName, String link) {
    return 'Pay $hostName online: $link';
  }

  @override
  String get liveSepaBankTransferQr => 'SEPA Bank Transfer QR (EPC)';

  @override
  String get liveAddOneItemBeforeSave =>
      'Add at least one item before saving the bill.';

  @override
  String liveSavedToSavedBills(String title) {
    return 'Saved \"$title\" to Saved Bills!';
  }

  @override
  String liveUpdatedInSavedBills(String title) {
    return 'Updated \"$title\" in Saved Bills!';
  }

  @override
  String liveErrorSavingBill(String error) {
    return 'Could not save bill: $error';
  }

  @override
  String liveInviteShareText(String title, String code) {
    return 'Join our live bill \"$title\" on QuidSplit!\nTable Code: $code';
  }

  @override
  String liveTableCodeTitle(String code) {
    return 'Table Code: $code';
  }

  @override
  String get liveInviteDescription =>
      'Friends can enter this code in QuidSplit to tap their own items live.';

  @override
  String get liveShareTableCode => 'Share Table Code';

  @override
  String get liveCopyCode => 'Copy Code';

  @override
  String get liveTableCodeCopied => 'Table code copied!';

  @override
  String liveSettlementAndPay(String hostName) {
    return 'Settlement & Pay $hostName';
  }

  @override
  String get liveScanQrPaymentLink => 'Scan QR code to open payment link';

  @override
  String get livePaidVsShareSummary => 'Paid vs. Share Summary';

  @override
  String livePaidAndShareRow(String paid, String share) {
    return 'Paid $paid • Share $share';
  }

  @override
  String get liveShareSettlementDetails => 'Share Settlement & Details';

  @override
  String get liveCopySettlementText => 'Copy Settlement Text';

  @override
  String get liveSettlementCopied => 'Settlement copied!';

  @override
  String get liveWhoPaidReceiptTitle => 'Who Paid This Receipt?';

  @override
  String get liveWhoPaidReceiptSubtitle =>
      'Select who paid for this round / receipt so settlements calculate automatically:';

  @override
  String get liveOrTypeAnotherName => 'Or type another name';

  @override
  String get liveScanNoItemsError =>
      'Could not read items clearly. Try better lighting or add items manually.';

  @override
  String liveScanAddedItems(int count, String payer) {
    return 'Added $count item(s) paid by $payer!';
  }

  @override
  String liveErrorScanningReceipt(String error) {
    return 'Error scanning receipt: $error';
  }

  @override
  String get liveAddReceipt => 'Add Receipt';

  @override
  String get liveTakePhoto => 'Take a Photo';

  @override
  String get liveTakePhotoSubtitle => 'Scan a pub round or restaurant bill';

  @override
  String get liveChooseGallery => 'Choose from Gallery';

  @override
  String get liveChooseGallerySubtitle => 'Pick an existing receipt photo';

  @override
  String get liveScanTip =>
      'Tip: Always double-check scanned items against the receipt total — folds, glare, or faint print can occasionally misread a digit. Tap any item to edit.';

  @override
  String get liveAddRoundItem => 'Add Round / Item';

  @override
  String get liveEditItem => 'Edit Item';

  @override
  String get liveItemRoundHint => 'Item / Round (e.g., 3 Pints, Duck)';

  @override
  String livePriceDiscountHint(String symbol) {
    return 'Price ($symbol) — use minus for discount';
  }

  @override
  String get livePaidByLabel => 'Paid by:';

  @override
  String liveErrorDeletingItem(String error) {
    return 'Error deleting item: $error';
  }

  @override
  String liveRoundReceiptLabel(int count) {
    return 'Round / Receipt $count';
  }

  @override
  String liveErrorSavingItem(String error) {
    return 'Error saving item: $error';
  }

  @override
  String get liveCustomTipTitle => 'Custom Service Charge / Tip';

  @override
  String liveErrorUpdatingTip(String error) {
    return 'Error updating tip: $error';
  }

  @override
  String liveBreakdownFor(String name) {
    return 'Breakdown for $name';
  }

  @override
  String get liveTipServiceCharge => 'Tip / Service Charge';

  @override
  String get liveAlreadyPaidOutOfPocket => 'Already paid out of pocket';

  @override
  String get liveScanQrPayOnline => 'Scan QR to pay online';

  @override
  String get liveShareSettlementBreakdown => 'Share Settlement & Breakdown';

  @override
  String get liveCopyText => 'Copy Text';

  @override
  String get liveCloseTableTitle => 'Close Live Table?';

  @override
  String get liveCloseTableContent =>
      'Closing locks the bill so no one can change items anymore. Everyone can still view final settlements.';

  @override
  String liveErrorClosingSession(String error) {
    return 'Error closing session: $error';
  }

  @override
  String get liveCloseSessionButton => 'Close Session';

  @override
  String get liveTableSplitTitle => 'Live Table Split';

  @override
  String get liveSessionNotFound =>
      'This live table session could not be found or has expired.';

  @override
  String get liveCloseSessionTooltip => 'Close Live Session';

  @override
  String get liveSessionClosed => 'Session Closed';

  @override
  String liveSyncActive(String name) {
    return 'Live Sync Active • You are $name';
  }

  @override
  String get liveHostModeSubtitle =>
      'Host mode • Scan receipts, add rounds, edit items & tick settlements';

  @override
  String get liveGuestModeSubtitle =>
      'Guest mode • Tap your items or add a round you paid for';

  @override
  String get liveShareCodePrompt => 'Share this code with others to join:';

  @override
  String get liveAddItem => 'Add Item';

  @override
  String liveUnassignedWarning(String amount) {
    return 'Unassigned items: $amount — tap names below each item.';
  }

  @override
  String get liveEmptyTableHint =>
      'Table is open! Add a pub round or scan a receipt whenever you are ready.';

  @override
  String liveItemReceiptPaidBy(String receiptLabel, String payer) {
    return '$receiptLabel • Paid by $payer';
  }

  @override
  String liveErrorUpdatingItem(String error) {
    return 'Error updating item: $error';
  }

  @override
  String get liveServiceChargeTip => 'Service Charge / Tip';

  @override
  String liveCustomCurrency(String symbol) {
    return 'Custom $symbol';
  }

  @override
  String get liveSettlementsTitle => 'Live Settlements';

  @override
  String liveTotalLabel(String amount) {
    return 'Total: $amount';
  }

  @override
  String get liveAllSquare =>
      'All square! Assign items above to see who owes whom.';

  @override
  String liveTransferOwes(String from, String to) {
    return '$from owes $to';
  }

  @override
  String get liveSettledTapDetails => 'Settled • Tap for details';

  @override
  String get liveTapForBreakdown => 'Tap for breakdown, QR & share';

  @override
  String liveErrorUpdatingSettlement(String error) {
    return 'Error updating settlement: $error';
  }

  @override
  String get livePaidVsShareBreakdown => 'Paid vs. Share Breakdown';

  @override
  String get liveShowPaymentQrButton => 'Show Payment QR, Summary & Share';

  @override
  String get liveSaveToSavedBills => 'Save to Saved Bills';

  @override
  String get liveUpdateSavedBill => 'Update Saved Bill';

  @override
  String get liveScanningReceipt => 'Scanning receipt...';

  @override
  String get myGroupsTitle => 'My Group Trips';

  @override
  String get myGroupsArchiveButton => 'Archive';

  @override
  String get myGroupsNewJoinButton => 'New / Join';

  @override
  String get myGroupsArchivedTitle => 'Archived Trips';

  @override
  String myGroupsRenamedSuccess(String name) {
    return 'Group renamed to \"$name\".';
  }

  @override
  String myGroupsErrorRenaming(String error) {
    return 'Error renaming group: $error';
  }

  @override
  String get myGroupsDeleteConfirmContent =>
      'This will permanently delete this closed trip and all its expenses from the archive. This action cannot be undone.';

  @override
  String get myGroupsDeletedSuccess => 'Trip deleted from archive.';

  @override
  String myGroupsErrorDeleting(String error) {
    return 'Error deleting trip: $error';
  }

  @override
  String get myGroupsErrorLoading => 'Error loading groups';

  @override
  String get myGroupsArchiveEmpty => 'Archive is empty.';

  @override
  String get myGroupsNoActiveTrips => 'No active trips.';

  @override
  String get myGroupsUnknownTrip => 'Unknown Trip';

  @override
  String myGroupsPinLabel(String pin) {
    return 'PIN: $pin';
  }

  @override
  String get myGroupsRenameTitle => 'Rename Group';

  @override
  String get myGroupsDeleteTooltip => 'Delete Group';

  @override
  String get myGroupsRenameHint => 'Enter new group name';

  @override
  String get profileUnknownUser => 'Unknown User';

  @override
  String get profileKeyNotFound => 'ERROR: Key not found';

  @override
  String get profileDbReset => 'Database Reset (Please Log Out)';

  @override
  String get profileErrorLoading => 'Error loading profile';

  @override
  String profileCopiedToClipboard(String type) {
    return '$type copied to clipboard';
  }

  @override
  String get profileDeleteAccountTitle => 'Delete Account?';

  @override
  String get profileDeleteAccountContent =>
      'This will permanently delete your user profile and remove you from all active trips. This action cannot be undone.';

  @override
  String get profileDeletePermanently => 'Delete Permanently';

  @override
  String get profileTitle => 'Profile & Settings';

  @override
  String get profileDisplayName => 'Display Name';

  @override
  String get profileRecoveryKey => 'Recovery Key';

  @override
  String get profileRecoveryKeyHint =>
      'Keep this key safe. You will need it to restore your account if you change your phone.';

  @override
  String get profileRegionCurrency => 'Region & Currency';

  @override
  String get profileBankDetails => 'Bank Details';

  @override
  String get profileBankDetailsSubtitle => 'Manage account for receiving money';

  @override
  String get profileTermsTitle => 'Terms & Disclaimer';

  @override
  String get profileTermsSubtitle => 'How QuidSplit works & payment rules';

  @override
  String get profileAboutStudioSubtitle => 'Our story, website & other apps';

  @override
  String get profileLogOut => 'Log Out';

  @override
  String get profileDeleteAccount => 'Delete Account';

  @override
  String quickSplitDefaultBillTitle(String date) {
    return 'Bill - $date';
  }

  @override
  String get quickSplitStartLiveTitle => 'Start Live Table';

  @override
  String get quickSplitGoLive => 'Go Live';

  @override
  String get quickSplitDefaultHost => 'Host';

  @override
  String get quickSplitReceiptOne => 'Receipt 1';

  @override
  String quickSplitErrorStartingLive(String error) {
    return 'Could not start live table: $error';
  }

  @override
  String get quickSplitJoinLiveTitle => 'Join Live Table';

  @override
  String get quickSplitTableCodeLabel => '6-Character Table Code';

  @override
  String get quickSplitTableCodeHint => 'e.g. X7K9P2';

  @override
  String get quickSplitScanQr => 'Scan QR';

  @override
  String get quickSplitYourNameLabel => 'Your Name';

  @override
  String get quickSplitYourNameHint => 'e.g. Aga, Mark';

  @override
  String get quickSplitEnterCodeAndName =>
      'Enter the table code and your name.';

  @override
  String get quickSplitJoinButton => 'Join';

  @override
  String get quickSplitSaveBill => 'Save Bill';

  @override
  String quickSplitSavedSuccess(String title) {
    return 'Saved \"$title\"! Track payments anytime in Saved Bills.';
  }

  @override
  String quickSplitErrorSavingBill(String error) {
    return 'Error saving bill: $error';
  }

  @override
  String get quickSplitUpdatedSuccess => 'Saved bill updated!';

  @override
  String quickSplitErrorUpdatingBill(String error) {
    return 'Error updating bill: $error';
  }

  @override
  String get quickSplitRenameSavedBill => 'Rename Saved Bill';

  @override
  String quickSplitRenamedSuccess(String title) {
    return 'Renamed to \"$title\".';
  }

  @override
  String quickSplitErrorRenamingBill(String error) {
    return 'Error renaming bill: $error';
  }

  @override
  String quickSplitErrorUpdatingPayment(String error) {
    return 'Error updating payment status: $error';
  }

  @override
  String get quickSplitStartNewBillTitle => 'Start a New Bill?';

  @override
  String get quickSplitClearBillTitle => 'Clear Current Bill?';

  @override
  String quickSplitStartNewBillContent(String title) {
    return 'This will clear the screen for a fresh bill. Your saved bill \"$title\" will stay safe in Saved Bills.';
  }

  @override
  String get quickSplitClearBillContent =>
      'This will remove all items and reset the bill.';

  @override
  String get quickSplitNewBillButton => 'New Bill';

  @override
  String get quickSplitClearButton => 'Clear';

  @override
  String get quickSplitNewReceiptScanned => 'New Receipt Scanned';

  @override
  String quickSplitFoundItemsPrompt(int count) {
    return 'Found $count item(s). Do you want to replace the current bill or add these items to it?';
  }

  @override
  String get quickSplitAddToCurrent => 'Add to Current';

  @override
  String get quickSplitReplaceBill => 'Replace Bill';

  @override
  String quickSplitScannedItemsSuccess(int count) {
    return 'Scanned $count item(s)! Tap names below each item to assign.';
  }

  @override
  String get quickSplitScanReceipt => 'Scan Receipt';

  @override
  String get quickSplitTakePhotoSubtitle => 'Use camera to scan paper receipt';

  @override
  String get quickSplitFriendNameHint => 'Friend\'s Name (e.g., Aga, Mark)';

  @override
  String quickSplitAlreadyAtTable(String name) {
    return '$name is already at the table.';
  }

  @override
  String get quickSplitItemNameHint => 'Item Name (e.g., Margherita Pizza)';

  @override
  String quickSplitShareHeadingNamed(String title, String person) {
    return 'QuidSplit ($title) — Breakdown for $person:';
  }

  @override
  String quickSplitShareHeadingDefault(String person) {
    return 'QuidSplit Bill Breakdown for $person:';
  }

  @override
  String quickSplitSplitWays(int count) {
    return ' (split $count ways)';
  }

  @override
  String quickSplitShareTipLine(String amount) {
    return '- Service Charge / Tip: $amount';
  }

  @override
  String quickSplitTotalToPay(String name, String amount) {
    return 'Total to pay $name: $amount';
  }

  @override
  String quickSplitPersonShareTitle(String person) {
    return '$person\'s Share';
  }

  @override
  String get quickSplitShareBreakdownWhatsapp =>
      'Share Breakdown (WhatsApp / SMS)';

  @override
  String get quickSplitBreakdownCopied => 'Breakdown copied!';

  @override
  String get quickSplitSavedButton => 'Saved';

  @override
  String get quickSplitStartNewBillTooltip => 'Start New Bill';

  @override
  String get quickSplitClearBillTooltip => 'Clear Bill';

  @override
  String get quickSplitSavedBillFallback => 'Saved Bill';

  @override
  String get quickSplitUnsavedEdits =>
      'Unsaved edits — tap \"Save Changes\" below';

  @override
  String get quickSplitSyncedLive =>
      'Synced with Live Table • Paid ticks update live';

  @override
  String get quickSplitSavedInHistory =>
      'Saved in history • Paid ticks sync automatically';

  @override
  String get quickSplitJoinLive => 'Join Live';

  @override
  String get quickSplitPeopleAtTable => 'People at the Table';

  @override
  String get quickSplitUnassignedTip =>
      'Tip: Always check scanned items against the receipt total — folds or glare can occasionally misread a digit.';

  @override
  String get quickSplitEmptyHint =>
      'Scan a paper receipt, add items manually, or tap Go Live to open a live table right away.';

  @override
  String get quickSplitSummaryTitle => 'Split Summary';

  @override
  String get quickSplitPaidTapBreakdown => 'Paid • Tap for breakdown';

  @override
  String get quickSplitTapQrWhatsapp => 'Tap for QR & WhatsApp breakdown';

  @override
  String get quickSplitNothingAssigned => 'Nothing assigned yet';

  @override
  String get quickSplitSaveChanges => 'Save Changes';

  @override
  String get quickSplitSupportTitle => 'Saved you some pub math?';

  @override
  String get quickSplitSupportSubtitle =>
      'Keep QuidSplit ad-free — buy the creator a pint';

  @override
  String get quickSplitScanTableQrTitle => 'Scan Table QR';

  @override
  String get quickSplitScanTableQrHint =>
      'Point your camera at the host\'s QuidSplit table QR code.';

  @override
  String get quickSplitBillNameHint => 'Bill Name (e.g., Nando\'s, Pub Night)';

  @override
  String get savedBillsDeleteConfirmContent =>
      'This will permanently remove this saved bill from your history. This action cannot be undone.';

  @override
  String get savedBillsDeletedSuccess => 'Saved bill deleted.';

  @override
  String savedBillsErrorDeleting(String error) {
    return 'Error deleting bill: $error';
  }

  @override
  String get savedBillsNoFriendsAssigned => 'No friends assigned';

  @override
  String savedBillsAllSettled(int paid, int total) {
    return 'All Settled ($paid/$total)';
  }

  @override
  String get savedBillsTitle => 'Saved Bills';

  @override
  String savedBillsErrorLoading(String error) {
    return 'Error loading saved bills: $error';
  }

  @override
  String get savedBillsEmptyTitle => 'No saved bills yet.';

  @override
  String get savedBillsEmptySubtitle =>
      'Split a receipt and tap \"Save Bill\" to keep track of who paid you back.';

  @override
  String savedBillsMeta(String date, int items, int people) {
    return '$date • $items item(s) • $people people';
  }

  @override
  String get savedBillsDeleteTooltip => 'Delete Saved Bill';

  @override
  String get supportTipCoffeeTitle => 'Buy a Coffee';

  @override
  String get supportTipCoffeeSubtitle => 'Fuel a late-night coding session';

  @override
  String get supportTipPintTitle => 'Buy a UK Pint';

  @override
  String get supportTipPintSubtitle => 'Cheers from PaG Studio!';

  @override
  String get supportTipMealTitle => 'Treat to a Meal';

  @override
  String get supportTipMealSubtitle => 'Keep servers & updates running strong';

  @override
  String get supportPurchaseError => 'Purchase could not be completed.';

  @override
  String get supportStoreNotReady =>
      'Store tips are currently being set up. Thank you for wanting to support us!';

  @override
  String get supportCheckoutError => 'Unable to start checkout right now.';

  @override
  String get supportThankYouTitle => 'Thank You!';

  @override
  String get supportThankYouMessage =>
      'Your support means the world to an independent developer and helps keep QuidSplit completely free and ad-free for everyone.';

  @override
  String get supportYouAreWelcome => 'You are welcome!';

  @override
  String get supportTitle => 'Support QuidSplit';

  @override
  String get supportNoAdsTitle => 'No Ads. No Subscriptions.';

  @override
  String get supportParagraph1 =>
      'QuidSplit is built by an independent developer with a simple promise: no intrusive ads, no mandatory accounts, and no paywalls when you are just trying to split a bill with friends.';

  @override
  String get supportParagraph2 =>
      'We are able to keep the app completely ad-free thanks to voluntary tips from users like you. If QuidSplit saved you time today, you can treat the creator to a coffee, a pint, or a meal below.';

  @override
  String get supportChooseTip => 'Choose a Tip';

  @override
  String get supportDisclaimer =>
      'This is a 100% optional one-time tip processed securely via your app store account. It does not unlock extra features or start a subscription.';

  @override
  String termsErrorSaving(String error) {
    return 'Error saving acceptance: $error';
  }

  @override
  String get termsCardDisclaimerTitle => 'Terms of Use & Disclaimer';

  @override
  String get termsCardDisclaimerBody =>
      'QuidSplit (by PaG Studio) is strictly a bill-splitting calculator and QR/link generator. We are not a bank or a payment institution, and we never hold, receive, or process your funds directly.';

  @override
  String get termsCard1Title => '1. Quick Bill Split (OCR & Itemised)';

  @override
  String get termsCard1Body =>
      'Scan paper receipts or enter items manually, assign dishes and drinks to people at the table, and calculate proportional service charges or tips. Text recognition runs locally on your device, and final reimbursements take place outside QuidSplit via your own banking app or payment link.';

  @override
  String get termsCard2Title => '2. Free Bank Transfer (QR / Link)';

  @override
  String get termsCard2Body =>
      'QuidSplit generates a QR code or payment link for direct transfers with no amount or usage limits. To use this feature, you need an account with Revolut, Monzo, Starling Bank, or PayPal, as those providers execute the actual transfer outside our app.';

  @override
  String get termsCard3Title => '3. Group Trips & Bank Details';

  @override
  String get termsCard3Body =>
      'Group Trips tracks shared expenses and calculates who owes whom. Final settlements take place outside QuidSplit—either via Revolut, Monzo, Starling Bank, or PayPal, or by making a standard bank transfer in your own banking app. To make standard bank transfers easier, the app may display the recipient\'s Sort Code and Account Number (only if they choose to save them in their profile).';

  @override
  String termsVersionFooter(String version) {
    return 'Terms Version $version • PaG Studio • Made in the UK 🇬🇧';
  }

  @override
  String get termsHeaderReadOnlySubtitle => 'HOW QUIDSPLIT WORKS';

  @override
  String get termsHeaderAcceptSubtitle => 'PLEASE READ & ACCEPT TO CONTINUE';

  @override
  String get termsCheckboxLabel =>
      'I understand how QuidSplit works and accept the Terms & Disclaimer above.';

  @override
  String get termsAcceptContinueButton => 'Accept & Continue';

  @override
  String get welcomeEnterDisplayName => 'Please enter your display name.';

  @override
  String get welcomeEnterRecoveryKey => 'Please enter your Recovery Key.';

  @override
  String get welcomeRestoreAccountTitle => 'Restore Account';

  @override
  String get welcomeTitle => 'Welcome';

  @override
  String get welcomeRestoreSubtitle => 'Paste your 16-character recovery key.';

  @override
  String get welcomeSubtitle => 'How should your friends call you?';

  @override
  String get welcomeDisplayNameHint => 'Display Name (e.g. Paul)';

  @override
  String get welcomeRestoreButton => 'Restore';

  @override
  String get welcomeCreateNewAccount =>
      'I don\'t have a key. Create new account.';

  @override
  String get welcomeRestoreViaKey => 'Already have an account? Restore via Key';

  @override
  String get supportBannerDefaultTitle => 'Enjoying QuidSplit ad-free?';

  @override
  String get supportBannerDefaultSubtitle =>
      'Buy the indie creator a coffee or a pint';

  @override
  String get profileLanguageTitle => 'Language';

  @override
  String get profileSelectLanguageTitle => 'Select Language';
}
