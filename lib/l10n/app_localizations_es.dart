// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'QuidSplit';

  @override
  String get aboutStudioTitle => 'Acerca de PaG Studio';

  @override
  String get aboutCouldNotOpenLink => 'No se pudo abrir el enlace';

  @override
  String get aboutViewOnAppStore => 'Ver en App Store';

  @override
  String get aboutGetItOnGooglePlay => 'Disponible en Google Play';

  @override
  String get aboutStudioSubtitle =>
      'Estudio independiente móvil y web · Reino Unido';

  @override
  String get aboutStudioDescription =>
      'PaG Studio crea aplicaciones prácticas que priorizan la privacidad para simplificar el día a día. Sin distracciones ni registros innecesarios — solo herramientas fiables hechas con esmero.';

  @override
  String get aboutVisitWebsite => 'Visitar pagstudio.app';

  @override
  String get aboutOurOtherApps => 'Nuestras otras apps';

  @override
  String get aboutVintageOrganizerSubtitle =>
      'Organizador personal clásico y notas';

  @override
  String get aboutVintageOrganizerDescription =>
      'Un organizador digital atemporal que combina agenda de contactos, calendario y un completo cuaderno con escáner OCR y listas de la compra — diseñado con estilo clásico.';

  @override
  String get aboutPantryMasterSubtitle =>
      'Despensa inteligente, compras y escáner de ingredientes';

  @override
  String get aboutPantryMasterDescription =>
      'Controla tus provisiones, comparte listas de la compra familiares en tiempo real y escanea códigos de barras o etiquetas de ingredientes para obtener información de salud y seguridad al instante.';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get historyTitle => 'Historial de cuentas';

  @override
  String get historyLoginRequired => 'Inicia sesión para ver tu historial.';

  @override
  String get historyFilterAll => 'Todo';

  @override
  String get historyFilterQuickSplit => 'División rápida';

  @override
  String get historyFilterGroupTrips => 'Viajes en grupo';

  @override
  String get historyFilterTransfers => 'Transferencias';

  @override
  String historyAllPaid(int paid, int total) {
    return 'Todo pagado ($paid/$total)';
  }

  @override
  String historyPartialPaid(int paid, int total, String amount) {
    return '$paid/$total pagados • falta $amount';
  }

  @override
  String historyQuickBillSplitSubtitle(String date) {
    return 'División rápida • $date';
  }

  @override
  String get historyDefaultGroupTrip => 'Viaje en grupo';

  @override
  String get historyOpenTrip => 'Viaje abierto';

  @override
  String get historySettled => 'Saldado';

  @override
  String historyPendingCount(int count) {
    return '$count pendientes';
  }

  @override
  String historyGroupTripsSubtitle(String date) {
    return 'Viajes en grupo • $date';
  }

  @override
  String historyProviderQrTransfer(String provider) {
    return 'Transferencia QR ($provider)';
  }

  @override
  String get historyDirectQrTransfer => 'Transferencia QR directa';

  @override
  String historyFreeBankTransferSubtitle(String date) {
    return 'Transferencia bancaria gratis • $date';
  }

  @override
  String get historyQrGenerated => 'QR generado';

  @override
  String historyDeleteGroupConfirm(String title) {
    return 'Esto eliminará permanentemente el grupo saldado «$title» y sus gastos del historial y del archivo. Esta acción no se puede deshacer.';
  }

  @override
  String historyDeleteQuickSplitConfirm(String title) {
    return '¿Eliminar «$title» de tus cuentas guardadas y del historial?';
  }

  @override
  String historyDeleteTransferConfirm(String title) {
    return '¿Eliminar «$title» de tu historial de transferencias?';
  }

  @override
  String historyDeleteTitle(String title) {
    return '¿Eliminar «$title»?';
  }

  @override
  String get historyEntryDeleted => 'Entrada eliminada del historial.';

  @override
  String historyErrorDeleting(String error) {
    return 'Error al eliminar la entrada: $error';
  }

  @override
  String get historyEmptyTitle => 'Aún no hay nada aquí.';

  @override
  String get historyEmptySubtitle =>
      'Las cuentas rápidas guardadas, viajes en grupo y transferencias QR aparecerán aquí.';

  @override
  String get historyDeleteTooltip => 'Eliminar entrada';

  @override
  String get lockSecuredConnection => 'Conexión segura';

  @override
  String get lockAuthenticating => 'Autenticando...';

  @override
  String get lockLocalizedReason => 'Autentícate para acceder a QuidSplit';

  @override
  String get lockAuthError => 'Error de autenticación. Inténtalo de nuevo.';

  @override
  String get lockAuthFailed => 'Autenticación fallida. Inténtalo de nuevo.';

  @override
  String get lockTitle => 'QuidSplit bloqueado';

  @override
  String get lockUnlockButton => 'Desbloquear';

  @override
  String get commonRemove => 'Quitar';

  @override
  String commonError(String error) {
    return 'Error: $error';
  }

  @override
  String bankTitle(String regionCode) {
    return 'Datos bancarios ($regionCode)';
  }

  @override
  String get bankSafeTitle => '100 % seguro';

  @override
  String get bankSafeDescription =>
      'QuidSplit nunca toca tu dinero. Tus datos solo se muestran a los miembros de tus grupos para que puedan copiar tus datos de transferencia o escanear tu código QR de pago.';

  @override
  String bankYourDetailsTitle(String flag, String regionCode) {
    return 'Tus datos de cobro ($flag $regionCode)';
  }

  @override
  String get bankEditButton => 'Editar / Añadir enlace de pago';

  @override
  String get bankRemoveButton => 'Eliminar datos de pago';

  @override
  String get bankInstantLinkTitle =>
      'Enlace de pago instantáneo para QR (Opcional)';

  @override
  String get bankInstantLinkSubtitle =>
      'Elige tu proveedor y pega tu enlace de pago para generar un código QR escaneable.';

  @override
  String bankProviderLinkLabel(String provider) {
    return 'Enlace de pago de $provider';
  }

  @override
  String get bankSaveButton => 'Guardar datos de forma segura';

  @override
  String bankInvalidProviderLink(String provider) {
    return 'Introduce un enlace válido de $provider.';
  }

  @override
  String get bankEnterUkOrLink =>
      'Introduce tus datos bancarios del Reino Unido o un enlace de pago para guardar.';

  @override
  String get bankSortCodeLengthError => 'El Sort Code debe tener 6 dígitos.';

  @override
  String get bankAccountNumberLengthError =>
      'El número de cuenta debe tener 8 dígitos.';

  @override
  String get bankEnterPlOrLink =>
      'Introduce tu teléfono BLIK, número de cuenta o enlace de pago.';

  @override
  String get bankBlikLengthError =>
      'El teléfono BLIK debe tener 9 dígitos (ej. 600123456).';

  @override
  String get bankNrbLengthError =>
      'El número de cuenta polaco (NRB) debe tener 26 dígitos.';

  @override
  String get bankEnterEuOrLink =>
      'Introduce tu IBAN o un enlace de pago para guardar.';

  @override
  String get bankIbanInvalidError =>
      'Introduce un IBAN válido (ej. DE89370400440532013000).';

  @override
  String get bankDetailsSaved => 'Datos de pago guardados de forma segura.';

  @override
  String bankErrorSaving(String error) {
    return 'Error al guardar: $error';
  }

  @override
  String get bankRemoveDialogTitle => '¿Eliminar datos de pago?';

  @override
  String get bankRemoveDialogContent =>
      'Esto eliminará permanentemente tus datos bancarios y enlace de pago para esta región de la base de datos. Puedes volver a añadirlos en cualquier momento.';

  @override
  String get bankDetailsRemoved => 'Datos de pago eliminados.';

  @override
  String get bankSummarySortCode => 'SORT CODE';

  @override
  String get bankSummaryAccountNumber => 'NÚMERO DE CUENTA';

  @override
  String get bankSummaryBlikPhone => 'TELÉFONO BLIK';

  @override
  String get bankSummaryNrb => 'NÚMERO DE CUENTA (NRB)';

  @override
  String get bankSummaryAccountHolder => 'TITULAR DE LA CUENTA';

  @override
  String get bankSummaryIban => 'IBAN (SEPA)';

  @override
  String bankSummaryProviderLink(String provider) {
    return 'ENLACE DE PAGO $provider (QR)';
  }

  @override
  String get bankPlSectionTitle => 'BLIK y transferencia polaca';

  @override
  String get bankBlikPhoneLabel => 'Número de teléfono para BLIK';

  @override
  String get bankNrbLabel => 'Número de cuenta NRB (Opcional)';

  @override
  String get bankNrbHint => '26 dígitos';

  @override
  String get bankEuSectionTitle => 'Transferencia SEPA (IBAN)';

  @override
  String get bankAccountHolderLabel => 'Nombre del titular de la cuenta';

  @override
  String get bankAccountHolderHint => 'ej. Juan Pérez';

  @override
  String get bankIbanLabel => 'IBAN';

  @override
  String get bankUkSectionTitle => 'Transferencia bancaria UK (Opcional)';

  @override
  String get bankSortCodeLabel => 'Sort Code';

  @override
  String get bankAccountNumberLabel => 'Número de cuenta';

  @override
  String get transferSessionRestart =>
      'Sesión no encontrada. Reinicia la aplicación.';

  @override
  String transferDbError(String error) {
    return 'Error de conexión a la base de datos: $error';
  }

  @override
  String get transferSessionNotFound => 'Sesión de usuario no encontrada.';

  @override
  String get transferNoPaymentDetails =>
      'No se encontraron datos de pago. Añade tu enlace de pago, teléfono BLIK o IBAN en Perfil y ajustes -> Datos bancarios.';

  @override
  String get transferEnterAmount => 'Introduce un importe.';

  @override
  String get transferEnterValidAmount => 'Introduce un importe válido.';

  @override
  String get transferNoDetailsSet => 'Sin datos de pago configurados';

  @override
  String transferActiveLinkProvider(String provider) {
    return 'Enlace activo: $provider';
  }

  @override
  String get transferActivePaymentLink => 'Enlace de pago activo';

  @override
  String get transferActiveSepaIban => 'IBAN SEPA activo (QR EPC)';

  @override
  String transferActiveBlik(String phone) {
    return 'BLIK activo: $phone';
  }

  @override
  String transferTitle(String regionCode) {
    return 'Transferencia a amigos ($regionCode)';
  }

  @override
  String get transferHistoryButton => 'Historial';

  @override
  String get transferHeading => 'Transferencia bancaria gratis';

  @override
  String get transferSubheading =>
      'Transferencia directa mediante tus datos guardados. Sin límites, sin comisiones.';

  @override
  String get transferUnlimited => 'Ilimitado';

  @override
  String transferAmountLabel(String symbol) {
    return 'Importe ($symbol)';
  }

  @override
  String get transferGenerateQrButton => 'Generar código QR gratis';

  @override
  String get transferScanSepaQr => 'Escanear con app bancaria UE (SEPA QR)';

  @override
  String get transferScanCamera => 'Escanear con la cámara del móvil';

  @override
  String get transferBlikPhoneTitle => 'BLIK na telefon';

  @override
  String get transferBlikCopied => '¡Teléfono BLIK copiado!';

  @override
  String get transferCopyPhone => 'Copiar teléfono';

  @override
  String get transferAmountCopied => '¡Importe copiado!';

  @override
  String get transferCopyAmount => 'Copiar importe';

  @override
  String get transferZeroCommission =>
      '0 % de comisión. Transferencia al instante.';

  @override
  String transferCurrencyLabel(String currency) {
    return 'Moneda: $currency';
  }

  @override
  String get transferDoneReset => 'Listo / Reiniciar';

  @override
  String get transferDeleteDialogTitle => '¿Eliminar transferencia?';

  @override
  String get transferDeleteDialogContent =>
      '¿Quitar esta transferencia QR de tu historial?';

  @override
  String get transferHistoryTitle => 'Historial de transferencias';

  @override
  String get transferHistoryLoginRequired =>
      'Inicia sesión para ver el historial de transferencias.';

  @override
  String get transferHistoryLoadError => 'Error al cargar las transferencias.';

  @override
  String get transferHistoryEmpty => 'Aún no hay transferencias QR.';

  @override
  String get transferDeleteTooltip => 'Eliminar transferencia';

  @override
  String get commonUnknown => 'Desconocido';

  @override
  String get commonAdd => 'Añadir';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonShare => 'Compartir';

  @override
  String get groupCurrencyGbp => 'Libra esterlina (£)';

  @override
  String get groupCurrencyPln => 'Złoty polaco (zł)';

  @override
  String get groupCurrencyEur => 'Euro (€)';

  @override
  String get groupTripCurrency => 'Moneda del viaje';

  @override
  String groupErrorUpdatingCurrency(String error) {
    return 'Error al actualizar la moneda: $error';
  }

  @override
  String groupPersonAdded(String name) {
    return '¡$name añadido/a al grupo!';
  }

  @override
  String groupErrorAddingPerson(String error) {
    return 'Error al añadir persona: $error';
  }

  @override
  String get groupAddPerson => 'Añadir persona';

  @override
  String get groupAddPersonHint =>
      'Añade a alguien que no tenga la app. Podrás asignarle gastos más tarde.';

  @override
  String get groupFriendNameLabel => 'Nombre (ej. Ana)';

  @override
  String get groupAddNewExpense => 'Añadir nuevo gasto';

  @override
  String get groupExpenseWhatForHint => '¿Concepto? (ej. Pizza, Taxi)';

  @override
  String get groupWhoPaid => '¿Quién pagó?';

  @override
  String groupErrorAddingExpense(String error) {
    return 'Error al añadir el gasto: $error';
  }

  @override
  String get groupEditDeleteExpense => 'Editar / Eliminar gasto';

  @override
  String get groupExpenseWhatFor => '¿Concepto?';

  @override
  String get groupExpenseDeleted => 'Gasto eliminado correctamente';

  @override
  String groupErrorDeletingExpense(String error) {
    return 'Error al eliminar el gasto: $error';
  }

  @override
  String get groupExpenseUpdated => 'Gasto actualizado correctamente';

  @override
  String groupErrorUpdatingExpense(String error) {
    return 'Error al actualizar el gasto: $error';
  }

  @override
  String get groupSettledSuccess => '¡Grupo saldado correctamente!';

  @override
  String groupErrorSettling(String error) {
    return 'Error al saldar el grupo: $error';
  }

  @override
  String get groupUserNoAccount => 'Este usuario no tiene cuenta.';

  @override
  String groupNoBankDetails(String name) {
    return 'No hay datos bancarios guardados para $name.';
  }

  @override
  String groupShareSettlementHeader(String amount, String name) {
    return 'Liquidación QuidSplit: $amount a $name.';
  }

  @override
  String groupSharePayOnline(String link) {
    return 'Pagar online: $link';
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
    return 'Cuenta: $account';
  }

  @override
  String groupPayUser(String name) {
    return 'Pagar a $name';
  }

  @override
  String get groupBlikHeading => 'BLIK NA TELEFON';

  @override
  String get groupBlikPhoneCopied => '¡Teléfono BLIK copiado!';

  @override
  String get groupNrbCopied => '¡NRB copiado!';

  @override
  String get groupSepaEpcQrCode => 'Código QR SEPA EPC';

  @override
  String get groupIbanCopied => '¡IBAN copiado!';

  @override
  String get groupCopySortCode => 'Copiar Sort Code';

  @override
  String get groupSortCodeCopied => '¡Sort Code copiado!';

  @override
  String get groupCopyAccountNumber => 'Copiar número de cuenta';

  @override
  String get groupAccountNumberCopied => '¡Número de cuenta copiado!';

  @override
  String get groupCopyForWhatsapp => 'Copiar para WhatsApp / SMS';

  @override
  String get groupPaymentMessageCopied =>
      '¡Mensaje de pago copiado! Pégalo en WhatsApp o SMS.';

  @override
  String groupSummaryHeadingName(String tripName) {
    return 'QuidSplit — $tripName';
  }

  @override
  String groupSummaryHeadingPin(String pin) {
    return 'QuidSplit — Resumen del viaje (PIN: $pin)';
  }

  @override
  String groupSummaryTotalSpent(String amount, String people) {
    return 'Total gastado: $amount ($people)';
  }

  @override
  String groupSummaryPerPerson(String amount) {
    return 'Por persona: $amount';
  }

  @override
  String get groupSummaryWhoPaid => 'Quién pagó:';

  @override
  String get groupSummaryFinalSettlement => 'Liquidación final:';

  @override
  String get groupSummaryEveryoneEven =>
      '¡Todos están en paz — no hacen falta transferencias!';

  @override
  String get groupSummaryPaidSuffix => ' (Pagado)';

  @override
  String groupErrorSharingSummary(String error) {
    return 'Error al compartir el resumen: $error';
  }

  @override
  String get groupTotalSpentLabel => 'TOTAL GASTADO';

  @override
  String groupExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gastos',
      one: '1 gasto',
    );
    return '$_temp0';
  }

  @override
  String get groupPerPersonLabel => 'POR PERSONA';

  @override
  String groupPersonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String get groupWhoPaidWhat => 'Quién pagó qué';

  @override
  String get groupFinalSettlement => 'Liquidación final';

  @override
  String get groupSettledEven => '¡Grupo saldado! Todos están en paz.';

  @override
  String groupMustPay(String fromName, String toName) {
    return '$fromName debe pagar a $toName';
  }

  @override
  String get groupPaymentDetailsTooltip => 'Datos de pago';

  @override
  String get groupAddExpense => 'Añadir gasto';

  @override
  String get groupSettleUpButton => 'Saldar grupo';

  @override
  String groupOnlyAdminCanSettle(String adminName) {
    return 'Solo el administrador del grupo ($adminName) puede saldar y cerrar este viaje.';
  }

  @override
  String get groupDashboardTitle => 'Panel del grupo';

  @override
  String get groupErrorLoadingData => 'Error al cargar los datos del grupo.';

  @override
  String get groupNotFound => 'Grupo no encontrado.';

  @override
  String get groupPinLabel => 'PIN del grupo';

  @override
  String groupAdminBadge(String adminName, String currencyCode) {
    return 'Admin: $adminName • $currencyCode';
  }

  @override
  String get groupSettledClosedBadge => 'SALDADO Y CERRADO';

  @override
  String get groupErrorLoadingExpenses => 'Error al cargar los gastos.';

  @override
  String get groupNoExpensesYet => 'Aún no hay gastos. ¡Añade el primero!';

  @override
  String get groupCannotEditSettled =>
      'No se pueden editar gastos en un grupo saldado.';

  @override
  String groupPaidByTapToEdit(String name) {
    return 'Pagado por: $name (Toca para editar)';
  }

  @override
  String groupPaidBy(String name) {
    return 'Pagado por: $name';
  }

  @override
  String get gatewayEnterGroupName => 'Introduce un nombre para tu grupo.';

  @override
  String gatewayGroupCreated(String groupName) {
    return '¡Grupo «$groupName» creado correctamente!';
  }

  @override
  String get gatewayPinLengthError =>
      'El PIN debe tener exactamente 6 caracteres.';

  @override
  String get gatewayJoinedSuccess => '¡Te has unido al grupo!';

  @override
  String get gatewayTitle => 'Configurar grupo';

  @override
  String get gatewayStartNewGroup => 'Crear un nuevo grupo';

  @override
  String get gatewayStartNewGroupSubtitle =>
      'Ponle un nombre a tu viaje o salida para encontrarlo fácilmente más tarde.';

  @override
  String get gatewayGroupNameHint => 'ej. España 2026, Viernes de pub...';

  @override
  String get gatewayCreateButton => 'Crear nuevo grupo';

  @override
  String get gatewayOrDivider => 'O';

  @override
  String get gatewayJoinExistingGroup => 'Unirse a un grupo existente';

  @override
  String get gatewayJoinExistingSubtitle =>
      'Introduce el PIN de 6 caracteres proporcionado por el creador del grupo.';

  @override
  String get gatewayJoinButton => 'Unirse al grupo';

  @override
  String get homeSelectRegionCurrency => 'Seleccionar región y moneda';

  @override
  String get homeHeroTitle => '¿Qué necesitas hacer hoy?';

  @override
  String get homeHeroSubtitle =>
      'Elige cómo quieres dividir cuentas o saldar gastos hoy.';

  @override
  String get homeQuickSplitBadge => 'OCR • ARTÍCULO POR ARTÍCULO';

  @override
  String get homeQuickSplitTitle => 'División rápida';

  @override
  String get homeQuickSplitSubtitle =>
      'Escanea un ticket, asigna platos y bebidas, añade propina y comparte desgloses por QR.';

  @override
  String get homeTransferBadge => '0 % COMISIÓN • ILIMITADO';

  @override
  String get homeTransferTitle => 'Transferencia bancaria gratis';

  @override
  String get homeTransferSubtitle =>
      'Genera un código QR instantáneo con Revolut, Starling, Monzo o PayPal.';

  @override
  String get homeGroupsBadge => 'COMPARTIDO • ILIMITADO';

  @override
  String get homeGroupsTitle => 'Viajes en grupo';

  @override
  String get homeGroupsSubtitle =>
      'Crea o únete a un grupo para rondas, vacaciones y gastos compartidos.';

  @override
  String get homeHistoryBadge => 'TODO EN UNO • REGISTRO';

  @override
  String get homeHistoryTitle => 'Historial de cuentas';

  @override
  String get homeHistorySubtitle =>
      'Consulta todas tus cuentas guardadas, viajes y transferencias QR en un solo lugar.';

  @override
  String get homeFooterCredit => 'PaG Studio • Hecho en Reino Unido 🇬🇧';

  @override
  String get homeHeaderTagline => 'CUENTAS CLARAS Y RÁPIDAS';

  @override
  String get commonContinue => 'Continuar';

  @override
  String get commonApply => 'Aplicar';

  @override
  String get liveTableCurrency => 'Moneda de la mesa';

  @override
  String liveErrorUpdatingCurrency(String error) {
    return 'No se pudo actualizar la moneda: $error';
  }

  @override
  String liveShareHeader(String title, String code) {
    return 'QuidSplit Live — $title (Código: $code)';
  }

  @override
  String liveShareTransfer(String from, String to, String amount) {
    return 'Transferencia: $from debe a $to $amount';
  }

  @override
  String liveShareItemsBreakdown(String name) {
    return 'Desglose de artículos para $name:';
  }

  @override
  String liveShareTipShare(String amount) {
    return '- Parte de propina / servicio: $amount';
  }

  @override
  String liveSharePaidOutOfPocket(String amount) {
    return '- Pagado de su bolsillo: $amount';
  }

  @override
  String get liveShareWhoOwesWhom => 'Quién debe a quién:';

  @override
  String get liveSharePaidVsShare => 'Pagado vs. Parte:';

  @override
  String liveSharePersonPaidVsShare(String person, String paid, String share) {
    return '- $person: Pagado $paid | Parte $share';
  }

  @override
  String liveSharePayHostOnline(String hostName, String link) {
    return 'Pagar a $hostName online: $link';
  }

  @override
  String get liveSepaBankTransferQr => 'Transferencia SEPA QR (EPC)';

  @override
  String get liveAddOneItemBeforeSave =>
      'Añade al menos un artículo antes de guardar la cuenta.';

  @override
  String liveSavedToSavedBills(String title) {
    return '¡«$title» guardado en Cuentas guardadas!';
  }

  @override
  String liveUpdatedInSavedBills(String title) {
    return '¡«$title» actualizado en Cuentas guardadas!';
  }

  @override
  String liveErrorSavingBill(String error) {
    return 'No se pudo guardar la cuenta: $error';
  }

  @override
  String liveInviteShareText(String title, String code) {
    return '¡Únete a nuestra cuenta en directo «$title» en QuidSplit!\nCódigo de mesa: $code';
  }

  @override
  String liveTableCodeTitle(String code) {
    return 'Código de mesa: $code';
  }

  @override
  String get liveInviteDescription =>
      'Tus amigos pueden introducir este código en QuidSplit para marcar sus propios artículos en directo.';

  @override
  String get liveShareTableCode => 'Compartir código de mesa';

  @override
  String get liveCopyCode => 'Copiar código';

  @override
  String get liveTableCodeCopied => '¡Código de mesa copiado!';

  @override
  String liveSettlementAndPay(String hostName) {
    return 'Liquidación y pagar a $hostName';
  }

  @override
  String get liveScanQrPaymentLink =>
      'Escanea el código QR para abrir el enlace de pago';

  @override
  String get livePaidVsShareSummary => 'Resumen: Pagado vs. Parte';

  @override
  String livePaidAndShareRow(String paid, String share) {
    return 'Pagado $paid • Parte $share';
  }

  @override
  String get liveShareSettlementDetails => 'Compartir liquidación y detalles';

  @override
  String get liveCopySettlementText => 'Copiar texto de liquidación';

  @override
  String get liveSettlementCopied => '¡Liquidación copiada!';

  @override
  String get liveWhoPaidReceiptTitle => '¿Quién pagó este ticket?';

  @override
  String get liveWhoPaidReceiptSubtitle =>
      'Selecciona quién pagó esta ronda / ticket para calcular las liquidaciones automáticamente:';

  @override
  String get liveOrTypeAnotherName => 'O escribe otro nombre';

  @override
  String get liveScanNoItemsError =>
      'No se pudieron leer los artículos con claridad. Prueba con mejor luz o añádelos manualmente.';

  @override
  String liveScanAddedItems(int count, String payer) {
    return '¡Se añadieron $count artículo(s) pagados por $payer!';
  }

  @override
  String liveErrorScanningReceipt(String error) {
    return 'Error al escanear el ticket: $error';
  }

  @override
  String get liveAddReceipt => 'Añadir ticket';

  @override
  String get liveTakePhoto => 'Hacer una foto';

  @override
  String get liveTakePhotoSubtitle =>
      'Escanea una ronda de pub o cuenta de restaurante';

  @override
  String get liveChooseGallery => 'Elegir de la galería';

  @override
  String get liveChooseGallerySubtitle =>
      'Selecciona una foto de ticket existente';

  @override
  String get liveScanTip =>
      'Consejo: Comprueba siempre los artículos escaneados con el total del ticket — los pliegues, brillos o tinta tenue pueden leer mal algún dígito. Toca cualquier artículo para editarlo.';

  @override
  String get liveAddRoundItem => 'Añadir ronda / artículo';

  @override
  String get liveEditItem => 'Editar artículo';

  @override
  String get liveItemRoundHint => 'Artículo / Ronda (ej. 3 cañas, Pato)';

  @override
  String livePriceDiscountHint(String symbol) {
    return 'Precio ($symbol) — usa menos para descuento';
  }

  @override
  String get livePaidByLabel => 'Pagado por:';

  @override
  String liveErrorDeletingItem(String error) {
    return 'Error al eliminar el artículo: $error';
  }

  @override
  String liveRoundReceiptLabel(int count) {
    return 'Ronda / Ticket $count';
  }

  @override
  String liveErrorSavingItem(String error) {
    return 'Error al guardar el artículo: $error';
  }

  @override
  String get liveCustomTipTitle => 'Propina / Servicio personalizado';

  @override
  String liveErrorUpdatingTip(String error) {
    return 'Error al actualizar la propina: $error';
  }

  @override
  String liveBreakdownFor(String name) {
    return 'Desglose para $name';
  }

  @override
  String get liveTipServiceCharge => 'Propina / Servicio';

  @override
  String get liveAlreadyPaidOutOfPocket => 'Ya pagado de su bolsillo';

  @override
  String get liveScanQrPayOnline => 'Escanea el QR para pagar online';

  @override
  String get liveShareSettlementBreakdown => 'Compartir liquidación y desglose';

  @override
  String get liveCopyText => 'Copiar texto';

  @override
  String get liveCloseTableTitle => '¿Cerrar mesa en directo?';

  @override
  String get liveCloseTableContent =>
      'Al cerrar se bloquea la cuenta para que nadie pueda modificar los artículos. Todos podrán seguir viendo las liquidaciones finales.';

  @override
  String liveErrorClosingSession(String error) {
    return 'Error al cerrar la sesión: $error';
  }

  @override
  String get liveCloseSessionButton => 'Cerrar sesión';

  @override
  String get liveTableSplitTitle => 'División en directo';

  @override
  String get liveSessionNotFound =>
      'No se encontró esta sesión de mesa en directo o ha caducado.';

  @override
  String get liveCloseSessionTooltip => 'Cerrar sesión en directo';

  @override
  String get liveSessionClosed => 'Sesión cerrada';

  @override
  String liveSyncActive(String name) {
    return 'Sincronización en directo • Eres $name';
  }

  @override
  String get liveHostModeSubtitle =>
      'Modo anfitrión • Escanea tickets, añade rondas, edita artículos y marca pagos';

  @override
  String get liveGuestModeSubtitle =>
      'Modo invitado • Toca tus artículos o añade una ronda que hayas pagado';

  @override
  String get liveShareCodePrompt =>
      'Comparte este código para que otros se unan:';

  @override
  String get liveAddItem => 'Añadir artículo';

  @override
  String liveUnassignedWarning(String amount) {
    return 'Artículos sin asignar: $amount — toca los nombres debajo de cada artículo.';
  }

  @override
  String get liveEmptyTableHint =>
      '¡La mesa está abierta! Añade una ronda o escanea un ticket cuando quieras.';

  @override
  String liveItemReceiptPaidBy(String receiptLabel, String payer) {
    return '$receiptLabel • Pagado por $payer';
  }

  @override
  String liveErrorUpdatingItem(String error) {
    return 'Error al actualizar el artículo: $error';
  }

  @override
  String get liveServiceChargeTip => 'Servicio / Propina';

  @override
  String liveCustomCurrency(String symbol) {
    return 'Otro ($symbol)';
  }

  @override
  String get liveSettlementsTitle => 'Liquidaciones en directo';

  @override
  String liveTotalLabel(String amount) {
    return 'Total: $amount';
  }

  @override
  String get liveAllSquare =>
      '¡Todo cuadrado! Asigna los artículos arriba para ver quién debe a quién.';

  @override
  String liveTransferOwes(String from, String to) {
    return '$from debe a $to';
  }

  @override
  String get liveSettledTapDetails => 'Saldado • Toca para ver detalles';

  @override
  String get liveTapForBreakdown => 'Toca para desglose, QR y compartir';

  @override
  String liveErrorUpdatingSettlement(String error) {
    return 'Error al actualizar la liquidación: $error';
  }

  @override
  String get livePaidVsShareBreakdown => 'Desglose: Pagado vs. Parte';

  @override
  String get liveShowPaymentQrButton =>
      'Mostrar QR de pago, resumen y compartir';

  @override
  String get liveSaveToSavedBills => 'Guardar en Cuentas guardadas';

  @override
  String get liveUpdateSavedBill => 'Actualizar cuenta guardada';

  @override
  String get liveScanningReceipt => 'Escaneando ticket...';

  @override
  String get myGroupsTitle => 'Mis viajes en grupo';

  @override
  String get myGroupsArchiveButton => 'Archivo';

  @override
  String get myGroupsNewJoinButton => 'Nuevo / Unirse';

  @override
  String get myGroupsArchivedTitle => 'Viajes archivados';

  @override
  String myGroupsRenamedSuccess(String name) {
    return 'Grupo renombrado a «$name».';
  }

  @override
  String myGroupsErrorRenaming(String error) {
    return 'Error al renombrar el grupo: $error';
  }

  @override
  String get myGroupsDeleteConfirmContent =>
      'Esto eliminará permanentemente este viaje cerrado y todos sus gastos del archivo. Esta acción no se puede deshacer.';

  @override
  String get myGroupsDeletedSuccess => 'Viaje eliminado del archivo.';

  @override
  String myGroupsErrorDeleting(String error) {
    return 'Error al eliminar el viaje: $error';
  }

  @override
  String get myGroupsErrorLoading => 'Error al cargar los grupos';

  @override
  String get myGroupsArchiveEmpty => 'El archivo está vacío.';

  @override
  String get myGroupsNoActiveTrips => 'No hay viajes activos.';

  @override
  String get myGroupsUnknownTrip => 'Viaje desconocido';

  @override
  String myGroupsPinLabel(String pin) {
    return 'PIN: $pin';
  }

  @override
  String get myGroupsRenameTitle => 'Renombrar grupo';

  @override
  String get myGroupsDeleteTooltip => 'Eliminar grupo';

  @override
  String get myGroupsRenameHint => 'Introduce el nuevo nombre del grupo';

  @override
  String get profileUnknownUser => 'Usuario desconocido';

  @override
  String get profileKeyNotFound => 'ERROR: Clave no encontrada';

  @override
  String get profileDbReset => 'Base de datos reiniciada (Cierra sesión)';

  @override
  String get profileErrorLoading => 'Error al cargar el perfil';

  @override
  String profileCopiedToClipboard(String type) {
    return '$type copiado al portapapeles';
  }

  @override
  String get profileDeleteAccountTitle => '¿Eliminar cuenta?';

  @override
  String get profileDeleteAccountContent =>
      'Esto eliminará permanentemente tu perfil de usuario y te quitará de todos los viajes activos. Esta acción no se puede deshacer.';

  @override
  String get profileDeletePermanently => 'Eliminar permanentemente';

  @override
  String get profileTitle => 'Perfil y ajustes';

  @override
  String get profileDisplayName => 'Nombre visible';

  @override
  String get profileRecoveryKey => 'Clave de recuperación';

  @override
  String get profileRecoveryKeyHint =>
      'Guarda esta clave en un lugar seguro. La necesitarás para restaurar tu cuenta si cambias de teléfono.';

  @override
  String get profileRegionCurrency => 'Región y moneda';

  @override
  String get profileBankDetails => 'Datos bancarios';

  @override
  String get profileBankDetailsSubtitle =>
      'Gestionar cuenta para recibir dinero';

  @override
  String get profileTermsTitle => 'Términos y aviso legal';

  @override
  String get profileTermsSubtitle => 'Cómo funciona QuidSplit y reglas de pago';

  @override
  String get profileAboutStudioSubtitle => 'Nuestra historia, web y otras apps';

  @override
  String get profileLogOut => 'Cerrar sesión';

  @override
  String get profileDeleteAccount => 'Eliminar cuenta';

  @override
  String quickSplitDefaultBillTitle(String date) {
    return 'Cuenta - $date';
  }

  @override
  String get quickSplitStartLiveTitle => 'Iniciar mesa en directo';

  @override
  String get quickSplitGoLive => 'En directo';

  @override
  String get quickSplitDefaultHost => 'Anfitrión';

  @override
  String get quickSplitReceiptOne => 'Ticket 1';

  @override
  String quickSplitErrorStartingLive(String error) {
    return 'No se pudo iniciar la mesa en directo: $error';
  }

  @override
  String get quickSplitJoinLiveTitle => 'Unirse a mesa en directo';

  @override
  String get quickSplitTableCodeLabel => 'Código de mesa de 6 caracteres';

  @override
  String get quickSplitTableCodeHint => 'ej. X7K9P2';

  @override
  String get quickSplitScanQr => 'Escanear QR';

  @override
  String get quickSplitYourNameLabel => 'Tu nombre';

  @override
  String get quickSplitYourNameHint => 'ej. Ana, Marcos';

  @override
  String get quickSplitEnterCodeAndName =>
      'Introduce el código de mesa y tu nombre.';

  @override
  String get quickSplitJoinButton => 'Unirse';

  @override
  String get quickSplitSaveBill => 'Guardar cuenta';

  @override
  String quickSplitSavedSuccess(String title) {
    return '¡«$title» guardada! Controla los pagos en Cuentas guardadas.';
  }

  @override
  String quickSplitErrorSavingBill(String error) {
    return 'Error al guardar la cuenta: $error';
  }

  @override
  String get quickSplitUpdatedSuccess => '¡Cuenta guardada actualizada!';

  @override
  String quickSplitErrorUpdatingBill(String error) {
    return 'Error al actualizar la cuenta: $error';
  }

  @override
  String get quickSplitRenameSavedBill => 'Renombrar cuenta guardada';

  @override
  String quickSplitRenamedSuccess(String title) {
    return 'Renombrada a «$title».';
  }

  @override
  String quickSplitErrorRenamingBill(String error) {
    return 'Error al renombrar la cuenta: $error';
  }

  @override
  String quickSplitErrorUpdatingPayment(String error) {
    return 'Error al actualizar el estado de pago: $error';
  }

  @override
  String get quickSplitStartNewBillTitle => '¿Empezar una nueva cuenta?';

  @override
  String get quickSplitClearBillTitle => '¿Limpiar la cuenta actual?';

  @override
  String quickSplitStartNewBillContent(String title) {
    return 'Esto limpiará la pantalla para una nueva cuenta. Tu cuenta guardada «$title» seguirá a salvo en Cuentas guardadas.';
  }

  @override
  String get quickSplitClearBillContent =>
      'Esto eliminará todos los artículos y reiniciará la cuenta.';

  @override
  String get quickSplitNewBillButton => 'Nueva cuenta';

  @override
  String get quickSplitClearButton => 'Limpiar';

  @override
  String get quickSplitNewReceiptScanned => 'Nuevo ticket escaneado';

  @override
  String quickSplitFoundItemsPrompt(int count) {
    return 'Se encontraron $count artículo(s). ¿Quieres reemplazar la cuenta actual o añadirlos?';
  }

  @override
  String get quickSplitAddToCurrent => 'Añadir a la actual';

  @override
  String get quickSplitReplaceBill => 'Reemplazar cuenta';

  @override
  String quickSplitScannedItemsSuccess(int count) {
    return '¡$count artículo(s) escaneado(s)! Toca los nombres debajo de cada artículo para asignar.';
  }

  @override
  String get quickSplitScanReceipt => 'Escanear ticket';

  @override
  String get quickSplitTakePhotoSubtitle =>
      'Usa la cámara para escanear un ticket en papel';

  @override
  String get quickSplitFriendNameHint => 'Nombre (ej. Ana, Marcos)';

  @override
  String quickSplitAlreadyAtTable(String name) {
    return '$name ya está en la mesa.';
  }

  @override
  String get quickSplitItemNameHint =>
      'Nombre del artículo (ej. Pizza Margarita)';

  @override
  String quickSplitShareHeadingNamed(String title, String person) {
    return 'QuidSplit ($title) — Desglose para $person:';
  }

  @override
  String quickSplitShareHeadingDefault(String person) {
    return 'Desglose de cuenta QuidSplit para $person:';
  }

  @override
  String quickSplitSplitWays(int count) {
    return ' (dividido entre $count)';
  }

  @override
  String quickSplitShareTipLine(String amount) {
    return '- Servicio / Propina: $amount';
  }

  @override
  String quickSplitTotalToPay(String name, String amount) {
    return 'Total a pagar a $name: $amount';
  }

  @override
  String quickSplitPersonShareTitle(String person) {
    return 'Parte de $person';
  }

  @override
  String get quickSplitShareBreakdownWhatsapp =>
      'Compartir desglose (WhatsApp / SMS)';

  @override
  String get quickSplitBreakdownCopied => '¡Desglose copiado!';

  @override
  String get quickSplitSavedButton => 'Guardadas';

  @override
  String get quickSplitStartNewBillTooltip => 'Nueva cuenta';

  @override
  String get quickSplitClearBillTooltip => 'Limpiar cuenta';

  @override
  String get quickSplitSavedBillFallback => 'Cuenta guardada';

  @override
  String get quickSplitUnsavedEdits =>
      'Cambios sin guardar — toca «Guardar cambios» abajo';

  @override
  String get quickSplitSyncedLive =>
      'Sincronizado con mesa Live • Los pagos se actualizan al instante';

  @override
  String get quickSplitSavedInHistory =>
      'Guardada en el historial • Los pagos marcados se guardan solos';

  @override
  String get quickSplitJoinLive => 'Unirse Live';

  @override
  String get quickSplitPeopleAtTable => 'Personas en la mesa';

  @override
  String get quickSplitUnassignedTip =>
      'Consejo: Comprueba siempre los artículos escaneados con el total del ticket — los pliegues o brillos pueden leer mal algún dígito.';

  @override
  String get quickSplitEmptyHint =>
      'Escanea un ticket en papel, añade artículos manualmente o toca En directo para abrir una mesa compartida.';

  @override
  String get quickSplitSummaryTitle => 'Resumen de división';

  @override
  String get quickSplitPaidTapBreakdown => 'Pagado • Toca para desglose';

  @override
  String get quickSplitTapQrWhatsapp => 'Toca para QR y envío por WhatsApp';

  @override
  String get quickSplitNothingAssigned => 'Nada asignado todavía';

  @override
  String get quickSplitSaveChanges => 'Guardar cambios';

  @override
  String get quickSplitSupportTitle => '¿Te ahorramos las cuentas del bar?';

  @override
  String get quickSplitSupportSubtitle =>
      'Mantén QuidSplit sin anuncios — invita al creador a una pinta';

  @override
  String get quickSplitScanTableQrTitle => 'Escanear QR de la mesa';

  @override
  String get quickSplitScanTableQrHint =>
      'Apunta tu cámara al código QR de mesa QuidSplit del anfitrión.';

  @override
  String get quickSplitBillNameHint =>
      'Nombre de la cuenta (ej. Cena, Noche de pub)';

  @override
  String get savedBillsDeleteConfirmContent =>
      'Esto eliminará permanentemente esta cuenta guardada de tu historial. Esta acción no se puede deshacer.';

  @override
  String get savedBillsDeletedSuccess => 'Cuenta guardada eliminada.';

  @override
  String savedBillsErrorDeleting(String error) {
    return 'Error al eliminar la cuenta: $error';
  }

  @override
  String get savedBillsNoFriendsAssigned => 'Sin amigos asignados';

  @override
  String savedBillsAllSettled(int paid, int total) {
    return 'Todo saldado ($paid/$total)';
  }

  @override
  String get savedBillsTitle => 'Cuentas guardadas';

  @override
  String savedBillsErrorLoading(String error) {
    return 'Error al cargar cuentas guardadas: $error';
  }

  @override
  String get savedBillsEmptyTitle => 'Aún no hay cuentas guardadas.';

  @override
  String get savedBillsEmptySubtitle =>
      'Divide un ticket y toca «Guardar cuenta» para llevar el control de quién te ha pagado.';

  @override
  String savedBillsMeta(String date, int items, int people) {
    return '$date • $items art. • $people pers.';
  }

  @override
  String get savedBillsDeleteTooltip => 'Eliminar cuenta guardada';

  @override
  String get supportTipCoffeeTitle => 'Invitar a un café';

  @override
  String get supportTipCoffeeSubtitle => 'Energía para una noche programando';

  @override
  String get supportTipPintTitle => 'Invitar a una pinta UK';

  @override
  String get supportTipPintSubtitle => '¡Salud de parte de PaG Studio!';

  @override
  String get supportTipMealTitle => 'Invitar a una comida';

  @override
  String get supportTipMealSubtitle =>
      'Ayuda a mantener servidores y actualizaciones';

  @override
  String get supportPurchaseError => 'No se pudo completar la compra.';

  @override
  String get supportStoreNotReady =>
      'Las propinas de la tienda se están configurando. ¡Gracias por querer apoyarnos!';

  @override
  String get supportCheckoutError =>
      'No se puede iniciar el pago en este momento.';

  @override
  String get supportThankYouTitle => '¡Muchas gracias!';

  @override
  String get supportThankYouMessage =>
      'Tu apoyo significa muchísimo para un desarrollador independiente y ayuda a mantener QuidSplit totalmente gratis y sin anuncios para todos.';

  @override
  String get supportYouAreWelcome => '¡De nada!';

  @override
  String get supportTitle => 'Apoyar a QuidSplit';

  @override
  String get supportNoAdsTitle => 'Sin anuncios. Sin suscripciones.';

  @override
  String get supportParagraph1 =>
      'QuidSplit está creado por un desarrollador independiente con una promesa sencilla: sin anuncios molestos, sin cuentas obligatorias y sin muros de pago cuando solo quieres dividir una cuenta con amigos.';

  @override
  String get supportParagraph2 =>
      'Podemos mantener la app completamente sin anuncios gracias a las propinas voluntarias de usuarios como tú. Si QuidSplit te ahorró tiempo hoy, puedes invitar al creador a un café, una pinta o una comida abajo.';

  @override
  String get supportChooseTip => 'Elige una propina';

  @override
  String get supportDisclaimer =>
      'Esta es una propina única 100 % opcional procesada de forma segura mediante tu cuenta de la tienda de apps. No desbloquea funciones extra ni inicia una suscripción.';

  @override
  String termsErrorSaving(String error) {
    return 'Error al guardar la aceptación: $error';
  }

  @override
  String get termsCardDisclaimerTitle => 'Términos de uso y aviso legal';

  @override
  String get termsCardDisclaimerBody =>
      'QuidSplit (de PaG Studio) es estrictamente una calculadora para dividir cuentas y un generador de códigos QR/enlaces. No somos un banco ni una entidad de pago y nunca retenemos, recibimos ni procesamos tu dinero directamente.';

  @override
  String get termsCard1Title => '1. División rápida (OCR y detallada)';

  @override
  String get termsCard1Body =>
      'Escanea tickets en papel o introduce artículos manualmente, asigna platos y bebidas a las personas de la mesa y calcula propinas proporcionales. El reconocimiento de texto funciona localmente en tu dispositivo y los reembolsos finales se realizan fuera de QuidSplit mediante tu propia app bancaria o enlace de pago.';

  @override
  String get termsCard2Title =>
      '2. Transferencia bancaria gratis (QR / Enlace)';

  @override
  String get termsCard2Body =>
      'QuidSplit genera un código QR o enlace de pago para transferencias directas sin límites de importe ni de uso. Para usar esta función necesitas una cuenta en Revolut, Monzo, Starling Bank o PayPal, ya que esos proveedores ejecutan la transferencia real fuera de nuestra app.';

  @override
  String get termsCard3Title => '3. Viajes en grupo y datos bancarios';

  @override
  String get termsCard3Body =>
      'Viajes en grupo registra gastos compartidos y calcula quién debe a quién. Las liquidaciones finales se realizan fuera de QuidSplit — mediante Revolut, Monzo, Starling Bank, PayPal o una transferencia estándar en tu app bancaria. Para facilitar transferencias estándar, la app puede mostrar los datos bancarios del destinatario (solo si decide guardarlos en su perfil).';

  @override
  String termsVersionFooter(String version) {
    return 'Versión de términos $version • PaG Studio • Hecho en Reino Unido 🇬🇧';
  }

  @override
  String get termsHeaderReadOnlySubtitle => 'CÓMO FUNCIONA QUIDSPLIT';

  @override
  String get termsHeaderAcceptSubtitle => 'LEE Y ACEPTA PARA CONTINUAR';

  @override
  String get termsCheckboxLabel =>
      'Entiendo cómo funciona QuidSplit y acepto los términos y el aviso legal anteriores.';

  @override
  String get termsAcceptContinueButton => 'Aceptar y continuar';

  @override
  String get welcomeEnterDisplayName => 'Introduce tu nombre visible.';

  @override
  String get welcomeEnterRecoveryKey => 'Introduce tu clave de recuperación.';

  @override
  String get welcomeRestoreAccountTitle => 'Restaurar cuenta';

  @override
  String get welcomeTitle => 'Bienvenido';

  @override
  String get welcomeRestoreSubtitle =>
      'Pega tu clave de recuperación de 16 caracteres.';

  @override
  String get welcomeSubtitle => '¿Cómo quieres que te llamen tus amigos?';

  @override
  String get welcomeDisplayNameHint => 'Nombre visible (ej. Pablo)';

  @override
  String get welcomeRestoreButton => 'Restaurar';

  @override
  String get welcomeCreateNewAccount => 'No tengo clave. Crear nueva cuenta.';

  @override
  String get welcomeRestoreViaKey =>
      '¿Ya tienes una cuenta? Restaurar con clave';

  @override
  String get supportBannerDefaultTitle =>
      '¿Disfrutas de QuidSplit sin anuncios?';

  @override
  String get supportBannerDefaultSubtitle =>
      'Invita al creador independiente a un café o una pinta';

  @override
  String get profileLanguageTitle => 'Idioma';

  @override
  String get profileSelectLanguageTitle => 'Seleccionar idioma';
}
