// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'QuidSplit';

  @override
  String get aboutStudioTitle => 'À propos de PaG Studio';

  @override
  String get aboutCouldNotOpenLink => 'Impossible d\'ouvrir le lien';

  @override
  String get aboutViewOnAppStore => 'Voir sur l\'App Store';

  @override
  String get aboutGetItOnGooglePlay => 'Disponible sur Google Play';

  @override
  String get aboutStudioSubtitle =>
      'Studio mobile & web indépendant · Royaume-Uni';

  @override
  String get aboutStudioDescription =>
      'PaG Studio crée des applications pratiques et respectueuses de la vie privée pour simplifier le quotidien. Sans encombrement, sans inscription inutile — juste des outils fiables conçus avec soin.';

  @override
  String get aboutVisitWebsite => 'Visiter pagstudio.app';

  @override
  String get aboutOurOtherApps => 'Nos autres applications';

  @override
  String get aboutVintageOrganizerSubtitle =>
      'Organiseur personnel classique & Notes';

  @override
  String get aboutVintageOrganizerDescription =>
      'Un organiseur numérique intemporel combinant carnet d\'adresses, calendrier et bloc-notes complet avec scanner OCR et listes de courses — conçu avec un savoir-faire classique.';

  @override
  String get aboutPantryMasterSubtitle =>
      'Garde-manger intelligent, courses & scanner d\'ingrédients';

  @override
  String get aboutPantryMasterDescription =>
      'Suivez vos provisions, partagez vos listes de courses familiales en temps réel et scannez les codes-barres ou étiquettes d\'ingrédients pour des infos santé et sécurité instantanées.';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get historyTitle => 'Historique des factures';

  @override
  String get historyLoginRequired =>
      'Veuillez vous connecter pour voir votre historique.';

  @override
  String get historyFilterAll => 'Tout';

  @override
  String get historyFilterQuickSplit => 'Partage rapide';

  @override
  String get historyFilterGroupTrips => 'Voyages en groupe';

  @override
  String get historyFilterTransfers => 'Virements';

  @override
  String historyAllPaid(int paid, int total) {
    return 'Tout payé ($paid/$total)';
  }

  @override
  String historyPartialPaid(int paid, int total, String amount) {
    return '$paid/$total payés • reste $amount';
  }

  @override
  String historyQuickBillSplitSubtitle(String date) {
    return 'Partage rapide • $date';
  }

  @override
  String get historyDefaultGroupTrip => 'Voyage en groupe';

  @override
  String get historyOpenTrip => 'Voyage en cours';

  @override
  String get historySettled => 'Réglé';

  @override
  String historyPendingCount(int count) {
    return '$count en attente';
  }

  @override
  String historyGroupTripsSubtitle(String date) {
    return 'Voyages en groupe • $date';
  }

  @override
  String historyProviderQrTransfer(String provider) {
    return 'Virement QR $provider';
  }

  @override
  String get historyDirectQrTransfer => 'Virement QR direct';

  @override
  String historyFreeBankTransferSubtitle(String date) {
    return 'Virement bancaire gratuit • $date';
  }

  @override
  String get historyQrGenerated => 'QR généré';

  @override
  String historyDeleteGroupConfirm(String title) {
    return 'Cela supprimera définitivement le groupe réglé « $title » et ses dépenses de l\'historique et des archives. Cette action est irréversible.';
  }

  @override
  String historyDeleteQuickSplitConfirm(String title) {
    return 'Supprimer « $title » de vos factures enregistrées et de l\'historique ?';
  }

  @override
  String historyDeleteTransferConfirm(String title) {
    return 'Supprimer « $title » de votre historique de virements ?';
  }

  @override
  String historyDeleteTitle(String title) {
    return 'Supprimer « $title » ?';
  }

  @override
  String get historyEntryDeleted => 'Entrée supprimée de l\'historique.';

  @override
  String historyErrorDeleting(String error) {
    return 'Erreur lors de la suppression : $error';
  }

  @override
  String get historyEmptyTitle => 'Rien ici pour l\'instant.';

  @override
  String get historyEmptySubtitle =>
      'Vos factures rapides enregistrées, voyages en groupe et virements QR apparaîtront ici.';

  @override
  String get historyDeleteTooltip => 'Supprimer l\'entrée';

  @override
  String get lockSecuredConnection => 'Connexion sécurisée';

  @override
  String get lockAuthenticating => 'Authentification...';

  @override
  String get lockLocalizedReason =>
      'Veuillez vous authentifier pour accéder à QuidSplit';

  @override
  String get lockAuthError => 'Erreur d\'authentification. Réessayez.';

  @override
  String get lockAuthFailed => 'Échec de l\'authentification. Réessayez.';

  @override
  String get lockTitle => 'QuidSplit verrouillé';

  @override
  String get lockUnlockButton => 'Déverrouiller';

  @override
  String get commonRemove => 'Supprimer';

  @override
  String commonError(String error) {
    return 'Erreur : $error';
  }

  @override
  String bankTitle(String regionCode) {
    return 'Coordonnées bancaires ($regionCode)';
  }

  @override
  String get bankSafeTitle => '100 % sûr et sécurisé';

  @override
  String get bankSafeDescription =>
      'QuidSplit ne touche jamais à votre argent. Vos coordonnées ne sont affichées qu\'aux membres de vos groupes afin qu\'ils puissent copier vos infos de virement ou scanner votre QR code.';

  @override
  String bankYourDetailsTitle(String flag, String regionCode) {
    return 'Vos coordonnées de réception ($flag $regionCode)';
  }

  @override
  String get bankEditButton => 'Modifier / Ajouter un lien de paiement';

  @override
  String get bankRemoveButton => 'Supprimer les coordonnées';

  @override
  String get bankInstantLinkTitle =>
      'Lien de paiement instantané QR (Optionnel)';

  @override
  String get bankInstantLinkSubtitle =>
      'Choisissez votre fournisseur et collez votre lien de paiement pour générer un QR code scannable.';

  @override
  String bankProviderLinkLabel(String provider) {
    return 'Lien de paiement $provider';
  }

  @override
  String get bankSaveButton => 'Enregistrer en toute sécurité';

  @override
  String bankInvalidProviderLink(String provider) {
    return 'Entrez un lien $provider valide.';
  }

  @override
  String get bankEnterUkOrLink =>
      'Entrez vos coordonnées bancaires UK ou un lien de paiement.';

  @override
  String get bankSortCodeLengthError =>
      'Le Sort Code doit comporter 6 chiffres.';

  @override
  String get bankAccountNumberLengthError =>
      'Le numéro de compte doit comporter 8 chiffres.';

  @override
  String get bankEnterPlOrLink =>
      'Entrez votre numéro BLIK, numéro de compte ou lien de paiement.';

  @override
  String get bankBlikLengthError =>
      'Le numéro BLIK doit comporter 9 chiffres (ex. 600123456).';

  @override
  String get bankNrbLengthError =>
      'Le numéro de compte polonais (NRB) doit comporter 26 chiffres.';

  @override
  String get bankEnterEuOrLink => 'Entrez votre IBAN ou un lien de paiement.';

  @override
  String get bankIbanInvalidError =>
      'Entrez un IBAN valide (ex. DE89370400440532013000).';

  @override
  String get bankDetailsSaved => 'Coordonnées de paiement enregistrées.';

  @override
  String bankErrorSaving(String error) {
    return 'Erreur lors de l\'enregistrement : $error';
  }

  @override
  String get bankRemoveDialogTitle => 'Supprimer les coordonnées ?';

  @override
  String get bankRemoveDialogContent =>
      'Cela supprimera définitivement vos coordonnées bancaires et votre lien de paiement pour cette région. Vous pourrez les ajouter à nouveau à tout moment.';

  @override
  String get bankDetailsRemoved => 'Coordonnées de paiement supprimées.';

  @override
  String get bankSummarySortCode => 'SORT CODE';

  @override
  String get bankSummaryAccountNumber => 'NUMÉRO DE COMPTE';

  @override
  String get bankSummaryBlikPhone => 'TÉLÉPHONE BLIK';

  @override
  String get bankSummaryNrb => 'NUMÉRO DE COMPTE (NRB)';

  @override
  String get bankSummaryAccountHolder => 'TITULAIRE DU COMPTE';

  @override
  String get bankSummaryIban => 'IBAN (SEPA)';

  @override
  String bankSummaryProviderLink(String provider) {
    return 'LIEN DE PAIEMENT $provider (QR)';
  }

  @override
  String get bankPlSectionTitle => 'BLIK & Virement polonais';

  @override
  String get bankBlikPhoneLabel => 'Numéro de téléphone BLIK';

  @override
  String get bankNrbLabel => 'Numéro de compte NRB (Optionnel)';

  @override
  String get bankNrbHint => '26 chiffres';

  @override
  String get bankEuSectionTitle => 'Virement SEPA (IBAN)';

  @override
  String get bankAccountHolderLabel => 'Nom du titulaire du compte';

  @override
  String get bankAccountHolderHint => 'ex. Jean Dupont';

  @override
  String get bankIbanLabel => 'IBAN';

  @override
  String get bankUkSectionTitle => 'Virement bancaire UK (Optionnel)';

  @override
  String get bankSortCodeLabel => 'Sort Code';

  @override
  String get bankAccountNumberLabel => 'Numéro de compte';

  @override
  String get transferSessionRestart =>
      'Session introuvable. Veuillez redémarrer l\'application.';

  @override
  String transferDbError(String error) {
    return 'Erreur de connexion à la base de données : $error';
  }

  @override
  String get transferSessionNotFound => 'Session utilisateur introuvable.';

  @override
  String get transferNoPaymentDetails =>
      'Aucune coordonnée trouvée. Ajoutez votre lien de paiement, téléphone BLIK ou IBAN dans Profil et paramètres -> Coordonnées bancaires.';

  @override
  String get transferEnterAmount => 'Veuillez saisir un montant.';

  @override
  String get transferEnterValidAmount => 'Veuillez saisir un montant valide.';

  @override
  String get transferNoDetailsSet => 'Aucune coordonnée enregistrée';

  @override
  String transferActiveLinkProvider(String provider) {
    return 'Lien actif : $provider';
  }

  @override
  String get transferActivePaymentLink => 'Lien de paiement actif';

  @override
  String get transferActiveSepaIban => 'IBAN SEPA actif (QR EPC)';

  @override
  String transferActiveBlik(String phone) {
    return 'BLIK actif : $phone';
  }

  @override
  String transferTitle(String regionCode) {
    return 'Virement entre amis ($regionCode)';
  }

  @override
  String get transferHistoryButton => 'Historique';

  @override
  String get transferHeading => 'Virement bancaire gratuit';

  @override
  String get transferSubheading =>
      'Virement direct via vos coordonnées enregistrées. Sans limite, sans frais.';

  @override
  String get transferUnlimited => 'Illimité';

  @override
  String transferAmountLabel(String symbol) {
    return 'Montant ($symbol)';
  }

  @override
  String get transferGenerateQrButton => 'Générer un QR Code gratuit';

  @override
  String get transferScanSepaQr =>
      'Scanner avec une appli bancaire UE (SEPA QR)';

  @override
  String get transferScanCamera => 'Scanner avec l\'appareil photo';

  @override
  String get transferBlikPhoneTitle => 'BLIK na telefon';

  @override
  String get transferBlikCopied => 'Numéro BLIK copié !';

  @override
  String get transferCopyPhone => 'Copier le numéro';

  @override
  String get transferAmountCopied => 'Montant copié !';

  @override
  String get transferCopyAmount => 'Copier le montant';

  @override
  String get transferZeroCommission =>
      '0 % de commission. Virement instantané.';

  @override
  String transferCurrencyLabel(String currency) {
    return 'Devise : $currency';
  }

  @override
  String get transferDoneReset => 'Terminé / Réinitialiser';

  @override
  String get transferDeleteDialogTitle => 'Supprimer le virement ?';

  @override
  String get transferDeleteDialogContent =>
      'Retirer ce virement QR de votre historique ?';

  @override
  String get transferHistoryTitle => 'Historique des virements';

  @override
  String get transferHistoryLoginRequired =>
      'Veuillez vous connecter pour voir l\'historique des virements.';

  @override
  String get transferHistoryLoadError =>
      'Erreur lors du chargement des virements.';

  @override
  String get transferHistoryEmpty => 'Aucun virement QR pour l\'instant.';

  @override
  String get transferDeleteTooltip => 'Supprimer le virement';

  @override
  String get commonUnknown => 'Inconnu';

  @override
  String get commonAdd => 'Ajouter';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonShare => 'Partager';

  @override
  String get groupCurrencyGbp => 'Livre sterling (£)';

  @override
  String get groupCurrencyPln => 'Złoty polonais (zł)';

  @override
  String get groupCurrencyEur => 'Euro (€)';

  @override
  String get groupTripCurrency => 'Devise du voyage';

  @override
  String groupErrorUpdatingCurrency(String error) {
    return 'Erreur lors du changement de devise : $error';
  }

  @override
  String groupPersonAdded(String name) {
    return '$name ajouté(e) au groupe !';
  }

  @override
  String groupErrorAddingPerson(String error) {
    return 'Erreur lors de l\'ajout : $error';
  }

  @override
  String get groupAddPerson => 'Ajouter une personne';

  @override
  String get groupAddPersonHint =>
      'Ajoutez quelqu\'un qui n\'a pas l\'application. Vous pourrez lui attribuer des dépenses plus tard.';

  @override
  String get groupFriendNameLabel => 'Prénom (ex. Julie)';

  @override
  String get groupAddNewExpense => 'Nouvelle dépense';

  @override
  String get groupExpenseWhatForHint => 'Pour quoi ? (ex. Pizza, Taxi)';

  @override
  String get groupWhoPaid => 'Qui a payé ?';

  @override
  String groupErrorAddingExpense(String error) {
    return 'Erreur lors de l\'ajout de la dépense : $error';
  }

  @override
  String get groupEditDeleteExpense => 'Modifier / Supprimer la dépense';

  @override
  String get groupExpenseWhatFor => 'Pour quoi ?';

  @override
  String get groupExpenseDeleted => 'Dépense supprimée';

  @override
  String groupErrorDeletingExpense(String error) {
    return 'Erreur lors de la suppression : $error';
  }

  @override
  String get groupExpenseUpdated => 'Dépense mise à jour';

  @override
  String groupErrorUpdatingExpense(String error) {
    return 'Erreur lors de la mise à jour : $error';
  }

  @override
  String get groupSettledSuccess => 'Groupe réglé avec succès !';

  @override
  String groupErrorSettling(String error) {
    return 'Erreur lors du règlement du groupe : $error';
  }

  @override
  String get groupUserNoAccount => 'Cet utilisateur n\'a pas de compte.';

  @override
  String groupNoBankDetails(String name) {
    return 'Aucune coordonnée bancaire enregistrée pour $name.';
  }

  @override
  String groupShareSettlementHeader(String amount, String name) {
    return 'Règlement QuidSplit : $amount à $name.';
  }

  @override
  String groupSharePayOnline(String link) {
    return 'Payer en ligne : $link';
  }

  @override
  String groupShareBlik(String phone) {
    return 'BLIK na telefon : $phone';
  }

  @override
  String groupShareNrb(String nrb) {
    return 'NRB : $nrb';
  }

  @override
  String groupShareRecipient(String name) {
    return 'Bénéficiaire : $name';
  }

  @override
  String groupShareIban(String iban) {
    return 'IBAN : $iban';
  }

  @override
  String groupShareSortCode(String sortCode) {
    return 'Sort Code : $sortCode';
  }

  @override
  String groupShareAccount(String account) {
    return 'Compte : $account';
  }

  @override
  String groupPayUser(String name) {
    return 'Payer $name';
  }

  @override
  String get groupBlikHeading => 'BLIK NA TELEFON';

  @override
  String get groupBlikPhoneCopied => 'Numéro BLIK copié !';

  @override
  String get groupNrbCopied => 'NRB copié !';

  @override
  String get groupSepaEpcQrCode => 'QR Code SEPA EPC';

  @override
  String get groupIbanCopied => 'IBAN copié !';

  @override
  String get groupCopySortCode => 'Copier le Sort Code';

  @override
  String get groupSortCodeCopied => 'Sort Code copié !';

  @override
  String get groupCopyAccountNumber => 'Copier le numéro de compte';

  @override
  String get groupAccountNumberCopied => 'Numéro de compte copié !';

  @override
  String get groupCopyForWhatsapp => 'Copier pour WhatsApp / SMS';

  @override
  String get groupPaymentMessageCopied =>
      'Message copié ! Collez-le dans WhatsApp ou SMS.';

  @override
  String groupSummaryHeadingName(String tripName) {
    return 'QuidSplit — $tripName';
  }

  @override
  String groupSummaryHeadingPin(String pin) {
    return 'QuidSplit — Résumé du voyage (PIN : $pin)';
  }

  @override
  String groupSummaryTotalSpent(String amount, String people) {
    return 'Total dépensé : $amount ($people)';
  }

  @override
  String groupSummaryPerPerson(String amount) {
    return 'Part par personne : $amount';
  }

  @override
  String get groupSummaryWhoPaid => 'Qui a payé :';

  @override
  String get groupSummaryFinalSettlement => 'Règlement final :';

  @override
  String get groupSummaryEveryoneEven =>
      'Tout le monde est quitte — aucun virement nécessaire !';

  @override
  String get groupSummaryPaidSuffix => ' (Payé)';

  @override
  String groupErrorSharingSummary(String error) {
    return 'Erreur lors du partage du résumé : $error';
  }

  @override
  String get groupTotalSpentLabel => 'TOTAL DÉPENSÉ';

  @override
  String groupExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dépenses',
      one: '1 dépense',
    );
    return '$_temp0';
  }

  @override
  String get groupPerPersonLabel => 'PAR PERSONNE';

  @override
  String groupPersonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes',
      one: '1 personne',
    );
    return '$_temp0';
  }

  @override
  String get groupWhoPaidWhat => 'Qui a payé quoi';

  @override
  String get groupFinalSettlement => 'Règlement final';

  @override
  String get groupSettledEven => 'Groupe réglé ! Tout le monde est quitte.';

  @override
  String groupMustPay(String fromName, String toName) {
    return '$fromName doit payer $toName';
  }

  @override
  String get groupPaymentDetailsTooltip => 'Détails du paiement';

  @override
  String get groupAddExpense => 'Ajouter dépense';

  @override
  String get groupSettleUpButton => 'Régler le groupe';

  @override
  String groupOnlyAdminCanSettle(String adminName) {
    return 'Seul l\'administrateur du groupe ($adminName) peut régler et clôturer ce voyage.';
  }

  @override
  String get groupDashboardTitle => 'Tableau de bord du groupe';

  @override
  String get groupErrorLoadingData => 'Erreur lors du chargement du groupe.';

  @override
  String get groupNotFound => 'Groupe introuvable.';

  @override
  String get groupPinLabel => 'Code PIN du groupe';

  @override
  String groupAdminBadge(String adminName, String currencyCode) {
    return 'Admin : $adminName • $currencyCode';
  }

  @override
  String get groupSettledClosedBadge => 'RÉGLÉ ET CLÔTURÉ';

  @override
  String get groupErrorLoadingExpenses =>
      'Erreur lors du chargement des dépenses.';

  @override
  String get groupNoExpensesYet => 'Aucune dépense. Ajoutez la première !';

  @override
  String get groupCannotEditSettled =>
      'Impossible de modifier les dépenses d\'un groupe réglé.';

  @override
  String groupPaidByTapToEdit(String name) {
    return 'Payé par : $name (Appuyer pour modifier)';
  }

  @override
  String groupPaidBy(String name) {
    return 'Payé par : $name';
  }

  @override
  String get gatewayEnterGroupName =>
      'Veuillez saisir un nom pour votre groupe.';

  @override
  String gatewayGroupCreated(String groupName) {
    return 'Groupe « $groupName » créé avec succès !';
  }

  @override
  String get gatewayPinLengthError =>
      'Le code PIN doit contenir exactement 6 caractères.';

  @override
  String get gatewayJoinedSuccess => 'Vous avez rejoint le groupe !';

  @override
  String get gatewayTitle => 'Configuration du groupe';

  @override
  String get gatewayStartNewGroup => 'Créer un nouveau groupe';

  @override
  String get gatewayStartNewGroupSubtitle =>
      'Donnez un nom à votre voyage ou soirée pour le retrouver facilement.';

  @override
  String get gatewayGroupNameHint => 'ex. Espagne 2026, Soirée Pub...';

  @override
  String get gatewayCreateButton => 'Créer un nouveau groupe';

  @override
  String get gatewayOrDivider => 'OU';

  @override
  String get gatewayJoinExistingGroup => 'Rejoindre un groupe existant';

  @override
  String get gatewayJoinExistingSubtitle =>
      'Saisissez le code PIN à 6 caractères fourni par le créateur du groupe.';

  @override
  String get gatewayJoinButton => 'Rejoindre le groupe';

  @override
  String get homeSelectRegionCurrency => 'Choisir région & devise';

  @override
  String get homeHeroTitle => 'Que souhaitez-vous faire ?';

  @override
  String get homeHeroSubtitle =>
      'Choisissez comment partager une note ou régler vos comptes aujourd\'hui.';

  @override
  String get homeQuickSplitBadge => 'OCR • ARTICLE PAR ARTICLE';

  @override
  String get homeQuickSplitTitle => 'Partage rapide';

  @override
  String get homeQuickSplitSubtitle =>
      'Scannez un ticket, attribuez plats et boissons, ajoutez un pourboire et partagez par QR.';

  @override
  String get homeTransferBadge => '0 % FRAIS • ILLIMITÉ';

  @override
  String get homeTransferTitle => 'Virement bancaire gratuit';

  @override
  String get homeTransferSubtitle =>
      'Générez un QR code instantané via Revolut, Starling, Monzo ou PayPal.';

  @override
  String get homeGroupsBadge => 'PARTAGÉ • ILLIMITÉ';

  @override
  String get homeGroupsTitle => 'Voyages en groupe';

  @override
  String get homeGroupsSubtitle =>
      'Créez ou rejoignez un groupe pour vos sorties, vacances et dépenses communes.';

  @override
  String get homeHistoryBadge => 'TOUT-EN-UN • JOURNAL';

  @override
  String get homeHistoryTitle => 'Historique des factures';

  @override
  String get homeHistorySubtitle =>
      'Retrouvez toutes vos factures, voyages et virements QR au même endroit.';

  @override
  String get homeFooterCredit => 'PaG Studio • Créé au Royaume-Uni 🇬🇧';

  @override
  String get homeHeaderTagline => 'RÈGLEMENTS SIMPLES ET RAPIDES';

  @override
  String get commonContinue => 'Continuer';

  @override
  String get commonApply => 'Appliquer';

  @override
  String get liveTableCurrency => 'Devise de la table';

  @override
  String liveErrorUpdatingCurrency(String error) {
    return 'Impossible de changer la devise : $error';
  }

  @override
  String liveShareHeader(String title, String code) {
    return 'QuidSplit Live — $title (Code : $code)';
  }

  @override
  String liveShareTransfer(String from, String to, String amount) {
    return 'Virement : $from doit $amount à $to';
  }

  @override
  String liveShareItemsBreakdown(String name) {
    return 'Détail des articles pour $name :';
  }

  @override
  String liveShareTipShare(String amount) {
    return '- Part pourboire / service : $amount';
  }

  @override
  String liveSharePaidOutOfPocket(String amount) {
    return '- Déjà avancé : $amount';
  }

  @override
  String get liveShareWhoOwesWhom => 'Qui doit à qui :';

  @override
  String get liveSharePaidVsShare => 'Payé vs Part :';

  @override
  String liveSharePersonPaidVsShare(String person, String paid, String share) {
    return '- $person : Payé $paid | Part $share';
  }

  @override
  String liveSharePayHostOnline(String hostName, String link) {
    return 'Payer $hostName en ligne : $link';
  }

  @override
  String get liveSepaBankTransferQr => 'Virement SEPA QR (EPC)';

  @override
  String get liveAddOneItemBeforeSave =>
      'Ajoutez au moins un article avant d\'enregistrer la facture.';

  @override
  String liveSavedToSavedBills(String title) {
    return '« $title » enregistré dans Factures enregistrées !';
  }

  @override
  String liveUpdatedInSavedBills(String title) {
    return '« $title » mis à jour dans Factures enregistrées !';
  }

  @override
  String liveErrorSavingBill(String error) {
    return 'Impossible d\'enregistrer la facture : $error';
  }

  @override
  String liveInviteShareText(String title, String code) {
    return 'Rejoins notre note en direct « $title » sur QuidSplit !\nCode de table : $code';
  }

  @override
  String liveTableCodeTitle(String code) {
    return 'Code de table : $code';
  }

  @override
  String get liveInviteDescription =>
      'Vos amis peuvent saisir ce code dans QuidSplit pour sélectionner leurs articles en direct.';

  @override
  String get liveShareTableCode => 'Partager le code de table';

  @override
  String get liveCopyCode => 'Copier le code';

  @override
  String get liveTableCodeCopied => 'Code de table copié !';

  @override
  String liveSettlementAndPay(String hostName) {
    return 'Règlement & Payer $hostName';
  }

  @override
  String get liveScanQrPaymentLink =>
      'Scannez le QR code pour ouvrir le lien de paiement';

  @override
  String get livePaidVsShareSummary => 'Résumé : Payé vs Part';

  @override
  String livePaidAndShareRow(String paid, String share) {
    return 'Payé $paid • Part $share';
  }

  @override
  String get liveShareSettlementDetails =>
      'Partager le règlement et les détails';

  @override
  String get liveCopySettlementText => 'Copier le texte du règlement';

  @override
  String get liveSettlementCopied => 'Règlement copié !';

  @override
  String get liveWhoPaidReceiptTitle => 'Qui a payé ce ticket ?';

  @override
  String get liveWhoPaidReceiptSubtitle =>
      'Sélectionnez qui a payé cette tournée / ce ticket pour calculer les règlements automatiquement :';

  @override
  String get liveOrTypeAnotherName => 'Ou saisissez un autre prénom';

  @override
  String get liveScanNoItemsError =>
      'Impossible de lire clairement les articles. Essayez avec un meilleur éclairage ou ajoutez-les manuellement.';

  @override
  String liveScanAddedItems(int count, String payer) {
    return '$count article(s) ajouté(s), payé(s) par $payer !';
  }

  @override
  String liveErrorScanningReceipt(String error) {
    return 'Erreur lors du scan du ticket : $error';
  }

  @override
  String get liveAddReceipt => 'Ajouter un ticket';

  @override
  String get liveTakePhoto => 'Prendre une photo';

  @override
  String get liveTakePhotoSubtitle =>
      'Scanner une tournée au pub ou une addition';

  @override
  String get liveChooseGallery => 'Choisir dans la galerie';

  @override
  String get liveChooseGallerySubtitle =>
      'Sélectionner une photo de ticket existante';

  @override
  String get liveScanTip =>
      'Conseil : Vérifiez toujours les articles scannés par rapport au total du ticket — les plis, reflets ou impressions pâles peuvent parfois fausser un chiffre. Appuyez sur un article pour le modifier.';

  @override
  String get liveAddRoundItem => 'Ajouter tournée / article';

  @override
  String get liveEditItem => 'Modifier l\'article';

  @override
  String get liveItemRoundHint => 'Article / Tournée (ex. 3 pintes, Canard)';

  @override
  String livePriceDiscountHint(String symbol) {
    return 'Prix ($symbol) — signe moins pour une remise';
  }

  @override
  String get livePaidByLabel => 'Payé par :';

  @override
  String liveErrorDeletingItem(String error) {
    return 'Erreur lors de la suppression : $error';
  }

  @override
  String liveRoundReceiptLabel(int count) {
    return 'Tournée / Ticket $count';
  }

  @override
  String liveErrorSavingItem(String error) {
    return 'Erreur lors de l\'enregistrement : $error';
  }

  @override
  String get liveCustomTipTitle => 'Pourboire / Service personnalisé';

  @override
  String liveErrorUpdatingTip(String error) {
    return 'Erreur lors de la mise à jour du pourboire : $error';
  }

  @override
  String liveBreakdownFor(String name) {
    return 'Détail pour $name';
  }

  @override
  String get liveTipServiceCharge => 'Pourboire / Service';

  @override
  String get liveAlreadyPaidOutOfPocket => 'Déjà avancé de sa poche';

  @override
  String get liveScanQrPayOnline => 'Scannez le QR pour payer en ligne';

  @override
  String get liveShareSettlementBreakdown =>
      'Partager le règlement et le détail';

  @override
  String get liveCopyText => 'Copier le texte';

  @override
  String get liveCloseTableTitle => 'Clôturer la table en direct ?';

  @override
  String get liveCloseTableContent =>
      'La clôture verrouille la note afin que plus personne ne puisse modifier les articles. Tout le monde pourra toujours voir les règlements finaux.';

  @override
  String liveErrorClosingSession(String error) {
    return 'Erreur lors de la clôture : $error';
  }

  @override
  String get liveCloseSessionButton => 'Clôturer la session';

  @override
  String get liveTableSplitTitle => 'Partage en direct';

  @override
  String get liveSessionNotFound =>
      'Cette session de table en direct est introuvable ou a expiré.';

  @override
  String get liveCloseSessionTooltip => 'Clôturer la session en direct';

  @override
  String get liveSessionClosed => 'Session clôturée';

  @override
  String liveSyncActive(String name) {
    return 'Synchro en direct active • Vous êtes $name';
  }

  @override
  String get liveHostModeSubtitle =>
      'Mode hôte • Scannez des tickets, ajoutez des tournées, modifiez et validez les paiements';

  @override
  String get liveGuestModeSubtitle =>
      'Mode invité • Sélectionnez vos articles ou ajoutez une tournée payée';

  @override
  String get liveShareCodePrompt =>
      'Partagez ce code pour que d\'autres rejoignent :';

  @override
  String get liveAddItem => 'Ajouter article';

  @override
  String liveUnassignedWarning(String amount) {
    return 'Articles non attribués : $amount — appuyez sur les prénoms sous chaque article.';
  }

  @override
  String get liveEmptyTableHint =>
      'La table est ouverte ! Ajoutez une tournée ou scannez un ticket quand vous êtes prêt.';

  @override
  String liveItemReceiptPaidBy(String receiptLabel, String payer) {
    return '$receiptLabel • Payé par $payer';
  }

  @override
  String liveErrorUpdatingItem(String error) {
    return 'Erreur lors de la mise à jour : $error';
  }

  @override
  String get liveServiceChargeTip => 'Service / Pourboire';

  @override
  String liveCustomCurrency(String symbol) {
    return 'Autre ($symbol)';
  }

  @override
  String get liveSettlementsTitle => 'Règlements en direct';

  @override
  String liveTotalLabel(String amount) {
    return 'Total : $amount';
  }

  @override
  String get liveAllSquare =>
      'Tout est équilibré ! Attribuez les articles ci-dessus pour voir qui doit à qui.';

  @override
  String liveTransferOwes(String from, String to) {
    return '$from doit à $to';
  }

  @override
  String get liveSettledTapDetails => 'Réglé • Appuyer pour les détails';

  @override
  String get liveTapForBreakdown => 'Appuyer pour détail, QR & partage';

  @override
  String liveErrorUpdatingSettlement(String error) {
    return 'Erreur lors de la mise à jour du règlement : $error';
  }

  @override
  String get livePaidVsShareBreakdown => 'Détail : Payé vs Part';

  @override
  String get liveShowPaymentQrButton =>
      'Afficher QR de paiement, résumé & partage';

  @override
  String get liveSaveToSavedBills => 'Enregistrer dans Factures enregistrées';

  @override
  String get liveUpdateSavedBill => 'Mettre à jour la facture enregistrée';

  @override
  String get liveScanningReceipt => 'Scan du ticket en cours...';

  @override
  String get myGroupsTitle => 'Mes voyages en groupe';

  @override
  String get myGroupsArchiveButton => 'Archives';

  @override
  String get myGroupsNewJoinButton => 'Nouveau / Rejoindre';

  @override
  String get myGroupsArchivedTitle => 'Voyages archivés';

  @override
  String myGroupsRenamedSuccess(String name) {
    return 'Groupe renommé en « $name ».';
  }

  @override
  String myGroupsErrorRenaming(String error) {
    return 'Erreur lors du renommage : $error';
  }

  @override
  String get myGroupsDeleteConfirmContent =>
      'Cela supprimera définitivement ce voyage clôturé et toutes ses dépenses des archives. Cette action est irréversible.';

  @override
  String get myGroupsDeletedSuccess => 'Voyage supprimé des archives.';

  @override
  String myGroupsErrorDeleting(String error) {
    return 'Erreur lors de la suppression : $error';
  }

  @override
  String get myGroupsErrorLoading => 'Erreur lors du chargement des groupes';

  @override
  String get myGroupsArchiveEmpty => 'Les archives sont vides.';

  @override
  String get myGroupsNoActiveTrips => 'Aucun voyage actif.';

  @override
  String get myGroupsUnknownTrip => 'Voyage inconnu';

  @override
  String myGroupsPinLabel(String pin) {
    return 'PIN : $pin';
  }

  @override
  String get myGroupsRenameTitle => 'Renommer le groupe';

  @override
  String get myGroupsDeleteTooltip => 'Supprimer le groupe';

  @override
  String get myGroupsRenameHint => 'Saisissez le nouveau nom du groupe';

  @override
  String get profileUnknownUser => 'Utilisateur inconnu';

  @override
  String get profileKeyNotFound => 'ERREUR : Clé introuvable';

  @override
  String get profileDbReset => 'Base réinitialisée (Veuillez vous déconnecter)';

  @override
  String get profileErrorLoading => 'Erreur lors du chargement du profil';

  @override
  String profileCopiedToClipboard(String type) {
    return '$type copié dans le presse-papiers';
  }

  @override
  String get profileDeleteAccountTitle => 'Supprimer le compte ?';

  @override
  String get profileDeleteAccountContent =>
      'Cela supprimera définitivement votre profil et vous retirera de tous les voyages actifs. Cette action est irréversible.';

  @override
  String get profileDeletePermanently => 'Supprimer définitivement';

  @override
  String get profileTitle => 'Profil et paramètres';

  @override
  String get profileDisplayName => 'Nom d\'affichage';

  @override
  String get profileRecoveryKey => 'Clé de récupération';

  @override
  String get profileRecoveryKeyHint =>
      'Conservez cette clé en lieu sûr. Vous en aurez besoin pour restaurer votre compte si vous changez de téléphone.';

  @override
  String get profileRegionCurrency => 'Région & Devise';

  @override
  String get profileBankDetails => 'Coordonnées bancaires';

  @override
  String get profileBankDetailsSubtitle =>
      'Gérer le compte pour recevoir de l\'argent';

  @override
  String get profileTermsTitle => 'Conditions & Avertissement';

  @override
  String get profileTermsSubtitle =>
      'Fonctionnement de QuidSplit & règles de paiement';

  @override
  String get profileAboutStudioSubtitle =>
      'Notre histoire, site web & autres applis';

  @override
  String get profileLogOut => 'Se déconnecter';

  @override
  String get profileDeleteAccount => 'Supprimer le compte';

  @override
  String quickSplitDefaultBillTitle(String date) {
    return 'Facture - $date';
  }

  @override
  String get quickSplitStartLiveTitle => 'Lancer une table en direct';

  @override
  String get quickSplitGoLive => 'En direct';

  @override
  String get quickSplitDefaultHost => 'Hôte';

  @override
  String get quickSplitReceiptOne => 'Ticket 1';

  @override
  String quickSplitErrorStartingLive(String error) {
    return 'Impossible de lancer la table en direct : $error';
  }

  @override
  String get quickSplitJoinLiveTitle => 'Rejoindre une table en direct';

  @override
  String get quickSplitTableCodeLabel => 'Code de table à 6 caractères';

  @override
  String get quickSplitTableCodeHint => 'ex. X7K9P2';

  @override
  String get quickSplitScanQr => 'Scanner QR';

  @override
  String get quickSplitYourNameLabel => 'Votre prénom';

  @override
  String get quickSplitYourNameHint => 'ex. Julie, Marc';

  @override
  String get quickSplitEnterCodeAndName =>
      'Saisissez le code de table et votre prénom.';

  @override
  String get quickSplitJoinButton => 'Rejoindre';

  @override
  String get quickSplitSaveBill => 'Enregistrer la facture';

  @override
  String quickSplitSavedSuccess(String title) {
    return '« $title » enregistré ! Suivez les paiements dans Factures enregistrées.';
  }

  @override
  String quickSplitErrorSavingBill(String error) {
    return 'Erreur lors de l\'enregistrement : $error';
  }

  @override
  String get quickSplitUpdatedSuccess => 'Facture enregistrée mise à jour !';

  @override
  String quickSplitErrorUpdatingBill(String error) {
    return 'Erreur lors de la mise à jour : $error';
  }

  @override
  String get quickSplitRenameSavedBill => 'Renommer la facture';

  @override
  String quickSplitRenamedSuccess(String title) {
    return 'Renommée en « $title ».';
  }

  @override
  String quickSplitErrorRenamingBill(String error) {
    return 'Erreur lors du renommage : $error';
  }

  @override
  String quickSplitErrorUpdatingPayment(String error) {
    return 'Erreur lors de la mise à jour du paiement : $error';
  }

  @override
  String get quickSplitStartNewBillTitle => 'Commencer une nouvelle facture ?';

  @override
  String get quickSplitClearBillTitle => 'Effacer la facture actuelle ?';

  @override
  String quickSplitStartNewBillContent(String title) {
    return 'Cela videra l\'écran pour une nouvelle facture. Votre facture « $title » restera enregistrée en toute sécurité.';
  }

  @override
  String get quickSplitClearBillContent =>
      'Cela supprimera tous les articles et réinitialisera la facture.';

  @override
  String get quickSplitNewBillButton => 'Nouvelle facture';

  @override
  String get quickSplitClearButton => 'Effacer';

  @override
  String get quickSplitNewReceiptScanned => 'Nouveau ticket scanné';

  @override
  String quickSplitFoundItemsPrompt(int count) {
    return '$count article(s) trouvé(s). Voulez-vous remplacer la facture actuelle ou y ajouter ces articles ?';
  }

  @override
  String get quickSplitAddToCurrent => 'Ajouter à l\'actuelle';

  @override
  String get quickSplitReplaceBill => 'Remplacer la facture';

  @override
  String quickSplitScannedItemsSuccess(int count) {
    return '$count article(s) scanné(s) ! Appuyez sur les prénoms sous chaque article pour attribuer.';
  }

  @override
  String get quickSplitScanReceipt => 'Scanner un ticket';

  @override
  String get quickSplitTakePhotoSubtitle =>
      'Utiliser l\'appareil photo pour scanner un ticket papier';

  @override
  String get quickSplitFriendNameHint => 'Prénom (ex. Julie, Marc)';

  @override
  String quickSplitAlreadyAtTable(String name) {
    return '$name est déjà à table.';
  }

  @override
  String get quickSplitItemNameHint =>
      'Nom de l\'article (ex. Pizza Margherita)';

  @override
  String quickSplitShareHeadingNamed(String title, String person) {
    return 'QuidSplit ($title) — Détail pour $person :';
  }

  @override
  String quickSplitShareHeadingDefault(String person) {
    return 'Détail de la facture QuidSplit pour $person :';
  }

  @override
  String quickSplitSplitWays(int count) {
    return ' (partagé en $count)';
  }

  @override
  String quickSplitShareTipLine(String amount) {
    return '- Service / Pourboire : $amount';
  }

  @override
  String quickSplitTotalToPay(String name, String amount) {
    return 'Total à payer à $name : $amount';
  }

  @override
  String quickSplitPersonShareTitle(String person) {
    return 'Part de $person';
  }

  @override
  String get quickSplitShareBreakdownWhatsapp =>
      'Partager le détail (WhatsApp / SMS)';

  @override
  String get quickSplitBreakdownCopied => 'Détail copié !';

  @override
  String get quickSplitSavedButton => 'Enregistrées';

  @override
  String get quickSplitStartNewBillTooltip => 'Nouvelle facture';

  @override
  String get quickSplitClearBillTooltip => 'Effacer la facture';

  @override
  String get quickSplitSavedBillFallback => 'Facture enregistrée';

  @override
  String get quickSplitUnsavedEdits =>
      'Modifications non enregistrées — appuyez sur « Enregistrer » ci-dessous';

  @override
  String get quickSplitSyncedLive =>
      'Synchronisé avec la table Live • Les paiements s\'actualisent en direct';

  @override
  String get quickSplitSavedInHistory =>
      'Enregistrée dans l\'historique • Les coches de paiement sont synchronisées';

  @override
  String get quickSplitJoinLive => 'Rejoindre Live';

  @override
  String get quickSplitPeopleAtTable => 'Personnes à table';

  @override
  String get quickSplitUnassignedTip =>
      'Conseil : Vérifiez toujours les articles scannés par rapport au total du ticket — les plis ou reflets peuvent parfois fausser un chiffre.';

  @override
  String get quickSplitEmptyHint =>
      'Scannez un ticket papier, ajoutez des articles manuellement ou appuyez sur En direct pour ouvrir une table partagée.';

  @override
  String get quickSplitSummaryTitle => 'Résumé du partage';

  @override
  String get quickSplitPaidTapBreakdown => 'Payé • Appuyer pour le détail';

  @override
  String get quickSplitTapQrWhatsapp => 'Appuyer pour QR & détail WhatsApp';

  @override
  String get quickSplitNothingAssigned => 'Rien d\'attribué pour l\'instant';

  @override
  String get quickSplitSaveChanges => 'Enregistrer les modifications';

  @override
  String get quickSplitSupportTitle => 'On vous a évité les calculs au pub ?';

  @override
  String get quickSplitSupportSubtitle =>
      'Gardez QuidSplit sans pub — offrez une pinte au créateur';

  @override
  String get quickSplitScanTableQrTitle => 'Scanner le QR de la table';

  @override
  String get quickSplitScanTableQrHint =>
      'Pointez votre caméra vers le QR code de table QuidSplit de l\'hôte.';

  @override
  String get quickSplitBillNameHint =>
      'Nom de la facture (ex. Resto, Soirée Pub)';

  @override
  String get savedBillsDeleteConfirmContent =>
      'Cela supprimera définitivement cette facture enregistrée de votre historique. Cette action est irréversible.';

  @override
  String get savedBillsDeletedSuccess => 'Facture enregistrée supprimée.';

  @override
  String savedBillsErrorDeleting(String error) {
    return 'Erreur lors de la suppression : $error';
  }

  @override
  String get savedBillsNoFriendsAssigned => 'Aucun ami attribué';

  @override
  String savedBillsAllSettled(int paid, int total) {
    return 'Tout réglé ($paid/$total)';
  }

  @override
  String get savedBillsTitle => 'Factures enregistrées';

  @override
  String savedBillsErrorLoading(String error) {
    return 'Erreur lors du chargement : $error';
  }

  @override
  String get savedBillsEmptyTitle => 'Aucune facture enregistrée.';

  @override
  String get savedBillsEmptySubtitle =>
      'Partagez un ticket et appuyez sur « Enregistrer la facture » pour suivre qui vous a remboursé.';

  @override
  String savedBillsMeta(String date, int items, int people) {
    return '$date • $items art. • $people pers.';
  }

  @override
  String get savedBillsDeleteTooltip => 'Supprimer la facture enregistrée';

  @override
  String get supportTipCoffeeTitle => 'Offrir un café';

  @override
  String get supportTipCoffeeSubtitle =>
      'Pour alimenter une session de code nocturne';

  @override
  String get supportTipPintTitle => 'Offrir une pinte UK';

  @override
  String get supportTipPintSubtitle => 'Santé de la part de PaG Studio !';

  @override
  String get supportTipMealTitle => 'Offrir un repas';

  @override
  String get supportTipMealSubtitle =>
      'Aide à financer serveurs et mises à jour';

  @override
  String get supportPurchaseError => 'L\'achat n\'a pas pu être finalisé.';

  @override
  String get supportStoreNotReady =>
      'Les pourboires du store sont en cours de configuration. Merci pour votre soutien !';

  @override
  String get supportCheckoutError =>
      'Impossible de démarrer le paiement pour le moment.';

  @override
  String get supportThankYouTitle => 'Merci !';

  @override
  String get supportThankYouMessage =>
      'Votre soutien compte énormément pour un développeur indépendant et aide à garder QuidSplit totalement gratuit et sans publicité pour tous.';

  @override
  String get supportYouAreWelcome => 'Avec plaisir !';

  @override
  String get supportTitle => 'Soutenir QuidSplit';

  @override
  String get supportNoAdsTitle => 'Sans pub. Sans abonnement.';

  @override
  String get supportParagraph1 =>
      'QuidSplit est développé par un créateur indépendant avec une promesse simple : pas de pubs intrusives, pas de compte obligatoire et pas de mur payant quand vous voulez juste partager une addition entre amis.';

  @override
  String get supportParagraph2 =>
      'Nous pouvons garder l\'application totalement sans publicité grâce aux pourboires volontaires d\'utilisateurs comme vous. Si QuidSplit vous a fait gagner du temps aujourd\'hui, vous pouvez offrir un café, une pinte ou un repas ci-dessous.';

  @override
  String get supportChooseTip => 'Choisir un pourboire';

  @override
  String get supportDisclaimer =>
      'Il s\'agit d\'un pourboire unique 100 % facultatif traité via votre compte app store. Il ne débloque aucune fonction supplémentaire et ne crée aucun abonnement.';

  @override
  String termsErrorSaving(String error) {
    return 'Erreur lors de l\'enregistrement : $error';
  }

  @override
  String get termsCardDisclaimerTitle =>
      'Conditions d\'utilisation & Avertissement';

  @override
  String get termsCardDisclaimerBody =>
      'QuidSplit (par PaG Studio) est strictement un calculateur de partage d\'addition et un générateur de QR/liens. Nous ne sommes ni une banque ni un établissement de paiement et ne détenons, recevons ou traitons jamais vos fonds directement.';

  @override
  String get termsCard1Title => '1. Partage rapide (OCR & détaillé)';

  @override
  String get termsCard1Body =>
      'Scannez des tickets papier ou saisissez les articles manuellement, attribuez plats et boissons aux convives et calculez les pourboires proportionnels. La reconnaissance de texte fonctionne localement sur votre appareil et les remboursements se font hors de QuidSplit via votre appli bancaire ou lien de paiement.';

  @override
  String get termsCard2Title => '2. Virement bancaire gratuit (QR / Lien)';

  @override
  String get termsCard2Body =>
      'QuidSplit génère un QR code ou un lien pour des virements directs sans limite de montant ni d\'utilisation. Pour utiliser cette fonction, vous devez disposer d\'un compte Revolut, Monzo, Starling Bank ou PayPal, car ces prestataires exécutent le virement hors de notre appli.';

  @override
  String get termsCard3Title => '3. Voyages en groupe & Coordonnées bancaires';

  @override
  String get termsCard3Body =>
      'Voyages en groupe suit les dépenses communes et calcule qui doit combien à qui. Les règlements finaux s\'effectuent hors de QuidSplit — via Revolut, Monzo, Starling Bank, PayPal ou un virement classique dans votre appli bancaire. Pour faciliter les virements, l\'appli peut afficher les coordonnées bancaires du bénéficiaire (uniquement s\'il les a enregistrées dans son profil).';

  @override
  String termsVersionFooter(String version) {
    return 'Conditions Version $version • PaG Studio • Créé au Royaume-Uni 🇬🇧';
  }

  @override
  String get termsHeaderReadOnlySubtitle => 'COMMENT FONCTIONNE QUIDSPLIT';

  @override
  String get termsHeaderAcceptSubtitle =>
      'VEUILLEZ LIRE ET ACCEPTER POUR CONTINUER';

  @override
  String get termsCheckboxLabel =>
      'Je comprends le fonctionnement de QuidSplit et j\'accepte les conditions ci-dessus.';

  @override
  String get termsAcceptContinueButton => 'Accepter et continuer';

  @override
  String get welcomeEnterDisplayName =>
      'Veuillez saisir votre nom d\'affichage.';

  @override
  String get welcomeEnterRecoveryKey =>
      'Veuillez saisir votre clé de récupération.';

  @override
  String get welcomeRestoreAccountTitle => 'Restaurer le compte';

  @override
  String get welcomeTitle => 'Bienvenue';

  @override
  String get welcomeRestoreSubtitle =>
      'Collez votre clé de récupération à 16 caractères.';

  @override
  String get welcomeSubtitle => 'Comment vos amis doivent-ils vous appeler ?';

  @override
  String get welcomeDisplayNameHint => 'Nom d\'affichage (ex. Paul)';

  @override
  String get welcomeRestoreButton => 'Restaurer';

  @override
  String get welcomeCreateNewAccount =>
      'Je n\'ai pas de clé. Créer un nouveau compte.';

  @override
  String get welcomeRestoreViaKey =>
      'Vous avez déjà un compte ? Restaurer avec une clé';

  @override
  String get supportBannerDefaultTitle => 'Vous appréciez QuidSplit sans pub ?';

  @override
  String get supportBannerDefaultSubtitle =>
      'Offrez un café ou une pinte au créateur indépendant';

  @override
  String get profileLanguageTitle => 'Langue';

  @override
  String get profileSelectLanguageTitle => 'Choisir la langue';
}
