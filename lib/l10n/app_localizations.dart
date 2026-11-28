import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'QuidSplit'**
  String get appTitle;

  /// No description provided for @aboutStudioTitle.
  ///
  /// In en, this message translates to:
  /// **'About PaG Studio'**
  String get aboutStudioTitle;

  /// No description provided for @aboutCouldNotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Could not open link'**
  String get aboutCouldNotOpenLink;

  /// No description provided for @aboutViewOnAppStore.
  ///
  /// In en, this message translates to:
  /// **'View on App Store'**
  String get aboutViewOnAppStore;

  /// No description provided for @aboutGetItOnGooglePlay.
  ///
  /// In en, this message translates to:
  /// **'Get it on Google Play'**
  String get aboutGetItOnGooglePlay;

  /// No description provided for @aboutStudioSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Independent Mobile & Web Studio · UK'**
  String get aboutStudioSubtitle;

  /// No description provided for @aboutStudioDescription.
  ///
  /// In en, this message translates to:
  /// **'PaG Studio builds practical, privacy-first apps designed to simplify everyday life. No clutter, no unnecessary sign-ups — just reliable tools crafted with care.'**
  String get aboutStudioDescription;

  /// No description provided for @aboutVisitWebsite.
  ///
  /// In en, this message translates to:
  /// **'Visit pagstudio.app'**
  String get aboutVisitWebsite;

  /// No description provided for @aboutOurOtherApps.
  ///
  /// In en, this message translates to:
  /// **'Our Other Apps'**
  String get aboutOurOtherApps;

  /// No description provided for @aboutVintageOrganizerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Classic Personal Organizer & Notes'**
  String get aboutVintageOrganizerSubtitle;

  /// No description provided for @aboutVintageOrganizerDescription.
  ///
  /// In en, this message translates to:
  /// **'A timeless digital organizer combining an address book, calendar, and a rich notebook with OCR scanning and shopping lists — built with classic craftsmanship.'**
  String get aboutVintageOrganizerDescription;

  /// No description provided for @aboutPantryMasterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Pantry, Shopping & Ingredient Scanner'**
  String get aboutPantryMasterSubtitle;

  /// No description provided for @aboutPantryMasterDescription.
  ///
  /// In en, this message translates to:
  /// **'Track household groceries, share real-time family shopping lists, and scan product barcodes or ingredient labels for instant health and safety insights.'**
  String get aboutPantryMasterDescription;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Bill History'**
  String get historyTitle;

  /// No description provided for @historyLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'Please log in to view your history.'**
  String get historyLoginRequired;

  /// No description provided for @historyFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get historyFilterAll;

  /// No description provided for @historyFilterQuickSplit.
  ///
  /// In en, this message translates to:
  /// **'Quick Split'**
  String get historyFilterQuickSplit;

  /// No description provided for @historyFilterGroupTrips.
  ///
  /// In en, this message translates to:
  /// **'Group Trips'**
  String get historyFilterGroupTrips;

  /// No description provided for @historyFilterTransfers.
  ///
  /// In en, this message translates to:
  /// **'Transfers'**
  String get historyFilterTransfers;

  /// No description provided for @historyAllPaid.
  ///
  /// In en, this message translates to:
  /// **'All paid ({paid}/{total})'**
  String historyAllPaid(int paid, int total);

  /// No description provided for @historyPartialPaid.
  ///
  /// In en, this message translates to:
  /// **'{paid}/{total} paid • {amount} left'**
  String historyPartialPaid(int paid, int total, String amount);

  /// No description provided for @historyQuickBillSplitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Bill Split • {date}'**
  String historyQuickBillSplitSubtitle(String date);

  /// No description provided for @historyDefaultGroupTrip.
  ///
  /// In en, this message translates to:
  /// **'Group Trip'**
  String get historyDefaultGroupTrip;

  /// No description provided for @historyOpenTrip.
  ///
  /// In en, this message translates to:
  /// **'Open trip'**
  String get historyOpenTrip;

  /// No description provided for @historySettled.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get historySettled;

  /// No description provided for @historyPendingCount.
  ///
  /// In en, this message translates to:
  /// **'{count} pending'**
  String historyPendingCount(int count);

  /// No description provided for @historyGroupTripsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Group Trips • {date}'**
  String historyGroupTripsSubtitle(String date);

  /// No description provided for @historyProviderQrTransfer.
  ///
  /// In en, this message translates to:
  /// **'{provider} QR Transfer'**
  String historyProviderQrTransfer(String provider);

  /// No description provided for @historyDirectQrTransfer.
  ///
  /// In en, this message translates to:
  /// **'Direct QR Transfer'**
  String get historyDirectQrTransfer;

  /// No description provided for @historyFreeBankTransferSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Free Bank Transfer • {date}'**
  String historyFreeBankTransferSubtitle(String date);

  /// No description provided for @historyQrGenerated.
  ///
  /// In en, this message translates to:
  /// **'QR Generated'**
  String get historyQrGenerated;

  /// No description provided for @historyDeleteGroupConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete the settled group \"{title}\" and its expenses from history and archive. This action cannot be undone.'**
  String historyDeleteGroupConfirm(String title);

  /// No description provided for @historyDeleteQuickSplitConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{title}\" from your saved bills and history?'**
  String historyDeleteQuickSplitConfirm(String title);

  /// No description provided for @historyDeleteTransferConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{title}\" from your transfer history?'**
  String historyDeleteTransferConfirm(String title);

  /// No description provided for @historyDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{title}\"?'**
  String historyDeleteTitle(String title);

  /// No description provided for @historyEntryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Entry deleted from history.'**
  String get historyEntryDeleted;

  /// No description provided for @historyErrorDeleting.
  ///
  /// In en, this message translates to:
  /// **'Error deleting entry: {error}'**
  String historyErrorDeleting(String error);

  /// No description provided for @historyEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet.'**
  String get historyEmptyTitle;

  /// No description provided for @historyEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Saved quick bills, group trips, and QR transfers will all show up here.'**
  String get historyEmptySubtitle;

  /// No description provided for @historyDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Entry'**
  String get historyDeleteTooltip;

  /// No description provided for @lockSecuredConnection.
  ///
  /// In en, this message translates to:
  /// **'Secured connection'**
  String get lockSecuredConnection;

  /// No description provided for @lockAuthenticating.
  ///
  /// In en, this message translates to:
  /// **'Authenticating...'**
  String get lockAuthenticating;

  /// No description provided for @lockLocalizedReason.
  ///
  /// In en, this message translates to:
  /// **'Please authenticate to access QuidSplit'**
  String get lockLocalizedReason;

  /// No description provided for @lockAuthError.
  ///
  /// In en, this message translates to:
  /// **'Authentication error. Try again.'**
  String get lockAuthError;

  /// No description provided for @lockAuthFailed.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed. Try again.'**
  String get lockAuthFailed;

  /// No description provided for @lockTitle.
  ///
  /// In en, this message translates to:
  /// **'QuidSplit Locked'**
  String get lockTitle;

  /// No description provided for @lockUnlockButton.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get lockUnlockButton;

  /// No description provided for @commonRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get commonRemove;

  /// No description provided for @commonError.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String commonError(String error);

  /// No description provided for @bankTitle.
  ///
  /// In en, this message translates to:
  /// **'Bank Details ({regionCode})'**
  String bankTitle(String regionCode);

  /// No description provided for @bankSafeTitle.
  ///
  /// In en, this message translates to:
  /// **'100% Safe & Secure'**
  String get bankSafeTitle;

  /// No description provided for @bankSafeDescription.
  ///
  /// In en, this message translates to:
  /// **'QuidSplit never touches your money. Your details are only shown to members of your groups so they can copy your transfer details or scan your payment QR code.'**
  String get bankSafeDescription;

  /// No description provided for @bankYourDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Receiving Details ({flag} {regionCode})'**
  String bankYourDetailsTitle(String flag, String regionCode);

  /// No description provided for @bankEditButton.
  ///
  /// In en, this message translates to:
  /// **'Edit / Add Payment Link'**
  String get bankEditButton;

  /// No description provided for @bankRemoveButton.
  ///
  /// In en, this message translates to:
  /// **'Remove Payment Details'**
  String get bankRemoveButton;

  /// No description provided for @bankInstantLinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Instant Payment Link for QR (Optional)'**
  String get bankInstantLinkTitle;

  /// No description provided for @bankInstantLinkSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your provider and paste your payment link to generate a scannable QR code.'**
  String get bankInstantLinkSubtitle;

  /// No description provided for @bankProviderLinkLabel.
  ///
  /// In en, this message translates to:
  /// **'{provider} Payment Link'**
  String bankProviderLinkLabel(String provider);

  /// No description provided for @bankSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Securely Save Details'**
  String get bankSaveButton;

  /// No description provided for @bankInvalidProviderLink.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid {provider} link.'**
  String bankInvalidProviderLink(String provider);

  /// No description provided for @bankEnterUkOrLink.
  ///
  /// In en, this message translates to:
  /// **'Enter your UK bank details or a payment link to save.'**
  String get bankEnterUkOrLink;

  /// No description provided for @bankSortCodeLengthError.
  ///
  /// In en, this message translates to:
  /// **'Sort code must be 6 digits.'**
  String get bankSortCodeLengthError;

  /// No description provided for @bankAccountNumberLengthError.
  ///
  /// In en, this message translates to:
  /// **'Account number must be 8 digits.'**
  String get bankAccountNumberLengthError;

  /// No description provided for @bankEnterPlOrLink.
  ///
  /// In en, this message translates to:
  /// **'Enter your BLIK phone number, account number or payment link.'**
  String get bankEnterPlOrLink;

  /// No description provided for @bankBlikLengthError.
  ///
  /// In en, this message translates to:
  /// **'BLIK phone number must be 9 digits (e.g. 600123456).'**
  String get bankBlikLengthError;

  /// No description provided for @bankNrbLengthError.
  ///
  /// In en, this message translates to:
  /// **'Polish account number (NRB) must be 26 digits.'**
  String get bankNrbLengthError;

  /// No description provided for @bankEnterEuOrLink.
  ///
  /// In en, this message translates to:
  /// **'Enter your IBAN or a payment link to save.'**
  String get bankEnterEuOrLink;

  /// No description provided for @bankIbanInvalidError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid IBAN (e.g. DE89370400440532013000).'**
  String get bankIbanInvalidError;

  /// No description provided for @bankDetailsSaved.
  ///
  /// In en, this message translates to:
  /// **'Payment details securely saved.'**
  String get bankDetailsSaved;

  /// No description provided for @bankErrorSaving.
  ///
  /// In en, this message translates to:
  /// **'Error saving: {error}'**
  String bankErrorSaving(String error);

  /// No description provided for @bankRemoveDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Payment Details?'**
  String get bankRemoveDialogTitle;

  /// No description provided for @bankRemoveDialogContent.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete your receiving bank details and payment link for this region from the database. You can add them again at any time.'**
  String get bankRemoveDialogContent;

  /// No description provided for @bankDetailsRemoved.
  ///
  /// In en, this message translates to:
  /// **'Payment details removed.'**
  String get bankDetailsRemoved;

  /// No description provided for @bankSummarySortCode.
  ///
  /// In en, this message translates to:
  /// **'SORT CODE'**
  String get bankSummarySortCode;

  /// No description provided for @bankSummaryAccountNumber.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT NUMBER'**
  String get bankSummaryAccountNumber;

  /// No description provided for @bankSummaryBlikPhone.
  ///
  /// In en, this message translates to:
  /// **'BLIK PHONE NUMBER'**
  String get bankSummaryBlikPhone;

  /// No description provided for @bankSummaryNrb.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT NUMBER (NRB)'**
  String get bankSummaryNrb;

  /// No description provided for @bankSummaryAccountHolder.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT HOLDER'**
  String get bankSummaryAccountHolder;

  /// No description provided for @bankSummaryIban.
  ///
  /// In en, this message translates to:
  /// **'IBAN (SEPA)'**
  String get bankSummaryIban;

  /// No description provided for @bankSummaryProviderLink.
  ///
  /// In en, this message translates to:
  /// **'{provider} PAYMENT LINK (QR)'**
  String bankSummaryProviderLink(String provider);

  /// No description provided for @bankPlSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'BLIK & Polish Bank Transfer'**
  String get bankPlSectionTitle;

  /// No description provided for @bankBlikPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone Number for BLIK'**
  String get bankBlikPhoneLabel;

  /// No description provided for @bankNrbLabel.
  ///
  /// In en, this message translates to:
  /// **'Bank Account Number NRB (Optional)'**
  String get bankNrbLabel;

  /// No description provided for @bankNrbHint.
  ///
  /// In en, this message translates to:
  /// **'26 digits'**
  String get bankNrbHint;

  /// No description provided for @bankEuSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'SEPA Bank Transfer (IBAN)'**
  String get bankEuSectionTitle;

  /// No description provided for @bankAccountHolderLabel.
  ///
  /// In en, this message translates to:
  /// **'Account Holder Name'**
  String get bankAccountHolderLabel;

  /// No description provided for @bankAccountHolderHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Jan Kowalski'**
  String get bankAccountHolderHint;

  /// No description provided for @bankIbanLabel.
  ///
  /// In en, this message translates to:
  /// **'IBAN'**
  String get bankIbanLabel;

  /// No description provided for @bankUkSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'UK Bank Transfer (Optional)'**
  String get bankUkSectionTitle;

  /// No description provided for @bankSortCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort Code'**
  String get bankSortCodeLabel;

  /// No description provided for @bankAccountNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Account Number'**
  String get bankAccountNumberLabel;

  /// No description provided for @transferSessionRestart.
  ///
  /// In en, this message translates to:
  /// **'User session not found. Please restart the app.'**
  String get transferSessionRestart;

  /// No description provided for @transferDbError.
  ///
  /// In en, this message translates to:
  /// **'Database connection error: {error}'**
  String transferDbError(String error);

  /// No description provided for @transferSessionNotFound.
  ///
  /// In en, this message translates to:
  /// **'User session not found.'**
  String get transferSessionNotFound;

  /// No description provided for @transferNoPaymentDetails.
  ///
  /// In en, this message translates to:
  /// **'No payment details found. Add your payment link, BLIK phone or IBAN in Profile & Settings -> Bank Details.'**
  String get transferNoPaymentDetails;

  /// No description provided for @transferEnterAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter an amount.'**
  String get transferEnterAmount;

  /// No description provided for @transferEnterValidAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount.'**
  String get transferEnterValidAmount;

  /// No description provided for @transferNoDetailsSet.
  ///
  /// In en, this message translates to:
  /// **'No payment details set'**
  String get transferNoDetailsSet;

  /// No description provided for @transferActiveLinkProvider.
  ///
  /// In en, this message translates to:
  /// **'Active link: {provider}'**
  String transferActiveLinkProvider(String provider);

  /// No description provided for @transferActivePaymentLink.
  ///
  /// In en, this message translates to:
  /// **'Active payment link'**
  String get transferActivePaymentLink;

  /// No description provided for @transferActiveSepaIban.
  ///
  /// In en, this message translates to:
  /// **'Active SEPA IBAN (EPC QR)'**
  String get transferActiveSepaIban;

  /// No description provided for @transferActiveBlik.
  ///
  /// In en, this message translates to:
  /// **'Active BLIK: {phone}'**
  String transferActiveBlik(String phone);

  /// No description provided for @transferTitle.
  ///
  /// In en, this message translates to:
  /// **'Friend Transfer ({regionCode})'**
  String transferTitle(String regionCode);

  /// No description provided for @transferHistoryButton.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get transferHistoryButton;

  /// No description provided for @transferHeading.
  ///
  /// In en, this message translates to:
  /// **'Free Bank Transfer'**
  String get transferHeading;

  /// No description provided for @transferSubheading.
  ///
  /// In en, this message translates to:
  /// **'Direct transfer via your saved payment details. No limits, no fees.'**
  String get transferSubheading;

  /// No description provided for @transferUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get transferUnlimited;

  /// No description provided for @transferAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount ({symbol})'**
  String transferAmountLabel(String symbol);

  /// No description provided for @transferGenerateQrButton.
  ///
  /// In en, this message translates to:
  /// **'Generate Free QR Code'**
  String get transferGenerateQrButton;

  /// No description provided for @transferScanSepaQr.
  ///
  /// In en, this message translates to:
  /// **'Scan with EU Banking App (SEPA QR)'**
  String get transferScanSepaQr;

  /// No description provided for @transferScanCamera.
  ///
  /// In en, this message translates to:
  /// **'Scan with Phone Camera'**
  String get transferScanCamera;

  /// No description provided for @transferBlikPhoneTitle.
  ///
  /// In en, this message translates to:
  /// **'BLIK na telefon'**
  String get transferBlikPhoneTitle;

  /// No description provided for @transferBlikCopied.
  ///
  /// In en, this message translates to:
  /// **'BLIK phone number copied!'**
  String get transferBlikCopied;

  /// No description provided for @transferCopyPhone.
  ///
  /// In en, this message translates to:
  /// **'Copy Phone'**
  String get transferCopyPhone;

  /// No description provided for @transferAmountCopied.
  ///
  /// In en, this message translates to:
  /// **'Amount copied!'**
  String get transferAmountCopied;

  /// No description provided for @transferCopyAmount.
  ///
  /// In en, this message translates to:
  /// **'Copy Amount'**
  String get transferCopyAmount;

  /// No description provided for @transferZeroCommission.
  ///
  /// In en, this message translates to:
  /// **'0% Commission. Instant Transfer.'**
  String get transferZeroCommission;

  /// No description provided for @transferCurrencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency: {currency}'**
  String transferCurrencyLabel(String currency);

  /// No description provided for @transferDoneReset.
  ///
  /// In en, this message translates to:
  /// **'Done / Reset'**
  String get transferDoneReset;

  /// No description provided for @transferDeleteDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete transfer?'**
  String get transferDeleteDialogTitle;

  /// No description provided for @transferDeleteDialogContent.
  ///
  /// In en, this message translates to:
  /// **'Remove this QR transfer entry from your history?'**
  String get transferDeleteDialogContent;

  /// No description provided for @transferHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer History'**
  String get transferHistoryTitle;

  /// No description provided for @transferHistoryLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'Please log in to view transfer history.'**
  String get transferHistoryLoginRequired;

  /// No description provided for @transferHistoryLoadError.
  ///
  /// In en, this message translates to:
  /// **'Error loading transfers.'**
  String get transferHistoryLoadError;

  /// No description provided for @transferHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No QR transfers yet.'**
  String get transferHistoryEmpty;

  /// No description provided for @transferDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Transfer'**
  String get transferDeleteTooltip;

  /// No description provided for @commonUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get commonUnknown;

  /// No description provided for @commonAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get commonShare;

  /// No description provided for @groupCurrencyGbp.
  ///
  /// In en, this message translates to:
  /// **'British Pound (£)'**
  String get groupCurrencyGbp;

  /// No description provided for @groupCurrencyPln.
  ///
  /// In en, this message translates to:
  /// **'Polski Złoty (zł)'**
  String get groupCurrencyPln;

  /// No description provided for @groupCurrencyEur.
  ///
  /// In en, this message translates to:
  /// **'Euro (€)'**
  String get groupCurrencyEur;

  /// No description provided for @groupTripCurrency.
  ///
  /// In en, this message translates to:
  /// **'Trip Currency'**
  String get groupTripCurrency;

  /// No description provided for @groupErrorUpdatingCurrency.
  ///
  /// In en, this message translates to:
  /// **'Error updating currency: {error}'**
  String groupErrorUpdatingCurrency(String error);

  /// No description provided for @groupPersonAdded.
  ///
  /// In en, this message translates to:
  /// **'{name} added to the group!'**
  String groupPersonAdded(String name);

  /// No description provided for @groupErrorAddingPerson.
  ///
  /// In en, this message translates to:
  /// **'Error adding person: {error}'**
  String groupErrorAddingPerson(String error);

  /// No description provided for @groupAddPerson.
  ///
  /// In en, this message translates to:
  /// **'Add Person'**
  String get groupAddPerson;

  /// No description provided for @groupAddPersonHint.
  ///
  /// In en, this message translates to:
  /// **'Add someone who doesn\'t have the app. You can assign expenses to them later.'**
  String get groupAddPersonHint;

  /// No description provided for @groupFriendNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Friend\'s Name (e.g., Aga)'**
  String get groupFriendNameLabel;

  /// No description provided for @groupAddNewExpense.
  ///
  /// In en, this message translates to:
  /// **'Add New Expense'**
  String get groupAddNewExpense;

  /// No description provided for @groupExpenseWhatForHint.
  ///
  /// In en, this message translates to:
  /// **'What for? (e.g., Pizza, Taxi)'**
  String get groupExpenseWhatForHint;

  /// No description provided for @groupWhoPaid.
  ///
  /// In en, this message translates to:
  /// **'Who paid?'**
  String get groupWhoPaid;

  /// No description provided for @groupErrorAddingExpense.
  ///
  /// In en, this message translates to:
  /// **'Error adding expense: {error}'**
  String groupErrorAddingExpense(String error);

  /// No description provided for @groupEditDeleteExpense.
  ///
  /// In en, this message translates to:
  /// **'Edit / Delete Expense'**
  String get groupEditDeleteExpense;

  /// No description provided for @groupExpenseWhatFor.
  ///
  /// In en, this message translates to:
  /// **'What for?'**
  String get groupExpenseWhatFor;

  /// No description provided for @groupExpenseDeleted.
  ///
  /// In en, this message translates to:
  /// **'Expense deleted successfully'**
  String get groupExpenseDeleted;

  /// No description provided for @groupErrorDeletingExpense.
  ///
  /// In en, this message translates to:
  /// **'Error deleting expense: {error}'**
  String groupErrorDeletingExpense(String error);

  /// No description provided for @groupExpenseUpdated.
  ///
  /// In en, this message translates to:
  /// **'Expense updated successfully'**
  String get groupExpenseUpdated;

  /// No description provided for @groupErrorUpdatingExpense.
  ///
  /// In en, this message translates to:
  /// **'Error updating expense: {error}'**
  String groupErrorUpdatingExpense(String error);

  /// No description provided for @groupSettledSuccess.
  ///
  /// In en, this message translates to:
  /// **'Group settled successfully!'**
  String get groupSettledSuccess;

  /// No description provided for @groupErrorSettling.
  ///
  /// In en, this message translates to:
  /// **'Error settling group: {error}'**
  String groupErrorSettling(String error);

  /// No description provided for @groupUserNoAccount.
  ///
  /// In en, this message translates to:
  /// **'This user does not have an account.'**
  String get groupUserNoAccount;

  /// No description provided for @groupNoBankDetails.
  ///
  /// In en, this message translates to:
  /// **'No bank details saved for {name}.'**
  String groupNoBankDetails(String name);

  /// No description provided for @groupShareSettlementHeader.
  ///
  /// In en, this message translates to:
  /// **'QuidSplit settlement: {amount} to {name}.'**
  String groupShareSettlementHeader(String amount, String name);

  /// No description provided for @groupSharePayOnline.
  ///
  /// In en, this message translates to:
  /// **'Pay online: {link}'**
  String groupSharePayOnline(String link);

  /// No description provided for @groupShareBlik.
  ///
  /// In en, this message translates to:
  /// **'BLIK na telefon: {phone}'**
  String groupShareBlik(String phone);

  /// No description provided for @groupShareNrb.
  ///
  /// In en, this message translates to:
  /// **'NRB: {nrb}'**
  String groupShareNrb(String nrb);

  /// No description provided for @groupShareRecipient.
  ///
  /// In en, this message translates to:
  /// **'Recipient: {name}'**
  String groupShareRecipient(String name);

  /// No description provided for @groupShareIban.
  ///
  /// In en, this message translates to:
  /// **'IBAN: {iban}'**
  String groupShareIban(String iban);

  /// No description provided for @groupShareSortCode.
  ///
  /// In en, this message translates to:
  /// **'Sort Code: {sortCode}'**
  String groupShareSortCode(String sortCode);

  /// No description provided for @groupShareAccount.
  ///
  /// In en, this message translates to:
  /// **'Account: {account}'**
  String groupShareAccount(String account);

  /// No description provided for @groupPayUser.
  ///
  /// In en, this message translates to:
  /// **'Pay {name}'**
  String groupPayUser(String name);

  /// No description provided for @groupBlikHeading.
  ///
  /// In en, this message translates to:
  /// **'BLIK NA TELEFON'**
  String get groupBlikHeading;

  /// No description provided for @groupBlikPhoneCopied.
  ///
  /// In en, this message translates to:
  /// **'BLIK phone copied!'**
  String get groupBlikPhoneCopied;

  /// No description provided for @groupNrbCopied.
  ///
  /// In en, this message translates to:
  /// **'NRB copied!'**
  String get groupNrbCopied;

  /// No description provided for @groupSepaEpcQrCode.
  ///
  /// In en, this message translates to:
  /// **'SEPA EPC QR Code'**
  String get groupSepaEpcQrCode;

  /// No description provided for @groupIbanCopied.
  ///
  /// In en, this message translates to:
  /// **'IBAN copied!'**
  String get groupIbanCopied;

  /// No description provided for @groupCopySortCode.
  ///
  /// In en, this message translates to:
  /// **'Copy Sort Code'**
  String get groupCopySortCode;

  /// No description provided for @groupSortCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Sort Code copied!'**
  String get groupSortCodeCopied;

  /// No description provided for @groupCopyAccountNumber.
  ///
  /// In en, this message translates to:
  /// **'Copy Account Number'**
  String get groupCopyAccountNumber;

  /// No description provided for @groupAccountNumberCopied.
  ///
  /// In en, this message translates to:
  /// **'Account Number copied!'**
  String get groupAccountNumberCopied;

  /// No description provided for @groupCopyForWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Copy for WhatsApp / SMS'**
  String get groupCopyForWhatsapp;

  /// No description provided for @groupPaymentMessageCopied.
  ///
  /// In en, this message translates to:
  /// **'Payment message copied! Paste it into WhatsApp or SMS.'**
  String get groupPaymentMessageCopied;

  /// No description provided for @groupSummaryHeadingName.
  ///
  /// In en, this message translates to:
  /// **'QuidSplit — {tripName}'**
  String groupSummaryHeadingName(String tripName);

  /// No description provided for @groupSummaryHeadingPin.
  ///
  /// In en, this message translates to:
  /// **'QuidSplit — Trip Summary (PIN: {pin})'**
  String groupSummaryHeadingPin(String pin);

  /// No description provided for @groupSummaryTotalSpent.
  ///
  /// In en, this message translates to:
  /// **'Total spent: {amount} ({people})'**
  String groupSummaryTotalSpent(String amount, String people);

  /// No description provided for @groupSummaryPerPerson.
  ///
  /// In en, this message translates to:
  /// **'Share per person: {amount}'**
  String groupSummaryPerPerson(String amount);

  /// No description provided for @groupSummaryWhoPaid.
  ///
  /// In en, this message translates to:
  /// **'Who paid:'**
  String get groupSummaryWhoPaid;

  /// No description provided for @groupSummaryFinalSettlement.
  ///
  /// In en, this message translates to:
  /// **'Final Settlement:'**
  String get groupSummaryFinalSettlement;

  /// No description provided for @groupSummaryEveryoneEven.
  ///
  /// In en, this message translates to:
  /// **'Everyone is even — no transfers needed!'**
  String get groupSummaryEveryoneEven;

  /// No description provided for @groupSummaryPaidSuffix.
  ///
  /// In en, this message translates to:
  /// **' (Paid)'**
  String get groupSummaryPaidSuffix;

  /// No description provided for @groupErrorSharingSummary.
  ///
  /// In en, this message translates to:
  /// **'Error sharing summary: {error}'**
  String groupErrorSharingSummary(String error);

  /// No description provided for @groupTotalSpentLabel.
  ///
  /// In en, this message translates to:
  /// **'TOTAL SPENT'**
  String get groupTotalSpentLabel;

  /// No description provided for @groupExpenseCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 expense} other{{count} expenses}}'**
  String groupExpenseCount(int count);

  /// No description provided for @groupPerPersonLabel.
  ///
  /// In en, this message translates to:
  /// **'PER PERSON'**
  String get groupPerPersonLabel;

  /// No description provided for @groupPersonCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 person} other{{count} people}}'**
  String groupPersonCount(int count);

  /// No description provided for @groupWhoPaidWhat.
  ///
  /// In en, this message translates to:
  /// **'Who paid what'**
  String get groupWhoPaidWhat;

  /// No description provided for @groupFinalSettlement.
  ///
  /// In en, this message translates to:
  /// **'Final Settlement'**
  String get groupFinalSettlement;

  /// No description provided for @groupSettledEven.
  ///
  /// In en, this message translates to:
  /// **'Group settled! Everyone is even.'**
  String get groupSettledEven;

  /// No description provided for @groupMustPay.
  ///
  /// In en, this message translates to:
  /// **'{fromName} must pay {toName}'**
  String groupMustPay(String fromName, String toName);

  /// No description provided for @groupPaymentDetailsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Payment Details'**
  String get groupPaymentDetailsTooltip;

  /// No description provided for @groupAddExpense.
  ///
  /// In en, this message translates to:
  /// **'Add Expense'**
  String get groupAddExpense;

  /// No description provided for @groupSettleUpButton.
  ///
  /// In en, this message translates to:
  /// **'Settle Up Group'**
  String get groupSettleUpButton;

  /// No description provided for @groupOnlyAdminCanSettle.
  ///
  /// In en, this message translates to:
  /// **'Only the group admin ({adminName}) can settle up and close this trip.'**
  String groupOnlyAdminCanSettle(String adminName);

  /// No description provided for @groupDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Group Dashboard'**
  String get groupDashboardTitle;

  /// No description provided for @groupErrorLoadingData.
  ///
  /// In en, this message translates to:
  /// **'Error loading group data.'**
  String get groupErrorLoadingData;

  /// No description provided for @groupNotFound.
  ///
  /// In en, this message translates to:
  /// **'Group not found.'**
  String get groupNotFound;

  /// No description provided for @groupPinLabel.
  ///
  /// In en, this message translates to:
  /// **'Group PIN'**
  String get groupPinLabel;

  /// No description provided for @groupAdminBadge.
  ///
  /// In en, this message translates to:
  /// **'Admin: {adminName} • {currencyCode}'**
  String groupAdminBadge(String adminName, String currencyCode);

  /// No description provided for @groupSettledClosedBadge.
  ///
  /// In en, this message translates to:
  /// **'SETTLED & CLOSED'**
  String get groupSettledClosedBadge;

  /// No description provided for @groupErrorLoadingExpenses.
  ///
  /// In en, this message translates to:
  /// **'Error loading expenses.'**
  String get groupErrorLoadingExpenses;

  /// No description provided for @groupNoExpensesYet.
  ///
  /// In en, this message translates to:
  /// **'No expenses yet. Add the first one!'**
  String get groupNoExpensesYet;

  /// No description provided for @groupCannotEditSettled.
  ///
  /// In en, this message translates to:
  /// **'Cannot edit expenses in a settled group.'**
  String get groupCannotEditSettled;

  /// No description provided for @groupPaidByTapToEdit.
  ///
  /// In en, this message translates to:
  /// **'Paid by: {name} (Tap to edit)'**
  String groupPaidByTapToEdit(String name);

  /// No description provided for @groupPaidBy.
  ///
  /// In en, this message translates to:
  /// **'Paid by: {name}'**
  String groupPaidBy(String name);

  /// No description provided for @gatewayEnterGroupName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name for your group.'**
  String get gatewayEnterGroupName;

  /// No description provided for @gatewayGroupCreated.
  ///
  /// In en, this message translates to:
  /// **'Group \"{groupName}\" created successfully!'**
  String gatewayGroupCreated(String groupName);

  /// No description provided for @gatewayPinLengthError.
  ///
  /// In en, this message translates to:
  /// **'PIN must be exactly 6 characters.'**
  String get gatewayPinLengthError;

  /// No description provided for @gatewayJoinedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Joined group successfully!'**
  String get gatewayJoinedSuccess;

  /// No description provided for @gatewayTitle.
  ///
  /// In en, this message translates to:
  /// **'Group Setup'**
  String get gatewayTitle;

  /// No description provided for @gatewayStartNewGroup.
  ///
  /// In en, this message translates to:
  /// **'Start a New Group'**
  String get gatewayStartNewGroup;

  /// No description provided for @gatewayStartNewGroupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Give your trip or night out a name so you can easily find it later.'**
  String get gatewayStartNewGroupSubtitle;

  /// No description provided for @gatewayGroupNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Spain 2026, Pub Friday...'**
  String get gatewayGroupNameHint;

  /// No description provided for @gatewayCreateButton.
  ///
  /// In en, this message translates to:
  /// **'Create New Group'**
  String get gatewayCreateButton;

  /// No description provided for @gatewayOrDivider.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get gatewayOrDivider;

  /// No description provided for @gatewayJoinExistingGroup.
  ///
  /// In en, this message translates to:
  /// **'Join Existing Group'**
  String get gatewayJoinExistingGroup;

  /// No description provided for @gatewayJoinExistingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-character PIN provided by the group creator.'**
  String get gatewayJoinExistingSubtitle;

  /// No description provided for @gatewayJoinButton.
  ///
  /// In en, this message translates to:
  /// **'Join Group'**
  String get gatewayJoinButton;

  /// No description provided for @homeSelectRegionCurrency.
  ///
  /// In en, this message translates to:
  /// **'Select Region & Currency'**
  String get homeSelectRegionCurrency;

  /// No description provided for @homeHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'What do you need to do?'**
  String get homeHeroTitle;

  /// No description provided for @homeHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose how you want to split bills or settle up today.'**
  String get homeHeroSubtitle;

  /// No description provided for @homeQuickSplitBadge.
  ///
  /// In en, this message translates to:
  /// **'OCR • ITEM BY ITEM'**
  String get homeQuickSplitBadge;

  /// No description provided for @homeQuickSplitTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Bill Split'**
  String get homeQuickSplitTitle;

  /// No description provided for @homeQuickSplitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan a receipt, assign dishes & drinks, add tip and share instant QR breakdowns.'**
  String get homeQuickSplitSubtitle;

  /// No description provided for @homeTransferBadge.
  ///
  /// In en, this message translates to:
  /// **'0% FEE • UNLIMITED'**
  String get homeTransferBadge;

  /// No description provided for @homeTransferTitle.
  ///
  /// In en, this message translates to:
  /// **'Free Bank Transfer'**
  String get homeTransferTitle;

  /// No description provided for @homeTransferSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Generate an instant QR code via Revolut, Starling, Monzo or PayPal.'**
  String get homeTransferSubtitle;

  /// No description provided for @homeGroupsBadge.
  ///
  /// In en, this message translates to:
  /// **'SHARED • UNLIMITED'**
  String get homeGroupsBadge;

  /// No description provided for @homeGroupsTitle.
  ///
  /// In en, this message translates to:
  /// **'Group Trips'**
  String get homeGroupsTitle;

  /// No description provided for @homeGroupsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create or join a group for pub rounds, holidays and shared expenses.'**
  String get homeGroupsSubtitle;

  /// No description provided for @homeHistoryBadge.
  ///
  /// In en, this message translates to:
  /// **'ALL IN ONE • LEDGER'**
  String get homeHistoryBadge;

  /// No description provided for @homeHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Bill History'**
  String get homeHistoryTitle;

  /// No description provided for @homeHistorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check every saved bill, group trip and QR transfer in one place and track who paid.'**
  String get homeHistorySubtitle;

  /// No description provided for @homeFooterCredit.
  ///
  /// In en, this message translates to:
  /// **'PaG Studio • Made in the UK 🇬🇧'**
  String get homeFooterCredit;

  /// No description provided for @homeHeaderTagline.
  ///
  /// In en, this message translates to:
  /// **'FAST & SIMPLE SETTLEMENTS'**
  String get homeHeaderTagline;

  /// No description provided for @commonContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get commonContinue;

  /// No description provided for @commonApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get commonApply;

  /// No description provided for @liveTableCurrency.
  ///
  /// In en, this message translates to:
  /// **'Table Currency'**
  String get liveTableCurrency;

  /// No description provided for @liveErrorUpdatingCurrency.
  ///
  /// In en, this message translates to:
  /// **'Could not update currency: {error}'**
  String liveErrorUpdatingCurrency(String error);

  /// No description provided for @liveShareHeader.
  ///
  /// In en, this message translates to:
  /// **'QuidSplit Live — {title} (Code: {code})'**
  String liveShareHeader(String title, String code);

  /// No description provided for @liveShareTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer: {from} owes {to} {amount}'**
  String liveShareTransfer(String from, String to, String amount);

  /// No description provided for @liveShareItemsBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Items breakdown for {name}:'**
  String liveShareItemsBreakdown(String name);

  /// No description provided for @liveShareTipShare.
  ///
  /// In en, this message translates to:
  /// **'- Tip / Service charge share: {amount}'**
  String liveShareTipShare(String amount);

  /// No description provided for @liveSharePaidOutOfPocket.
  ///
  /// In en, this message translates to:
  /// **'- Paid out of pocket: {amount}'**
  String liveSharePaidOutOfPocket(String amount);

  /// No description provided for @liveShareWhoOwesWhom.
  ///
  /// In en, this message translates to:
  /// **'Who owes whom:'**
  String get liveShareWhoOwesWhom;

  /// No description provided for @liveSharePaidVsShare.
  ///
  /// In en, this message translates to:
  /// **'Paid vs. Share:'**
  String get liveSharePaidVsShare;

  /// No description provided for @liveSharePersonPaidVsShare.
  ///
  /// In en, this message translates to:
  /// **'- {person}: Paid {paid} | Share {share}'**
  String liveSharePersonPaidVsShare(String person, String paid, String share);

  /// No description provided for @liveSharePayHostOnline.
  ///
  /// In en, this message translates to:
  /// **'Pay {hostName} online: {link}'**
  String liveSharePayHostOnline(String hostName, String link);

  /// No description provided for @liveSepaBankTransferQr.
  ///
  /// In en, this message translates to:
  /// **'SEPA Bank Transfer QR (EPC)'**
  String get liveSepaBankTransferQr;

  /// No description provided for @liveAddOneItemBeforeSave.
  ///
  /// In en, this message translates to:
  /// **'Add at least one item before saving the bill.'**
  String get liveAddOneItemBeforeSave;

  /// No description provided for @liveSavedToSavedBills.
  ///
  /// In en, this message translates to:
  /// **'Saved \"{title}\" to Saved Bills!'**
  String liveSavedToSavedBills(String title);

  /// No description provided for @liveUpdatedInSavedBills.
  ///
  /// In en, this message translates to:
  /// **'Updated \"{title}\" in Saved Bills!'**
  String liveUpdatedInSavedBills(String title);

  /// No description provided for @liveErrorSavingBill.
  ///
  /// In en, this message translates to:
  /// **'Could not save bill: {error}'**
  String liveErrorSavingBill(String error);

  /// No description provided for @liveInviteShareText.
  ///
  /// In en, this message translates to:
  /// **'Join our live bill \"{title}\" on QuidSplit!\nTable Code: {code}'**
  String liveInviteShareText(String title, String code);

  /// No description provided for @liveTableCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Table Code: {code}'**
  String liveTableCodeTitle(String code);

  /// No description provided for @liveInviteDescription.
  ///
  /// In en, this message translates to:
  /// **'Friends can enter this code in QuidSplit to tap their own items live.'**
  String get liveInviteDescription;

  /// No description provided for @liveShareTableCode.
  ///
  /// In en, this message translates to:
  /// **'Share Table Code'**
  String get liveShareTableCode;

  /// No description provided for @liveCopyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy Code'**
  String get liveCopyCode;

  /// No description provided for @liveTableCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Table code copied!'**
  String get liveTableCodeCopied;

  /// No description provided for @liveSettlementAndPay.
  ///
  /// In en, this message translates to:
  /// **'Settlement & Pay {hostName}'**
  String liveSettlementAndPay(String hostName);

  /// No description provided for @liveScanQrPaymentLink.
  ///
  /// In en, this message translates to:
  /// **'Scan QR code to open payment link'**
  String get liveScanQrPaymentLink;

  /// No description provided for @livePaidVsShareSummary.
  ///
  /// In en, this message translates to:
  /// **'Paid vs. Share Summary'**
  String get livePaidVsShareSummary;

  /// No description provided for @livePaidAndShareRow.
  ///
  /// In en, this message translates to:
  /// **'Paid {paid} • Share {share}'**
  String livePaidAndShareRow(String paid, String share);

  /// No description provided for @liveShareSettlementDetails.
  ///
  /// In en, this message translates to:
  /// **'Share Settlement & Details'**
  String get liveShareSettlementDetails;

  /// No description provided for @liveCopySettlementText.
  ///
  /// In en, this message translates to:
  /// **'Copy Settlement Text'**
  String get liveCopySettlementText;

  /// No description provided for @liveSettlementCopied.
  ///
  /// In en, this message translates to:
  /// **'Settlement copied!'**
  String get liveSettlementCopied;

  /// No description provided for @liveWhoPaidReceiptTitle.
  ///
  /// In en, this message translates to:
  /// **'Who Paid This Receipt?'**
  String get liveWhoPaidReceiptTitle;

  /// No description provided for @liveWhoPaidReceiptSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select who paid for this round / receipt so settlements calculate automatically:'**
  String get liveWhoPaidReceiptSubtitle;

  /// No description provided for @liveOrTypeAnotherName.
  ///
  /// In en, this message translates to:
  /// **'Or type another name'**
  String get liveOrTypeAnotherName;

  /// No description provided for @liveScanNoItemsError.
  ///
  /// In en, this message translates to:
  /// **'Could not read items clearly. Try better lighting or add items manually.'**
  String get liveScanNoItemsError;

  /// No description provided for @liveScanAddedItems.
  ///
  /// In en, this message translates to:
  /// **'Added {count} item(s) paid by {payer}!'**
  String liveScanAddedItems(int count, String payer);

  /// No description provided for @liveErrorScanningReceipt.
  ///
  /// In en, this message translates to:
  /// **'Error scanning receipt: {error}'**
  String liveErrorScanningReceipt(String error);

  /// No description provided for @liveAddReceipt.
  ///
  /// In en, this message translates to:
  /// **'Add Receipt'**
  String get liveAddReceipt;

  /// No description provided for @liveTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a Photo'**
  String get liveTakePhoto;

  /// No description provided for @liveTakePhotoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan a pub round or restaurant bill'**
  String get liveTakePhotoSubtitle;

  /// No description provided for @liveChooseGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get liveChooseGallery;

  /// No description provided for @liveChooseGallerySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick an existing receipt photo'**
  String get liveChooseGallerySubtitle;

  /// No description provided for @liveScanTip.
  ///
  /// In en, this message translates to:
  /// **'Tip: Always double-check scanned items against the receipt total — folds, glare, or faint print can occasionally misread a digit. Tap any item to edit.'**
  String get liveScanTip;

  /// No description provided for @liveAddRoundItem.
  ///
  /// In en, this message translates to:
  /// **'Add Round / Item'**
  String get liveAddRoundItem;

  /// No description provided for @liveEditItem.
  ///
  /// In en, this message translates to:
  /// **'Edit Item'**
  String get liveEditItem;

  /// No description provided for @liveItemRoundHint.
  ///
  /// In en, this message translates to:
  /// **'Item / Round (e.g., 3 Pints, Duck)'**
  String get liveItemRoundHint;

  /// No description provided for @livePriceDiscountHint.
  ///
  /// In en, this message translates to:
  /// **'Price ({symbol}) — use minus for discount'**
  String livePriceDiscountHint(String symbol);

  /// No description provided for @livePaidByLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid by:'**
  String get livePaidByLabel;

  /// No description provided for @liveErrorDeletingItem.
  ///
  /// In en, this message translates to:
  /// **'Error deleting item: {error}'**
  String liveErrorDeletingItem(String error);

  /// No description provided for @liveRoundReceiptLabel.
  ///
  /// In en, this message translates to:
  /// **'Round / Receipt {count}'**
  String liveRoundReceiptLabel(int count);

  /// No description provided for @liveErrorSavingItem.
  ///
  /// In en, this message translates to:
  /// **'Error saving item: {error}'**
  String liveErrorSavingItem(String error);

  /// No description provided for @liveCustomTipTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom Service Charge / Tip'**
  String get liveCustomTipTitle;

  /// No description provided for @liveErrorUpdatingTip.
  ///
  /// In en, this message translates to:
  /// **'Error updating tip: {error}'**
  String liveErrorUpdatingTip(String error);

  /// No description provided for @liveBreakdownFor.
  ///
  /// In en, this message translates to:
  /// **'Breakdown for {name}'**
  String liveBreakdownFor(String name);

  /// No description provided for @liveTipServiceCharge.
  ///
  /// In en, this message translates to:
  /// **'Tip / Service Charge'**
  String get liveTipServiceCharge;

  /// No description provided for @liveAlreadyPaidOutOfPocket.
  ///
  /// In en, this message translates to:
  /// **'Already paid out of pocket'**
  String get liveAlreadyPaidOutOfPocket;

  /// No description provided for @liveScanQrPayOnline.
  ///
  /// In en, this message translates to:
  /// **'Scan QR to pay online'**
  String get liveScanQrPayOnline;

  /// No description provided for @liveShareSettlementBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Share Settlement & Breakdown'**
  String get liveShareSettlementBreakdown;

  /// No description provided for @liveCopyText.
  ///
  /// In en, this message translates to:
  /// **'Copy Text'**
  String get liveCopyText;

  /// No description provided for @liveCloseTableTitle.
  ///
  /// In en, this message translates to:
  /// **'Close Live Table?'**
  String get liveCloseTableTitle;

  /// No description provided for @liveCloseTableContent.
  ///
  /// In en, this message translates to:
  /// **'Closing locks the bill so no one can change items anymore. Everyone can still view final settlements.'**
  String get liveCloseTableContent;

  /// No description provided for @liveErrorClosingSession.
  ///
  /// In en, this message translates to:
  /// **'Error closing session: {error}'**
  String liveErrorClosingSession(String error);

  /// No description provided for @liveCloseSessionButton.
  ///
  /// In en, this message translates to:
  /// **'Close Session'**
  String get liveCloseSessionButton;

  /// No description provided for @liveTableSplitTitle.
  ///
  /// In en, this message translates to:
  /// **'Live Table Split'**
  String get liveTableSplitTitle;

  /// No description provided for @liveSessionNotFound.
  ///
  /// In en, this message translates to:
  /// **'This live table session could not be found or has expired.'**
  String get liveSessionNotFound;

  /// No description provided for @liveCloseSessionTooltip.
  ///
  /// In en, this message translates to:
  /// **'Close Live Session'**
  String get liveCloseSessionTooltip;

  /// No description provided for @liveSessionClosed.
  ///
  /// In en, this message translates to:
  /// **'Session Closed'**
  String get liveSessionClosed;

  /// No description provided for @liveSyncActive.
  ///
  /// In en, this message translates to:
  /// **'Live Sync Active • You are {name}'**
  String liveSyncActive(String name);

  /// No description provided for @liveHostModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Host mode • Scan receipts, add rounds, edit items & tick settlements'**
  String get liveHostModeSubtitle;

  /// No description provided for @liveGuestModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Guest mode • Tap your items or add a round you paid for'**
  String get liveGuestModeSubtitle;

  /// No description provided for @liveShareCodePrompt.
  ///
  /// In en, this message translates to:
  /// **'Share this code with others to join:'**
  String get liveShareCodePrompt;

  /// No description provided for @liveAddItem.
  ///
  /// In en, this message translates to:
  /// **'Add Item'**
  String get liveAddItem;

  /// No description provided for @liveUnassignedWarning.
  ///
  /// In en, this message translates to:
  /// **'Unassigned items: {amount} — tap names below each item.'**
  String liveUnassignedWarning(String amount);

  /// No description provided for @liveEmptyTableHint.
  ///
  /// In en, this message translates to:
  /// **'Table is open! Add a pub round or scan a receipt whenever you are ready.'**
  String get liveEmptyTableHint;

  /// No description provided for @liveItemReceiptPaidBy.
  ///
  /// In en, this message translates to:
  /// **'{receiptLabel} • Paid by {payer}'**
  String liveItemReceiptPaidBy(String receiptLabel, String payer);

  /// No description provided for @liveErrorUpdatingItem.
  ///
  /// In en, this message translates to:
  /// **'Error updating item: {error}'**
  String liveErrorUpdatingItem(String error);

  /// No description provided for @liveServiceChargeTip.
  ///
  /// In en, this message translates to:
  /// **'Service Charge / Tip'**
  String get liveServiceChargeTip;

  /// No description provided for @liveCustomCurrency.
  ///
  /// In en, this message translates to:
  /// **'Custom {symbol}'**
  String liveCustomCurrency(String symbol);

  /// No description provided for @liveSettlementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Live Settlements'**
  String get liveSettlementsTitle;

  /// No description provided for @liveTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total: {amount}'**
  String liveTotalLabel(String amount);

  /// No description provided for @liveAllSquare.
  ///
  /// In en, this message translates to:
  /// **'All square! Assign items above to see who owes whom.'**
  String get liveAllSquare;

  /// No description provided for @liveTransferOwes.
  ///
  /// In en, this message translates to:
  /// **'{from} owes {to}'**
  String liveTransferOwes(String from, String to);

  /// No description provided for @liveSettledTapDetails.
  ///
  /// In en, this message translates to:
  /// **'Settled • Tap for details'**
  String get liveSettledTapDetails;

  /// No description provided for @liveTapForBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Tap for breakdown, QR & share'**
  String get liveTapForBreakdown;

  /// No description provided for @liveErrorUpdatingSettlement.
  ///
  /// In en, this message translates to:
  /// **'Error updating settlement: {error}'**
  String liveErrorUpdatingSettlement(String error);

  /// No description provided for @livePaidVsShareBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Paid vs. Share Breakdown'**
  String get livePaidVsShareBreakdown;

  /// No description provided for @liveShowPaymentQrButton.
  ///
  /// In en, this message translates to:
  /// **'Show Payment QR, Summary & Share'**
  String get liveShowPaymentQrButton;

  /// No description provided for @liveSaveToSavedBills.
  ///
  /// In en, this message translates to:
  /// **'Save to Saved Bills'**
  String get liveSaveToSavedBills;

  /// No description provided for @liveUpdateSavedBill.
  ///
  /// In en, this message translates to:
  /// **'Update Saved Bill'**
  String get liveUpdateSavedBill;

  /// No description provided for @liveScanningReceipt.
  ///
  /// In en, this message translates to:
  /// **'Scanning receipt...'**
  String get liveScanningReceipt;

  /// No description provided for @myGroupsTitle.
  ///
  /// In en, this message translates to:
  /// **'My Group Trips'**
  String get myGroupsTitle;

  /// No description provided for @myGroupsArchiveButton.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get myGroupsArchiveButton;

  /// No description provided for @myGroupsNewJoinButton.
  ///
  /// In en, this message translates to:
  /// **'New / Join'**
  String get myGroupsNewJoinButton;

  /// No description provided for @myGroupsArchivedTitle.
  ///
  /// In en, this message translates to:
  /// **'Archived Trips'**
  String get myGroupsArchivedTitle;

  /// No description provided for @myGroupsRenamedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Group renamed to \"{name}\".'**
  String myGroupsRenamedSuccess(String name);

  /// No description provided for @myGroupsErrorRenaming.
  ///
  /// In en, this message translates to:
  /// **'Error renaming group: {error}'**
  String myGroupsErrorRenaming(String error);

  /// No description provided for @myGroupsDeleteConfirmContent.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete this closed trip and all its expenses from the archive. This action cannot be undone.'**
  String get myGroupsDeleteConfirmContent;

  /// No description provided for @myGroupsDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Trip deleted from archive.'**
  String get myGroupsDeletedSuccess;

  /// No description provided for @myGroupsErrorDeleting.
  ///
  /// In en, this message translates to:
  /// **'Error deleting trip: {error}'**
  String myGroupsErrorDeleting(String error);

  /// No description provided for @myGroupsErrorLoading.
  ///
  /// In en, this message translates to:
  /// **'Error loading groups'**
  String get myGroupsErrorLoading;

  /// No description provided for @myGroupsArchiveEmpty.
  ///
  /// In en, this message translates to:
  /// **'Archive is empty.'**
  String get myGroupsArchiveEmpty;

  /// No description provided for @myGroupsNoActiveTrips.
  ///
  /// In en, this message translates to:
  /// **'No active trips.'**
  String get myGroupsNoActiveTrips;

  /// No description provided for @myGroupsUnknownTrip.
  ///
  /// In en, this message translates to:
  /// **'Unknown Trip'**
  String get myGroupsUnknownTrip;

  /// No description provided for @myGroupsPinLabel.
  ///
  /// In en, this message translates to:
  /// **'PIN: {pin}'**
  String myGroupsPinLabel(String pin);

  /// No description provided for @myGroupsRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename Group'**
  String get myGroupsRenameTitle;

  /// No description provided for @myGroupsDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Group'**
  String get myGroupsDeleteTooltip;

  /// No description provided for @myGroupsRenameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter new group name'**
  String get myGroupsRenameHint;

  /// No description provided for @profileUnknownUser.
  ///
  /// In en, this message translates to:
  /// **'Unknown User'**
  String get profileUnknownUser;

  /// No description provided for @profileKeyNotFound.
  ///
  /// In en, this message translates to:
  /// **'ERROR: Key not found'**
  String get profileKeyNotFound;

  /// No description provided for @profileDbReset.
  ///
  /// In en, this message translates to:
  /// **'Database Reset (Please Log Out)'**
  String get profileDbReset;

  /// No description provided for @profileErrorLoading.
  ///
  /// In en, this message translates to:
  /// **'Error loading profile'**
  String get profileErrorLoading;

  /// No description provided for @profileCopiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'{type} copied to clipboard'**
  String profileCopiedToClipboard(String type);

  /// No description provided for @profileDeleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Account?'**
  String get profileDeleteAccountTitle;

  /// No description provided for @profileDeleteAccountContent.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete your user profile and remove you from all active trips. This action cannot be undone.'**
  String get profileDeleteAccountContent;

  /// No description provided for @profileDeletePermanently.
  ///
  /// In en, this message translates to:
  /// **'Delete Permanently'**
  String get profileDeletePermanently;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile & Settings'**
  String get profileTitle;

  /// No description provided for @profileDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Display Name'**
  String get profileDisplayName;

  /// No description provided for @profileRecoveryKey.
  ///
  /// In en, this message translates to:
  /// **'Recovery Key'**
  String get profileRecoveryKey;

  /// No description provided for @profileRecoveryKeyHint.
  ///
  /// In en, this message translates to:
  /// **'Keep this key safe. You will need it to restore your account if you change your phone.'**
  String get profileRecoveryKeyHint;

  /// No description provided for @profileRegionCurrency.
  ///
  /// In en, this message translates to:
  /// **'Region & Currency'**
  String get profileRegionCurrency;

  /// No description provided for @profileBankDetails.
  ///
  /// In en, this message translates to:
  /// **'Bank Details'**
  String get profileBankDetails;

  /// No description provided for @profileBankDetailsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage account for receiving money'**
  String get profileBankDetailsSubtitle;

  /// No description provided for @profileTermsTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms & Disclaimer'**
  String get profileTermsTitle;

  /// No description provided for @profileTermsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How QuidSplit works & payment rules'**
  String get profileTermsSubtitle;

  /// No description provided for @profileAboutStudioSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Our story, website & other apps'**
  String get profileAboutStudioSubtitle;

  /// No description provided for @profileLogOut.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get profileLogOut;

  /// No description provided for @profileDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get profileDeleteAccount;

  /// No description provided for @quickSplitDefaultBillTitle.
  ///
  /// In en, this message translates to:
  /// **'Bill - {date}'**
  String quickSplitDefaultBillTitle(String date);

  /// No description provided for @quickSplitStartLiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Start Live Table'**
  String get quickSplitStartLiveTitle;

  /// No description provided for @quickSplitGoLive.
  ///
  /// In en, this message translates to:
  /// **'Go Live'**
  String get quickSplitGoLive;

  /// No description provided for @quickSplitDefaultHost.
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get quickSplitDefaultHost;

  /// No description provided for @quickSplitReceiptOne.
  ///
  /// In en, this message translates to:
  /// **'Receipt 1'**
  String get quickSplitReceiptOne;

  /// No description provided for @quickSplitErrorStartingLive.
  ///
  /// In en, this message translates to:
  /// **'Could not start live table: {error}'**
  String quickSplitErrorStartingLive(String error);

  /// No description provided for @quickSplitJoinLiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Join Live Table'**
  String get quickSplitJoinLiveTitle;

  /// No description provided for @quickSplitTableCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'6-Character Table Code'**
  String get quickSplitTableCodeLabel;

  /// No description provided for @quickSplitTableCodeHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. X7K9P2'**
  String get quickSplitTableCodeHint;

  /// No description provided for @quickSplitScanQr.
  ///
  /// In en, this message translates to:
  /// **'Scan QR'**
  String get quickSplitScanQr;

  /// No description provided for @quickSplitYourNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your Name'**
  String get quickSplitYourNameLabel;

  /// No description provided for @quickSplitYourNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Aga, Mark'**
  String get quickSplitYourNameHint;

  /// No description provided for @quickSplitEnterCodeAndName.
  ///
  /// In en, this message translates to:
  /// **'Enter the table code and your name.'**
  String get quickSplitEnterCodeAndName;

  /// No description provided for @quickSplitJoinButton.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get quickSplitJoinButton;

  /// No description provided for @quickSplitSaveBill.
  ///
  /// In en, this message translates to:
  /// **'Save Bill'**
  String get quickSplitSaveBill;

  /// No description provided for @quickSplitSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Saved \"{title}\"! Track payments anytime in Saved Bills.'**
  String quickSplitSavedSuccess(String title);

  /// No description provided for @quickSplitErrorSavingBill.
  ///
  /// In en, this message translates to:
  /// **'Error saving bill: {error}'**
  String quickSplitErrorSavingBill(String error);

  /// No description provided for @quickSplitUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Saved bill updated!'**
  String get quickSplitUpdatedSuccess;

  /// No description provided for @quickSplitErrorUpdatingBill.
  ///
  /// In en, this message translates to:
  /// **'Error updating bill: {error}'**
  String quickSplitErrorUpdatingBill(String error);

  /// No description provided for @quickSplitRenameSavedBill.
  ///
  /// In en, this message translates to:
  /// **'Rename Saved Bill'**
  String get quickSplitRenameSavedBill;

  /// No description provided for @quickSplitRenamedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Renamed to \"{title}\".'**
  String quickSplitRenamedSuccess(String title);

  /// No description provided for @quickSplitErrorRenamingBill.
  ///
  /// In en, this message translates to:
  /// **'Error renaming bill: {error}'**
  String quickSplitErrorRenamingBill(String error);

  /// No description provided for @quickSplitErrorUpdatingPayment.
  ///
  /// In en, this message translates to:
  /// **'Error updating payment status: {error}'**
  String quickSplitErrorUpdatingPayment(String error);

  /// No description provided for @quickSplitStartNewBillTitle.
  ///
  /// In en, this message translates to:
  /// **'Start a New Bill?'**
  String get quickSplitStartNewBillTitle;

  /// No description provided for @quickSplitClearBillTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear Current Bill?'**
  String get quickSplitClearBillTitle;

  /// No description provided for @quickSplitStartNewBillContent.
  ///
  /// In en, this message translates to:
  /// **'This will clear the screen for a fresh bill. Your saved bill \"{title}\" will stay safe in Saved Bills.'**
  String quickSplitStartNewBillContent(String title);

  /// No description provided for @quickSplitClearBillContent.
  ///
  /// In en, this message translates to:
  /// **'This will remove all items and reset the bill.'**
  String get quickSplitClearBillContent;

  /// No description provided for @quickSplitNewBillButton.
  ///
  /// In en, this message translates to:
  /// **'New Bill'**
  String get quickSplitNewBillButton;

  /// No description provided for @quickSplitClearButton.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get quickSplitClearButton;

  /// No description provided for @quickSplitNewReceiptScanned.
  ///
  /// In en, this message translates to:
  /// **'New Receipt Scanned'**
  String get quickSplitNewReceiptScanned;

  /// No description provided for @quickSplitFoundItemsPrompt.
  ///
  /// In en, this message translates to:
  /// **'Found {count} item(s). Do you want to replace the current bill or add these items to it?'**
  String quickSplitFoundItemsPrompt(int count);

  /// No description provided for @quickSplitAddToCurrent.
  ///
  /// In en, this message translates to:
  /// **'Add to Current'**
  String get quickSplitAddToCurrent;

  /// No description provided for @quickSplitReplaceBill.
  ///
  /// In en, this message translates to:
  /// **'Replace Bill'**
  String get quickSplitReplaceBill;

  /// No description provided for @quickSplitScannedItemsSuccess.
  ///
  /// In en, this message translates to:
  /// **'Scanned {count} item(s)! Tap names below each item to assign.'**
  String quickSplitScannedItemsSuccess(int count);

  /// No description provided for @quickSplitScanReceipt.
  ///
  /// In en, this message translates to:
  /// **'Scan Receipt'**
  String get quickSplitScanReceipt;

  /// No description provided for @quickSplitTakePhotoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use camera to scan paper receipt'**
  String get quickSplitTakePhotoSubtitle;

  /// No description provided for @quickSplitFriendNameHint.
  ///
  /// In en, this message translates to:
  /// **'Friend\'s Name (e.g., Aga, Mark)'**
  String get quickSplitFriendNameHint;

  /// No description provided for @quickSplitAlreadyAtTable.
  ///
  /// In en, this message translates to:
  /// **'{name} is already at the table.'**
  String quickSplitAlreadyAtTable(String name);

  /// No description provided for @quickSplitItemNameHint.
  ///
  /// In en, this message translates to:
  /// **'Item Name (e.g., Margherita Pizza)'**
  String get quickSplitItemNameHint;

  /// No description provided for @quickSplitShareHeadingNamed.
  ///
  /// In en, this message translates to:
  /// **'QuidSplit ({title}) — Breakdown for {person}:'**
  String quickSplitShareHeadingNamed(String title, String person);

  /// No description provided for @quickSplitShareHeadingDefault.
  ///
  /// In en, this message translates to:
  /// **'QuidSplit Bill Breakdown for {person}:'**
  String quickSplitShareHeadingDefault(String person);

  /// No description provided for @quickSplitSplitWays.
  ///
  /// In en, this message translates to:
  /// **' (split {count} ways)'**
  String quickSplitSplitWays(int count);

  /// No description provided for @quickSplitShareTipLine.
  ///
  /// In en, this message translates to:
  /// **'- Service Charge / Tip: {amount}'**
  String quickSplitShareTipLine(String amount);

  /// No description provided for @quickSplitTotalToPay.
  ///
  /// In en, this message translates to:
  /// **'Total to pay {name}: {amount}'**
  String quickSplitTotalToPay(String name, String amount);

  /// No description provided for @quickSplitPersonShareTitle.
  ///
  /// In en, this message translates to:
  /// **'{person}\'s Share'**
  String quickSplitPersonShareTitle(String person);

  /// No description provided for @quickSplitShareBreakdownWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Share Breakdown (WhatsApp / SMS)'**
  String get quickSplitShareBreakdownWhatsapp;

  /// No description provided for @quickSplitBreakdownCopied.
  ///
  /// In en, this message translates to:
  /// **'Breakdown copied!'**
  String get quickSplitBreakdownCopied;

  /// No description provided for @quickSplitSavedButton.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get quickSplitSavedButton;

  /// No description provided for @quickSplitStartNewBillTooltip.
  ///
  /// In en, this message translates to:
  /// **'Start New Bill'**
  String get quickSplitStartNewBillTooltip;

  /// No description provided for @quickSplitClearBillTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear Bill'**
  String get quickSplitClearBillTooltip;

  /// No description provided for @quickSplitSavedBillFallback.
  ///
  /// In en, this message translates to:
  /// **'Saved Bill'**
  String get quickSplitSavedBillFallback;

  /// No description provided for @quickSplitUnsavedEdits.
  ///
  /// In en, this message translates to:
  /// **'Unsaved edits — tap \"Save Changes\" below'**
  String get quickSplitUnsavedEdits;

  /// No description provided for @quickSplitSyncedLive.
  ///
  /// In en, this message translates to:
  /// **'Synced with Live Table • Paid ticks update live'**
  String get quickSplitSyncedLive;

  /// No description provided for @quickSplitSavedInHistory.
  ///
  /// In en, this message translates to:
  /// **'Saved in history • Paid ticks sync automatically'**
  String get quickSplitSavedInHistory;

  /// No description provided for @quickSplitJoinLive.
  ///
  /// In en, this message translates to:
  /// **'Join Live'**
  String get quickSplitJoinLive;

  /// No description provided for @quickSplitPeopleAtTable.
  ///
  /// In en, this message translates to:
  /// **'People at the Table'**
  String get quickSplitPeopleAtTable;

  /// No description provided for @quickSplitUnassignedTip.
  ///
  /// In en, this message translates to:
  /// **'Tip: Always check scanned items against the receipt total — folds or glare can occasionally misread a digit.'**
  String get quickSplitUnassignedTip;

  /// No description provided for @quickSplitEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Scan a paper receipt, add items manually, or tap Go Live to open a live table right away.'**
  String get quickSplitEmptyHint;

  /// No description provided for @quickSplitSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Split Summary'**
  String get quickSplitSummaryTitle;

  /// No description provided for @quickSplitPaidTapBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Paid • Tap for breakdown'**
  String get quickSplitPaidTapBreakdown;

  /// No description provided for @quickSplitTapQrWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Tap for QR & WhatsApp breakdown'**
  String get quickSplitTapQrWhatsapp;

  /// No description provided for @quickSplitNothingAssigned.
  ///
  /// In en, this message translates to:
  /// **'Nothing assigned yet'**
  String get quickSplitNothingAssigned;

  /// No description provided for @quickSplitSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get quickSplitSaveChanges;

  /// No description provided for @quickSplitSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved you some pub math?'**
  String get quickSplitSupportTitle;

  /// No description provided for @quickSplitSupportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep QuidSplit ad-free — buy the creator a pint'**
  String get quickSplitSupportSubtitle;

  /// No description provided for @quickSplitScanTableQrTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan Table QR'**
  String get quickSplitScanTableQrTitle;

  /// No description provided for @quickSplitScanTableQrHint.
  ///
  /// In en, this message translates to:
  /// **'Point your camera at the host\'s QuidSplit table QR code.'**
  String get quickSplitScanTableQrHint;

  /// No description provided for @quickSplitBillNameHint.
  ///
  /// In en, this message translates to:
  /// **'Bill Name (e.g., Nando\'s, Pub Night)'**
  String get quickSplitBillNameHint;

  /// No description provided for @savedBillsDeleteConfirmContent.
  ///
  /// In en, this message translates to:
  /// **'This will permanently remove this saved bill from your history. This action cannot be undone.'**
  String get savedBillsDeleteConfirmContent;

  /// No description provided for @savedBillsDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Saved bill deleted.'**
  String get savedBillsDeletedSuccess;

  /// No description provided for @savedBillsErrorDeleting.
  ///
  /// In en, this message translates to:
  /// **'Error deleting bill: {error}'**
  String savedBillsErrorDeleting(String error);

  /// No description provided for @savedBillsNoFriendsAssigned.
  ///
  /// In en, this message translates to:
  /// **'No friends assigned'**
  String get savedBillsNoFriendsAssigned;

  /// No description provided for @savedBillsAllSettled.
  ///
  /// In en, this message translates to:
  /// **'All Settled ({paid}/{total})'**
  String savedBillsAllSettled(int paid, int total);

  /// No description provided for @savedBillsTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved Bills'**
  String get savedBillsTitle;

  /// No description provided for @savedBillsErrorLoading.
  ///
  /// In en, this message translates to:
  /// **'Error loading saved bills: {error}'**
  String savedBillsErrorLoading(String error);

  /// No description provided for @savedBillsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved bills yet.'**
  String get savedBillsEmptyTitle;

  /// No description provided for @savedBillsEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Split a receipt and tap \"Save Bill\" to keep track of who paid you back.'**
  String get savedBillsEmptySubtitle;

  /// No description provided for @savedBillsMeta.
  ///
  /// In en, this message translates to:
  /// **'{date} • {items} item(s) • {people} people'**
  String savedBillsMeta(String date, int items, int people);

  /// No description provided for @savedBillsDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Saved Bill'**
  String get savedBillsDeleteTooltip;

  /// No description provided for @supportTipCoffeeTitle.
  ///
  /// In en, this message translates to:
  /// **'Buy a Coffee'**
  String get supportTipCoffeeTitle;

  /// No description provided for @supportTipCoffeeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fuel a late-night coding session'**
  String get supportTipCoffeeSubtitle;

  /// No description provided for @supportTipPintTitle.
  ///
  /// In en, this message translates to:
  /// **'Buy a UK Pint'**
  String get supportTipPintTitle;

  /// No description provided for @supportTipPintSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Cheers from PaG Studio!'**
  String get supportTipPintSubtitle;

  /// No description provided for @supportTipMealTitle.
  ///
  /// In en, this message translates to:
  /// **'Treat to a Meal'**
  String get supportTipMealTitle;

  /// No description provided for @supportTipMealSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep servers & updates running strong'**
  String get supportTipMealSubtitle;

  /// No description provided for @supportPurchaseError.
  ///
  /// In en, this message translates to:
  /// **'Purchase could not be completed.'**
  String get supportPurchaseError;

  /// No description provided for @supportStoreNotReady.
  ///
  /// In en, this message translates to:
  /// **'Store tips are currently being set up. Thank you for wanting to support us!'**
  String get supportStoreNotReady;

  /// No description provided for @supportCheckoutError.
  ///
  /// In en, this message translates to:
  /// **'Unable to start checkout right now.'**
  String get supportCheckoutError;

  /// No description provided for @supportThankYouTitle.
  ///
  /// In en, this message translates to:
  /// **'Thank You!'**
  String get supportThankYouTitle;

  /// No description provided for @supportThankYouMessage.
  ///
  /// In en, this message translates to:
  /// **'Your support means the world to an independent developer and helps keep QuidSplit completely free and ad-free for everyone.'**
  String get supportThankYouMessage;

  /// No description provided for @supportYouAreWelcome.
  ///
  /// In en, this message translates to:
  /// **'You are welcome!'**
  String get supportYouAreWelcome;

  /// No description provided for @supportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support QuidSplit'**
  String get supportTitle;

  /// No description provided for @supportNoAdsTitle.
  ///
  /// In en, this message translates to:
  /// **'No Ads. No Subscriptions.'**
  String get supportNoAdsTitle;

  /// No description provided for @supportParagraph1.
  ///
  /// In en, this message translates to:
  /// **'QuidSplit is built by an independent developer with a simple promise: no intrusive ads, no mandatory accounts, and no paywalls when you are just trying to split a bill with friends.'**
  String get supportParagraph1;

  /// No description provided for @supportParagraph2.
  ///
  /// In en, this message translates to:
  /// **'We are able to keep the app completely ad-free thanks to voluntary tips from users like you. If QuidSplit saved you time today, you can treat the creator to a coffee, a pint, or a meal below.'**
  String get supportParagraph2;

  /// No description provided for @supportChooseTip.
  ///
  /// In en, this message translates to:
  /// **'Choose a Tip'**
  String get supportChooseTip;

  /// No description provided for @supportDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This is a 100% optional one-time tip processed securely via your app store account. It does not unlock extra features or start a subscription.'**
  String get supportDisclaimer;

  /// No description provided for @termsErrorSaving.
  ///
  /// In en, this message translates to:
  /// **'Error saving acceptance: {error}'**
  String termsErrorSaving(String error);

  /// No description provided for @termsCardDisclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use & Disclaimer'**
  String get termsCardDisclaimerTitle;

  /// No description provided for @termsCardDisclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'QuidSplit (by PaG Studio) is strictly a bill-splitting calculator and QR/link generator. We are not a bank or a payment institution, and we never hold, receive, or process your funds directly.'**
  String get termsCardDisclaimerBody;

  /// No description provided for @termsCard1Title.
  ///
  /// In en, this message translates to:
  /// **'1. Quick Bill Split (OCR & Itemised)'**
  String get termsCard1Title;

  /// No description provided for @termsCard1Body.
  ///
  /// In en, this message translates to:
  /// **'Scan paper receipts or enter items manually, assign dishes and drinks to people at the table, and calculate proportional service charges or tips. Text recognition runs locally on your device, and final reimbursements take place outside QuidSplit via your own banking app or payment link.'**
  String get termsCard1Body;

  /// No description provided for @termsCard2Title.
  ///
  /// In en, this message translates to:
  /// **'2. Free Bank Transfer (QR / Link)'**
  String get termsCard2Title;

  /// No description provided for @termsCard2Body.
  ///
  /// In en, this message translates to:
  /// **'QuidSplit generates a QR code or payment link for direct transfers with no amount or usage limits. To use this feature, you need an account with Revolut, Monzo, Starling Bank, or PayPal, as those providers execute the actual transfer outside our app.'**
  String get termsCard2Body;

  /// No description provided for @termsCard3Title.
  ///
  /// In en, this message translates to:
  /// **'3. Group Trips & Bank Details'**
  String get termsCard3Title;

  /// No description provided for @termsCard3Body.
  ///
  /// In en, this message translates to:
  /// **'Group Trips tracks shared expenses and calculates who owes whom. Final settlements take place outside QuidSplit—either via Revolut, Monzo, Starling Bank, or PayPal, or by making a standard bank transfer in your own banking app. To make standard bank transfers easier, the app may display the recipient\'s Sort Code and Account Number (only if they choose to save them in their profile).'**
  String get termsCard3Body;

  /// No description provided for @termsVersionFooter.
  ///
  /// In en, this message translates to:
  /// **'Terms Version {version} • PaG Studio • Made in the UK 🇬🇧'**
  String termsVersionFooter(String version);

  /// No description provided for @termsHeaderReadOnlySubtitle.
  ///
  /// In en, this message translates to:
  /// **'HOW QUIDSPLIT WORKS'**
  String get termsHeaderReadOnlySubtitle;

  /// No description provided for @termsHeaderAcceptSubtitle.
  ///
  /// In en, this message translates to:
  /// **'PLEASE READ & ACCEPT TO CONTINUE'**
  String get termsHeaderAcceptSubtitle;

  /// No description provided for @termsCheckboxLabel.
  ///
  /// In en, this message translates to:
  /// **'I understand how QuidSplit works and accept the Terms & Disclaimer above.'**
  String get termsCheckboxLabel;

  /// No description provided for @termsAcceptContinueButton.
  ///
  /// In en, this message translates to:
  /// **'Accept & Continue'**
  String get termsAcceptContinueButton;

  /// No description provided for @welcomeEnterDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your display name.'**
  String get welcomeEnterDisplayName;

  /// No description provided for @welcomeEnterRecoveryKey.
  ///
  /// In en, this message translates to:
  /// **'Please enter your Recovery Key.'**
  String get welcomeEnterRecoveryKey;

  /// No description provided for @welcomeRestoreAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore Account'**
  String get welcomeRestoreAccountTitle;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcomeTitle;

  /// No description provided for @welcomeRestoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Paste your 16-character recovery key.'**
  String get welcomeRestoreSubtitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How should your friends call you?'**
  String get welcomeSubtitle;

  /// No description provided for @welcomeDisplayNameHint.
  ///
  /// In en, this message translates to:
  /// **'Display Name (e.g. Paul)'**
  String get welcomeDisplayNameHint;

  /// No description provided for @welcomeRestoreButton.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get welcomeRestoreButton;

  /// No description provided for @welcomeCreateNewAccount.
  ///
  /// In en, this message translates to:
  /// **'I don\'t have a key. Create new account.'**
  String get welcomeCreateNewAccount;

  /// No description provided for @welcomeRestoreViaKey.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Restore via Key'**
  String get welcomeRestoreViaKey;

  /// No description provided for @supportBannerDefaultTitle.
  ///
  /// In en, this message translates to:
  /// **'Enjoying QuidSplit ad-free?'**
  String get supportBannerDefaultTitle;

  /// No description provided for @supportBannerDefaultSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Buy the indie creator a coffee or a pint'**
  String get supportBannerDefaultSubtitle;

  /// No description provided for @profileLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileLanguageTitle;

  /// No description provided for @profileSelectLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get profileSelectLanguageTitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'it',
    'nl',
    'pl',
    'pt',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
