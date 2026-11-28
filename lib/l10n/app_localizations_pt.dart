// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'QuidSplit';

  @override
  String get aboutStudioTitle => 'Sobre o PaG Studio';

  @override
  String get aboutCouldNotOpenLink => 'Não foi possível abrir o link';

  @override
  String get aboutViewOnAppStore => 'Ver na App Store';

  @override
  String get aboutGetItOnGooglePlay => 'Disponível no Google Play';

  @override
  String get aboutStudioSubtitle =>
      'Estúdio mobile e web independente · Reino Unido';

  @override
  String get aboutStudioDescription =>
      'O PaG Studio cria aplicações práticas e focadas na privacidade para simplificar o dia a dia. Sem confusão nem registos desnecessários — apenas ferramentas fiáveis feitas com cuidado.';

  @override
  String get aboutVisitWebsite => 'Visitar pagstudio.app';

  @override
  String get aboutOurOtherApps => 'As nossas outras aplicações';

  @override
  String get aboutVintageOrganizerSubtitle =>
      'Organizador pessoal clássico e Notas';

  @override
  String get aboutVintageOrganizerDescription =>
      'Um organizador digital intemporal que combina agenda de contactos, calendário e um bloco de notas completo com scanner OCR e listas de compras — feito com artesanato clássico.';

  @override
  String get aboutPantryMasterSubtitle =>
      'Despensa inteligente, compras e scanner de ingredientes';

  @override
  String get aboutPantryMasterDescription =>
      'Acompanhe os mantimentos de casa, partilhe listas de compras em família em tempo real e leia códigos de barras ou rótulos para informações rápidas de saúde e segurança.';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get historyTitle => 'Histórico de contas';

  @override
  String get historyLoginRequired => 'Inicie sessão para ver o seu histórico.';

  @override
  String get historyFilterAll => 'Tudo';

  @override
  String get historyFilterQuickSplit => 'Divisão rápida';

  @override
  String get historyFilterGroupTrips => 'Viagens em grupo';

  @override
  String get historyFilterTransfers => 'Transferências';

  @override
  String historyAllPaid(int paid, int total) {
    return 'Tudo pago ($paid/$total)';
  }

  @override
  String historyPartialPaid(int paid, int total, String amount) {
    return '$paid/$total pagos • faltam $amount';
  }

  @override
  String historyQuickBillSplitSubtitle(String date) {
    return 'Divisão rápida • $date';
  }

  @override
  String get historyDefaultGroupTrip => 'Viagem em grupo';

  @override
  String get historyOpenTrip => 'Viagem aberta';

  @override
  String get historySettled => 'Acertado';

  @override
  String historyPendingCount(int count) {
    return '$count pendentes';
  }

  @override
  String historyGroupTripsSubtitle(String date) {
    return 'Viagens em grupo • $date';
  }

  @override
  String historyProviderQrTransfer(String provider) {
    return 'Transferência QR $provider';
  }

  @override
  String get historyDirectQrTransfer => 'Transferência QR direta';

  @override
  String historyFreeBankTransferSubtitle(String date) {
    return 'Transferência bancária grátis • $date';
  }

  @override
  String get historyQrGenerated => 'QR gerado';

  @override
  String historyDeleteGroupConfirm(String title) {
    return 'Isto irá eliminar permanentemente o grupo acertado «$title» e as respetivas despesas do histórico e do arquivo. Esta ação não pode ser anulada.';
  }

  @override
  String historyDeleteQuickSplitConfirm(String title) {
    return 'Remover «$title» das suas contas guardadas e do histórico?';
  }

  @override
  String historyDeleteTransferConfirm(String title) {
    return 'Remover «$title» do seu histórico de transferências?';
  }

  @override
  String historyDeleteTitle(String title) {
    return 'Eliminar «$title»?';
  }

  @override
  String get historyEntryDeleted => 'Registo eliminado do histórico.';

  @override
  String historyErrorDeleting(String error) {
    return 'Erro ao eliminar o registo: $error';
  }

  @override
  String get historyEmptyTitle => 'Ainda não há nada aqui.';

  @override
  String get historyEmptySubtitle =>
      'As contas rápidas guardadas, viagens em grupo e transferências QR aparecerão aqui.';

  @override
  String get historyDeleteTooltip => 'Eliminar registo';

  @override
  String get lockSecuredConnection => 'Ligação segura';

  @override
  String get lockAuthenticating => 'A autenticar...';

  @override
  String get lockLocalizedReason => 'Autentique-se para aceder ao QuidSplit';

  @override
  String get lockAuthError => 'Erro de autenticação. Tente novamente.';

  @override
  String get lockAuthFailed => 'Falha na autenticação. Tente novamente.';

  @override
  String get lockTitle => 'QuidSplit bloqueado';

  @override
  String get lockUnlockButton => 'Desbloquear';

  @override
  String get commonRemove => 'Remover';

  @override
  String commonError(String error) {
    return 'Erro: $error';
  }

  @override
  String bankTitle(String regionCode) {
    return 'Dados bancários ($regionCode)';
  }

  @override
  String get bankSafeTitle => '100% seguro e protegido';

  @override
  String get bankSafeDescription =>
      'O QuidSplit nunca toca no seu dinheiro. Os seus dados só são mostrados aos membros dos seus grupos para que possam copiar os dados de transferência ou ler o seu código QR de pagamento.';

  @override
  String bankYourDetailsTitle(String flag, String regionCode) {
    return 'Os seus dados de receção ($flag $regionCode)';
  }

  @override
  String get bankEditButton => 'Editar / Adicionar link de pagamento';

  @override
  String get bankRemoveButton => 'Remover dados de pagamento';

  @override
  String get bankInstantLinkTitle =>
      'Link de pagamento instantâneo para QR (Opcional)';

  @override
  String get bankInstantLinkSubtitle =>
      'Escolha o seu fornecedor e cole o seu link de pagamento para gerar um código QR legível.';

  @override
  String bankProviderLinkLabel(String provider) {
    return 'Link de pagamento $provider';
  }

  @override
  String get bankSaveButton => 'Guardar dados em segurança';

  @override
  String bankInvalidProviderLink(String provider) {
    return 'Introduza um link $provider válido.';
  }

  @override
  String get bankEnterUkOrLink =>
      'Introduza os seus dados bancários do Reino Unido ou um link de pagamento para guardar.';

  @override
  String get bankSortCodeLengthError => 'O Sort Code tem de ter 6 dígitos.';

  @override
  String get bankAccountNumberLengthError =>
      'O número de conta tem de ter 8 dígitos.';

  @override
  String get bankEnterPlOrLink =>
      'Introduza o seu número BLIK, número de conta ou link de pagamento.';

  @override
  String get bankBlikLengthError =>
      'O número BLIK tem de ter 9 dígitos (ex. 600123456).';

  @override
  String get bankNrbLengthError =>
      'O número de conta polaco (NRB) tem de ter 26 dígitos.';

  @override
  String get bankEnterEuOrLink =>
      'Introduza o seu IBAN ou um link de pagamento para guardar.';

  @override
  String get bankIbanInvalidError =>
      'Introduza um IBAN válido (ex. DE89370400440532013000).';

  @override
  String get bankDetailsSaved => 'Dados de pagamento guardados em segurança.';

  @override
  String bankErrorSaving(String error) {
    return 'Erro ao guardar: $error';
  }

  @override
  String get bankRemoveDialogTitle => 'Remover dados de pagamento?';

  @override
  String get bankRemoveDialogContent =>
      'Isto irá eliminar permanentemente os seus dados bancários e link de pagamento desta região da base de dados. Pode adicioná-los novamente a qualquer momento.';

  @override
  String get bankDetailsRemoved => 'Dados de pagamento removidos.';

  @override
  String get bankSummarySortCode => 'SORT CODE';

  @override
  String get bankSummaryAccountNumber => 'NÚMERO DE CONTA';

  @override
  String get bankSummaryBlikPhone => 'TELEFONE BLIK';

  @override
  String get bankSummaryNrb => 'NÚMERO DE CONTA (NRB)';

  @override
  String get bankSummaryAccountHolder => 'TITULAR DA CONTA';

  @override
  String get bankSummaryIban => 'IBAN (SEPA)';

  @override
  String bankSummaryProviderLink(String provider) {
    return 'LINK DE PAGAMENTO $provider (QR)';
  }

  @override
  String get bankPlSectionTitle => 'BLIK e transferência polaca';

  @override
  String get bankBlikPhoneLabel => 'Número de telefone para BLIK';

  @override
  String get bankNrbLabel => 'Número de conta NRB (Opcional)';

  @override
  String get bankNrbHint => '26 dígitos';

  @override
  String get bankEuSectionTitle => 'Transferência SEPA (IBAN)';

  @override
  String get bankAccountHolderLabel => 'Nome do titular da conta';

  @override
  String get bankAccountHolderHint => 'ex. João Silva';

  @override
  String get bankIbanLabel => 'IBAN';

  @override
  String get bankUkSectionTitle => 'Transferência bancária UK (Opcional)';

  @override
  String get bankSortCodeLabel => 'Sort Code';

  @override
  String get bankAccountNumberLabel => 'Número de conta';

  @override
  String get transferSessionRestart =>
      'Sessão de utilizador não encontrada. Reinicie a aplicação.';

  @override
  String transferDbError(String error) {
    return 'Erro de ligação à base de dados: $error';
  }

  @override
  String get transferSessionNotFound => 'Sessão de utilizador não encontrada.';

  @override
  String get transferNoPaymentDetails =>
      'Não foram encontrados dados de pagamento. Adicione o link de pagamento, telefone BLIK ou IBAN em Perfil e definições -> Dados bancários.';

  @override
  String get transferEnterAmount => 'Introduza um montante.';

  @override
  String get transferEnterValidAmount => 'Introduza um montante válido.';

  @override
  String get transferNoDetailsSet => 'Sem dados de pagamento definidos';

  @override
  String transferActiveLinkProvider(String provider) {
    return 'Link ativo: $provider';
  }

  @override
  String get transferActivePaymentLink => 'Link de pagamento ativo';

  @override
  String get transferActiveSepaIban => 'IBAN SEPA ativo (QR EPC)';

  @override
  String transferActiveBlik(String phone) {
    return 'BLIK ativo: $phone';
  }

  @override
  String transferTitle(String regionCode) {
    return 'Transferência para amigo ($regionCode)';
  }

  @override
  String get transferHistoryButton => 'Histórico';

  @override
  String get transferHeading => 'Transferência bancária grátis';

  @override
  String get transferSubheading =>
      'Transferência direta através dos seus dados guardados. Sem limites, sem taxas.';

  @override
  String get transferUnlimited => 'Ilimitado';

  @override
  String transferAmountLabel(String symbol) {
    return 'Montante ($symbol)';
  }

  @override
  String get transferGenerateQrButton => 'Gerar código QR grátis';

  @override
  String get transferScanSepaQr => 'Ler com app bancária da UE (SEPA QR)';

  @override
  String get transferScanCamera => 'Ler com a câmara do telemóvel';

  @override
  String get transferBlikPhoneTitle => 'BLIK na telefon';

  @override
  String get transferBlikCopied => 'Número BLIK copiado!';

  @override
  String get transferCopyPhone => 'Copiar número';

  @override
  String get transferAmountCopied => 'Montante copiado!';

  @override
  String get transferCopyAmount => 'Copiar montante';

  @override
  String get transferZeroCommission =>
      '0% de comissão. Transferência imediata.';

  @override
  String transferCurrencyLabel(String currency) {
    return 'Moeda: $currency';
  }

  @override
  String get transferDoneReset => 'Concluído / Repor';

  @override
  String get transferDeleteDialogTitle => 'Eliminar transferência?';

  @override
  String get transferDeleteDialogContent =>
      'Remover este registo de transferência QR do seu histórico?';

  @override
  String get transferHistoryTitle => 'Histórico de transferências';

  @override
  String get transferHistoryLoginRequired =>
      'Inicie sessão para ver o histórico de transferências.';

  @override
  String get transferHistoryLoadError => 'Erro ao carregar transferências.';

  @override
  String get transferHistoryEmpty => 'Ainda não há transferências QR.';

  @override
  String get transferDeleteTooltip => 'Eliminar transferência';

  @override
  String get commonUnknown => 'Desconhecido';

  @override
  String get commonAdd => 'Adicionar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonClose => 'Fechar';

  @override
  String get commonShare => 'Partilhar';

  @override
  String get groupCurrencyGbp => 'Libra esterlina (£)';

  @override
  String get groupCurrencyPln => 'Złoty polaco (zł)';

  @override
  String get groupCurrencyEur => 'Euro (€)';

  @override
  String get groupTripCurrency => 'Moeda da viagem';

  @override
  String groupErrorUpdatingCurrency(String error) {
    return 'Erro ao atualizar a moeda: $error';
  }

  @override
  String groupPersonAdded(String name) {
    return '$name adicionado(a) ao grupo!';
  }

  @override
  String groupErrorAddingPerson(String error) {
    return 'Erro ao adicionar pessoa: $error';
  }

  @override
  String get groupAddPerson => 'Adicionar pessoa';

  @override
  String get groupAddPersonHint =>
      'Adicione alguém que não tem a aplicação. Pode atribuir despesas mais tarde.';

  @override
  String get groupFriendNameLabel => 'Nome (ex. Ana)';

  @override
  String get groupAddNewExpense => 'Adicionar nova despesa';

  @override
  String get groupExpenseWhatForHint => 'Motivo? (ex. Pizza, Táxi)';

  @override
  String get groupWhoPaid => 'Quem pagou?';

  @override
  String groupErrorAddingExpense(String error) {
    return 'Erro ao adicionar despesa: $error';
  }

  @override
  String get groupEditDeleteExpense => 'Editar / Eliminar despesa';

  @override
  String get groupExpenseWhatFor => 'Motivo?';

  @override
  String get groupExpenseDeleted => 'Despesa eliminada com sucesso';

  @override
  String groupErrorDeletingExpense(String error) {
    return 'Erro ao eliminar despesa: $error';
  }

  @override
  String get groupExpenseUpdated => 'Despesa atualizada com sucesso';

  @override
  String groupErrorUpdatingExpense(String error) {
    return 'Erro ao atualizar despesa: $error';
  }

  @override
  String get groupSettledSuccess => 'Grupo acertado com sucesso!';

  @override
  String groupErrorSettling(String error) {
    return 'Erro ao acertar o grupo: $error';
  }

  @override
  String get groupUserNoAccount => 'Este utilizador não tem conta.';

  @override
  String groupNoBankDetails(String name) {
    return 'Sem dados bancários guardados para $name.';
  }

  @override
  String groupShareSettlementHeader(String amount, String name) {
    return 'Acerto QuidSplit: $amount para $name.';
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
    return 'Beneficiário: $name';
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
    return 'Conta: $account';
  }

  @override
  String groupPayUser(String name) {
    return 'Pagar a $name';
  }

  @override
  String get groupBlikHeading => 'BLIK NA TELEFON';

  @override
  String get groupBlikPhoneCopied => 'Número BLIK copiado!';

  @override
  String get groupNrbCopied => 'NRB copiado!';

  @override
  String get groupSepaEpcQrCode => 'Código QR SEPA EPC';

  @override
  String get groupIbanCopied => 'IBAN copiado!';

  @override
  String get groupCopySortCode => 'Copiar Sort Code';

  @override
  String get groupSortCodeCopied => 'Sort Code copiado!';

  @override
  String get groupCopyAccountNumber => 'Copiar número de conta';

  @override
  String get groupAccountNumberCopied => 'Número de conta copiado!';

  @override
  String get groupCopyForWhatsapp => 'Copiar para WhatsApp / SMS';

  @override
  String get groupPaymentMessageCopied =>
      'Mensagem copiada! Cole no WhatsApp ou SMS.';

  @override
  String groupSummaryHeadingName(String tripName) {
    return 'QuidSplit — $tripName';
  }

  @override
  String groupSummaryHeadingPin(String pin) {
    return 'QuidSplit — Resumo da viagem (PIN: $pin)';
  }

  @override
  String groupSummaryTotalSpent(String amount, String people) {
    return 'Total gasto: $amount ($people)';
  }

  @override
  String groupSummaryPerPerson(String amount) {
    return 'Por pessoa: $amount';
  }

  @override
  String get groupSummaryWhoPaid => 'Quem pagou:';

  @override
  String get groupSummaryFinalSettlement => 'Acerto final:';

  @override
  String get groupSummaryEveryoneEven =>
      'Todos empatados — sem transferências necessárias!';

  @override
  String get groupSummaryPaidSuffix => ' (Pago)';

  @override
  String groupErrorSharingSummary(String error) {
    return 'Erro ao partilhar o resumo: $error';
  }

  @override
  String get groupTotalSpentLabel => 'TOTAL GASTO';

  @override
  String groupExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count despesas',
      one: '1 despesa',
    );
    return '$_temp0';
  }

  @override
  String get groupPerPersonLabel => 'POR PESSOA';

  @override
  String groupPersonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pessoas',
      one: '1 pessoa',
    );
    return '$_temp0';
  }

  @override
  String get groupWhoPaidWhat => 'Quem pagou o quê';

  @override
  String get groupFinalSettlement => 'Acerto final';

  @override
  String get groupSettledEven => 'Grupo acertado! Todos empatados.';

  @override
  String groupMustPay(String fromName, String toName) {
    return '$fromName tem de pagar a $toName';
  }

  @override
  String get groupPaymentDetailsTooltip => 'Dados de pagamento';

  @override
  String get groupAddExpense => 'Adicionar despesa';

  @override
  String get groupSettleUpButton => 'Acertar grupo';

  @override
  String groupOnlyAdminCanSettle(String adminName) {
    return 'Apenas o administrador do grupo ($adminName) pode acertar e fechar esta viagem.';
  }

  @override
  String get groupDashboardTitle => 'Painel do grupo';

  @override
  String get groupErrorLoadingData => 'Erro ao carregar os dados do grupo.';

  @override
  String get groupNotFound => 'Grupo não encontrado.';

  @override
  String get groupPinLabel => 'PIN do grupo';

  @override
  String groupAdminBadge(String adminName, String currencyCode) {
    return 'Admin: $adminName • $currencyCode';
  }

  @override
  String get groupSettledClosedBadge => 'ACERTADO E FECHADO';

  @override
  String get groupErrorLoadingExpenses => 'Erro ao carregar despesas.';

  @override
  String get groupNoExpensesYet =>
      'Ainda não há despesas. Adicione a primeira!';

  @override
  String get groupCannotEditSettled =>
      'Não é possível editar despesas num grupo acertado.';

  @override
  String groupPaidByTapToEdit(String name) {
    return 'Pago por: $name (Toque para editar)';
  }

  @override
  String groupPaidBy(String name) {
    return 'Pago por: $name';
  }

  @override
  String get gatewayEnterGroupName => 'Introduza um nome para o seu grupo.';

  @override
  String gatewayGroupCreated(String groupName) {
    return 'Grupo «$groupName» criado com sucesso!';
  }

  @override
  String get gatewayPinLengthError =>
      'O PIN tem de ter exatamente 6 caracteres.';

  @override
  String get gatewayJoinedSuccess => 'Entrou no grupo com sucesso!';

  @override
  String get gatewayTitle => 'Configurar grupo';

  @override
  String get gatewayStartNewGroup => 'Criar um novo grupo';

  @override
  String get gatewayStartNewGroupSubtitle =>
      'Dê um nome à sua viagem ou saída para a encontrar facilmente mais tarde.';

  @override
  String get gatewayGroupNameHint => 'ex. Espanha 2026, Sexta no pub...';

  @override
  String get gatewayCreateButton => 'Criar novo grupo';

  @override
  String get gatewayOrDivider => 'OU';

  @override
  String get gatewayJoinExistingGroup => 'Entrar num grupo existente';

  @override
  String get gatewayJoinExistingSubtitle =>
      'Introduza o PIN de 6 caracteres fornecido pelo criador do grupo.';

  @override
  String get gatewayJoinButton => 'Entrar no grupo';

  @override
  String get homeSelectRegionCurrency => 'Selecionar região e moeda';

  @override
  String get homeHeroTitle => 'O que precisa de fazer hoje?';

  @override
  String get homeHeroSubtitle =>
      'Escolha como quer dividir contas ou acertar despesas hoje.';

  @override
  String get homeQuickSplitBadge => 'OCR • ITEM A ITEM';

  @override
  String get homeQuickSplitTitle => 'Divisão rápida';

  @override
  String get homeQuickSplitSubtitle =>
      'Leia um talão, atribua pratos e bebidas, adicione gorjeta e partilhe o QR na hora.';

  @override
  String get homeTransferBadge => '0% TAXA • ILIMITADO';

  @override
  String get homeTransferTitle => 'Transferência bancária grátis';

  @override
  String get homeTransferSubtitle =>
      'Gere um código QR instantâneo via Revolut, Starling, Monzo ou PayPal.';

  @override
  String get homeGroupsBadge => 'PARTILHADO • ILIMITADO';

  @override
  String get homeGroupsTitle => 'Viagens em grupo';

  @override
  String get homeGroupsSubtitle =>
      'Crie ou entre num grupo para rondas, férias e despesas partilhadas.';

  @override
  String get homeHistoryBadge => 'TUDO NUM SÓ • REGISTO';

  @override
  String get homeHistoryTitle => 'Histórico de contas';

  @override
  String get homeHistorySubtitle =>
      'Veja todas as contas guardadas, viagens e transferências QR num só lugar e controle quem pagou.';

  @override
  String get homeFooterCredit => 'PaG Studio • Feito no Reino Unido 🇬🇧';

  @override
  String get homeHeaderTagline => 'ACERTOS RÁPIDOS E SIMPLES';

  @override
  String get commonContinue => 'Continuar';

  @override
  String get commonApply => 'Aplicar';

  @override
  String get liveTableCurrency => 'Moeda da mesa';

  @override
  String liveErrorUpdatingCurrency(String error) {
    return 'Não foi possível atualizar a moeda: $error';
  }

  @override
  String liveShareHeader(String title, String code) {
    return 'QuidSplit Live — $title (Código: $code)';
  }

  @override
  String liveShareTransfer(String from, String to, String amount) {
    return 'Transferência: $from deve $amount a $to';
  }

  @override
  String liveShareItemsBreakdown(String name) {
    return 'Detalhe de itens para $name:';
  }

  @override
  String liveShareTipShare(String amount) {
    return '- Parte da gorjeta / serviço: $amount';
  }

  @override
  String liveSharePaidOutOfPocket(String amount) {
    return '- Pago do próprio bolso: $amount';
  }

  @override
  String get liveShareWhoOwesWhom => 'Quem deve a quem:';

  @override
  String get liveSharePaidVsShare => 'Pago vs. Parte:';

  @override
  String liveSharePersonPaidVsShare(String person, String paid, String share) {
    return '- $person: Pago $paid | Parte $share';
  }

  @override
  String liveSharePayHostOnline(String hostName, String link) {
    return 'Pagar a $hostName online: $link';
  }

  @override
  String get liveSepaBankTransferQr => 'Transferência SEPA QR (EPC)';

  @override
  String get liveAddOneItemBeforeSave =>
      'Adicione pelo menos um item antes de guardar a conta.';

  @override
  String liveSavedToSavedBills(String title) {
    return '«$title» guardado em Contas guardadas!';
  }

  @override
  String liveUpdatedInSavedBills(String title) {
    return '«$title» atualizado em Contas guardadas!';
  }

  @override
  String liveErrorSavingBill(String error) {
    return 'Não foi possível guardar a conta: $error';
  }

  @override
  String liveInviteShareText(String title, String code) {
    return 'Junte-se à nossa conta ao vivo «$title» no QuidSplit!\nCódigo da mesa: $code';
  }

  @override
  String liveTableCodeTitle(String code) {
    return 'Código da mesa: $code';
  }

  @override
  String get liveInviteDescription =>
      'Os amigos podem introduzir este código no QuidSplit para marcarem os próprios itens ao vivo.';

  @override
  String get liveShareTableCode => 'Partilhar código da mesa';

  @override
  String get liveCopyCode => 'Copiar código';

  @override
  String get liveTableCodeCopied => 'Código da mesa copiado!';

  @override
  String liveSettlementAndPay(String hostName) {
    return 'Acerto e pagar a $hostName';
  }

  @override
  String get liveScanQrPaymentLink =>
      'Leia o código QR para abrir o link de pagamento';

  @override
  String get livePaidVsShareSummary => 'Resumo: Pago vs. Parte';

  @override
  String livePaidAndShareRow(String paid, String share) {
    return 'Pago $paid • Parte $share';
  }

  @override
  String get liveShareSettlementDetails => 'Partilhar acerto e detalhes';

  @override
  String get liveCopySettlementText => 'Copiar texto do acerto';

  @override
  String get liveSettlementCopied => 'Acerto copiado!';

  @override
  String get liveWhoPaidReceiptTitle => 'Quem pagou este talão?';

  @override
  String get liveWhoPaidReceiptSubtitle =>
      'Selecione quem pagou esta ronda / talão para calcular os acertos automaticamente:';

  @override
  String get liveOrTypeAnotherName => 'Ou escreva outro nome';

  @override
  String get liveScanNoItemsError =>
      'Não foi possível ler os itens com clareza. Experimente com melhor luz ou adicione manualmente.';

  @override
  String liveScanAddedItems(int count, String payer) {
    return '$count item(ns) adicionado(s), pago(s) por $payer!';
  }

  @override
  String liveErrorScanningReceipt(String error) {
    return 'Erro ao ler o talão: $error';
  }

  @override
  String get liveAddReceipt => 'Adicionar talão';

  @override
  String get liveTakePhoto => 'Tirar fotografia';

  @override
  String get liveTakePhotoSubtitle =>
      'Leia uma ronda no pub ou conta de restaurante';

  @override
  String get liveChooseGallery => 'Escolher da galeria';

  @override
  String get liveChooseGallerySubtitle =>
      'Selecione uma fotografia de talão existente';

  @override
  String get liveScanTip =>
      'Dica: Confira sempre os itens lidos com o total do talão — dobras, reflexos ou impressão fraca podem falhar algum dígito. Toque num item para editar.';

  @override
  String get liveAddRoundItem => 'Adicionar ronda / item';

  @override
  String get liveEditItem => 'Editar item';

  @override
  String get liveItemRoundHint => 'Item / Ronda (ex. 3 imperiais, Pato)';

  @override
  String livePriceDiscountHint(String symbol) {
    return 'Preço ($symbol) — use menos para desconto';
  }

  @override
  String get livePaidByLabel => 'Pago por:';

  @override
  String liveErrorDeletingItem(String error) {
    return 'Erro ao eliminar o item: $error';
  }

  @override
  String liveRoundReceiptLabel(int count) {
    return 'Ronda / Talão $count';
  }

  @override
  String liveErrorSavingItem(String error) {
    return 'Erro ao guardar o item: $error';
  }

  @override
  String get liveCustomTipTitle => 'Gorjeta / Serviço personalizado';

  @override
  String liveErrorUpdatingTip(String error) {
    return 'Erro ao atualizar a gorjeta: $error';
  }

  @override
  String liveBreakdownFor(String name) {
    return 'Detalhe para $name';
  }

  @override
  String get liveTipServiceCharge => 'Gorjeta / Serviço';

  @override
  String get liveAlreadyPaidOutOfPocket => 'Já pago do próprio bolso';

  @override
  String get liveScanQrPayOnline => 'Leia o QR para pagar online';

  @override
  String get liveShareSettlementBreakdown => 'Partilhar acerto e detalhe';

  @override
  String get liveCopyText => 'Copiar texto';

  @override
  String get liveCloseTableTitle => 'Fechar mesa ao vivo?';

  @override
  String get liveCloseTableContent =>
      'Fechar bloqueia a conta para que ninguém altere itens. Todos continuam a ver os acertos finais.';

  @override
  String liveErrorClosingSession(String error) {
    return 'Erro ao fechar a sessão: $error';
  }

  @override
  String get liveCloseSessionButton => 'Fechar sessão';

  @override
  String get liveTableSplitTitle => 'Divisão de mesa ao vivo';

  @override
  String get liveSessionNotFound =>
      'Esta sessão de mesa ao vivo não foi encontrada ou expirou.';

  @override
  String get liveCloseSessionTooltip => 'Fechar sessão ao vivo';

  @override
  String get liveSessionClosed => 'Sessão fechada';

  @override
  String liveSyncActive(String name) {
    return 'Sincronização ao vivo ativa • Você é $name';
  }

  @override
  String get liveHostModeSubtitle =>
      'Modo anfitrião • Leia talões, adicione rondas, edite itens e marque pagamentos';

  @override
  String get liveGuestModeSubtitle =>
      'Modo convidado • Toque nos seus itens ou adicione uma ronda que pagou';

  @override
  String get liveShareCodePrompt =>
      'Partilhe este código para outros entrarem:';

  @override
  String get liveAddItem => 'Adicionar item';

  @override
  String liveUnassignedWarning(String amount) {
    return 'Itens por atribuir: $amount — toque nos nomes abaixo de cada item.';
  }

  @override
  String get liveEmptyTableHint =>
      'A mesa está aberta! Adicione uma ronda ou leia um talão quando estiver pronto.';

  @override
  String liveItemReceiptPaidBy(String receiptLabel, String payer) {
    return '$receiptLabel • Pago por $payer';
  }

  @override
  String liveErrorUpdatingItem(String error) {
    return 'Erro ao atualizar o item: $error';
  }

  @override
  String get liveServiceChargeTip => 'Serviço / Gorjeta';

  @override
  String liveCustomCurrency(String symbol) {
    return 'Outro ($symbol)';
  }

  @override
  String get liveSettlementsTitle => 'Acertos ao vivo';

  @override
  String liveTotalLabel(String amount) {
    return 'Total: $amount';
  }

  @override
  String get liveAllSquare =>
      'Tudo certo! Atribua os itens acima para ver quem deve a quem.';

  @override
  String liveTransferOwes(String from, String to) {
    return '$from deve a $to';
  }

  @override
  String get liveSettledTapDetails => 'Acertado • Toque para detalhes';

  @override
  String get liveTapForBreakdown => 'Toque para detalhe, QR e partilha';

  @override
  String liveErrorUpdatingSettlement(String error) {
    return 'Erro ao atualizar o acerto: $error';
  }

  @override
  String get livePaidVsShareBreakdown => 'Detalhe: Pago vs. Parte';

  @override
  String get liveShowPaymentQrButton =>
      'Mostrar QR de pagamento, resumo e partilhar';

  @override
  String get liveSaveToSavedBills => 'Guardar em Contas guardadas';

  @override
  String get liveUpdateSavedBill => 'Atualizar conta guardada';

  @override
  String get liveScanningReceipt => 'A ler talão...';

  @override
  String get myGroupsTitle => 'As minhas viagens em grupo';

  @override
  String get myGroupsArchiveButton => 'Arquivo';

  @override
  String get myGroupsNewJoinButton => 'Novo / Entrar';

  @override
  String get myGroupsArchivedTitle => 'Viagens arquivadas';

  @override
  String myGroupsRenamedSuccess(String name) {
    return 'Grupo renomeado para «$name».';
  }

  @override
  String myGroupsErrorRenaming(String error) {
    return 'Erro ao renomear o grupo: $error';
  }

  @override
  String get myGroupsDeleteConfirmContent =>
      'Isto irá eliminar permanentemente esta viagem fechada e todas as despesas do arquivo. Esta ação não pode ser anulada.';

  @override
  String get myGroupsDeletedSuccess => 'Viagem eliminada do arquivo.';

  @override
  String myGroupsErrorDeleting(String error) {
    return 'Erro ao eliminar a viagem: $error';
  }

  @override
  String get myGroupsErrorLoading => 'Erro ao carregar grupos';

  @override
  String get myGroupsArchiveEmpty => 'O arquivo está vazio.';

  @override
  String get myGroupsNoActiveTrips => 'Sem viagens ativas.';

  @override
  String get myGroupsUnknownTrip => 'Viagem desconhecida';

  @override
  String myGroupsPinLabel(String pin) {
    return 'PIN: $pin';
  }

  @override
  String get myGroupsRenameTitle => 'Renomear grupo';

  @override
  String get myGroupsDeleteTooltip => 'Eliminar grupo';

  @override
  String get myGroupsRenameHint => 'Introduza o novo nome do grupo';

  @override
  String get profileUnknownUser => 'Utilizador desconhecido';

  @override
  String get profileKeyNotFound => 'ERRO: Chave não encontrada';

  @override
  String get profileDbReset => 'Base de dados reposta (Termine sessão)';

  @override
  String get profileErrorLoading => 'Erro ao carregar o perfil';

  @override
  String profileCopiedToClipboard(String type) {
    return '$type copiado para a área de transferência';
  }

  @override
  String get profileDeleteAccountTitle => 'Eliminar conta?';

  @override
  String get profileDeleteAccountContent =>
      'Isto irá eliminar permanentemente o seu perfil de utilizador e removê-lo de todas as viagens ativas. Esta ação não pode ser anulada.';

  @override
  String get profileDeletePermanently => 'Eliminar permanentemente';

  @override
  String get profileTitle => 'Perfil e definições';

  @override
  String get profileDisplayName => 'Nome de exibição';

  @override
  String get profileRecoveryKey => 'Chave de recuperação';

  @override
  String get profileRecoveryKeyHint =>
      'Guarde esta chave em segurança. Vai precisar dela para repor a conta se mudar de telemóvel.';

  @override
  String get profileRegionCurrency => 'Região e moeda';

  @override
  String get profileBankDetails => 'Dados bancários';

  @override
  String get profileBankDetailsSubtitle => 'Gerir conta para receber dinheiro';

  @override
  String get profileTermsTitle => 'Termos e aviso legal';

  @override
  String get profileTermsSubtitle =>
      'Como funciona o QuidSplit e regras de pagamento';

  @override
  String get profileAboutStudioSubtitle =>
      'A nossa história, site e outras apps';

  @override
  String get profileLogOut => 'Terminar sessão';

  @override
  String get profileDeleteAccount => 'Eliminar conta';

  @override
  String quickSplitDefaultBillTitle(String date) {
    return 'Conta - $date';
  }

  @override
  String get quickSplitStartLiveTitle => 'Iniciar mesa ao vivo';

  @override
  String get quickSplitGoLive => 'Ao vivo';

  @override
  String get quickSplitDefaultHost => 'Anfitrião';

  @override
  String get quickSplitReceiptOne => 'Talão 1';

  @override
  String quickSplitErrorStartingLive(String error) {
    return 'Não foi possível iniciar a mesa ao vivo: $error';
  }

  @override
  String get quickSplitJoinLiveTitle => 'Entrar numa mesa ao vivo';

  @override
  String get quickSplitTableCodeLabel => 'Código da mesa de 6 caracteres';

  @override
  String get quickSplitTableCodeHint => 'ex. X7K9P2';

  @override
  String get quickSplitScanQr => 'Ler QR';

  @override
  String get quickSplitYourNameLabel => 'O seu nome';

  @override
  String get quickSplitYourNameHint => 'ex. Ana, Marco';

  @override
  String get quickSplitEnterCodeAndName =>
      'Introduza o código da mesa e o seu nome.';

  @override
  String get quickSplitJoinButton => 'Entrar';

  @override
  String get quickSplitSaveBill => 'Guardar conta';

  @override
  String quickSplitSavedSuccess(String title) {
    return '«$title» guardada! Acompanhe os pagamentos em Contas guardadas.';
  }

  @override
  String quickSplitErrorSavingBill(String error) {
    return 'Erro ao guardar a conta: $error';
  }

  @override
  String get quickSplitUpdatedSuccess => 'Conta guardada atualizada!';

  @override
  String quickSplitErrorUpdatingBill(String error) {
    return 'Erro ao atualizar a conta: $error';
  }

  @override
  String get quickSplitRenameSavedBill => 'Renomear conta guardada';

  @override
  String quickSplitRenamedSuccess(String title) {
    return 'Renomeada para «$title».';
  }

  @override
  String quickSplitErrorRenamingBill(String error) {
    return 'Erro ao renomear a conta: $error';
  }

  @override
  String quickSplitErrorUpdatingPayment(String error) {
    return 'Erro ao atualizar o estado de pagamento: $error';
  }

  @override
  String get quickSplitStartNewBillTitle => 'Iniciar uma nova conta?';

  @override
  String get quickSplitClearBillTitle => 'Limpar a conta atual?';

  @override
  String quickSplitStartNewBillContent(String title) {
    return 'Isto irá limpar o ecrã para uma nova conta. A sua conta guardada «$title» continuará segura em Contas guardadas.';
  }

  @override
  String get quickSplitClearBillContent =>
      'Isto irá remover todos os itens e repor a conta.';

  @override
  String get quickSplitNewBillButton => 'Nova conta';

  @override
  String get quickSplitClearButton => 'Limpar';

  @override
  String get quickSplitNewReceiptScanned => 'Novo talão lido';

  @override
  String quickSplitFoundItemsPrompt(int count) {
    return 'Foram encontrados $count item(ns). Quer substituir a conta atual ou adicionar estes itens?';
  }

  @override
  String get quickSplitAddToCurrent => 'Adicionar à atual';

  @override
  String get quickSplitReplaceBill => 'Substituir conta';

  @override
  String quickSplitScannedItemsSuccess(int count) {
    return '$count item(ns) lido(s)! Toque nos nomes abaixo de cada item para atribuir.';
  }

  @override
  String get quickSplitScanReceipt => 'Ler talão';

  @override
  String get quickSplitTakePhotoSubtitle =>
      'Use a câmara para ler um talão em papel';

  @override
  String get quickSplitFriendNameHint => 'Nome (ex. Ana, Marco)';

  @override
  String quickSplitAlreadyAtTable(String name) {
    return '$name já está na mesa.';
  }

  @override
  String get quickSplitItemNameHint => 'Nome do item (ex. Pizza Margherita)';

  @override
  String quickSplitShareHeadingNamed(String title, String person) {
    return 'QuidSplit ($title) — Detalhe para $person:';
  }

  @override
  String quickSplitShareHeadingDefault(String person) {
    return 'Detalhe da conta QuidSplit para $person:';
  }

  @override
  String quickSplitSplitWays(int count) {
    return ' (dividido por $count)';
  }

  @override
  String quickSplitShareTipLine(String amount) {
    return '- Serviço / Gorjeta: $amount';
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
      'Partilhar detalhe (WhatsApp / SMS)';

  @override
  String get quickSplitBreakdownCopied => 'Detalhe copiado!';

  @override
  String get quickSplitSavedButton => 'Guardadas';

  @override
  String get quickSplitStartNewBillTooltip => 'Nova conta';

  @override
  String get quickSplitClearBillTooltip => 'Limpar conta';

  @override
  String get quickSplitSavedBillFallback => 'Conta guardada';

  @override
  String get quickSplitUnsavedEdits =>
      'Alterações por guardar — toque em «Guardar alterações» abaixo';

  @override
  String get quickSplitSyncedLive =>
      'Sincronizado com a mesa Live • Os pagamentos atualizam-se ao vivo';

  @override
  String get quickSplitSavedInHistory =>
      'Guardada no histórico • As marcações de pago sincronizam automaticamente';

  @override
  String get quickSplitJoinLive => 'Entrar Live';

  @override
  String get quickSplitPeopleAtTable => 'Pessoas na mesa';

  @override
  String get quickSplitUnassignedTip =>
      'Dica: Confira sempre os itens lidos com o total do talão — dobras ou reflexos podem falhar algum dígito.';

  @override
  String get quickSplitEmptyHint =>
      'Leia um talão em papel, adicione itens manualmente ou toque em Ao vivo para abrir uma mesa partilhada.';

  @override
  String get quickSplitSummaryTitle => 'Resumo da divisão';

  @override
  String get quickSplitPaidTapBreakdown => 'Pago • Toque para o detalhe';

  @override
  String get quickSplitTapQrWhatsapp => 'Toque para QR e detalhe WhatsApp';

  @override
  String get quickSplitNothingAssigned => 'Ainda nada atribuído';

  @override
  String get quickSplitSaveChanges => 'Guardar alterações';

  @override
  String get quickSplitSupportTitle => 'Poupou contas no pub?';

  @override
  String get quickSplitSupportSubtitle =>
      'Mantenha o QuidSplit sem anúncios — pague uma imperial ao criador';

  @override
  String get quickSplitScanTableQrTitle => 'Ler QR da mesa';

  @override
  String get quickSplitScanTableQrHint =>
      'Aponte a câmara para o código QR da mesa QuidSplit do anfitrião.';

  @override
  String get quickSplitBillNameHint =>
      'Nome da conta (ex. Jantar, Noite no pub)';

  @override
  String get savedBillsDeleteConfirmContent =>
      'Isto irá eliminar permanentemente esta conta guardada do seu histórico. Esta ação não pode ser anulada.';

  @override
  String get savedBillsDeletedSuccess => 'Conta guardada eliminada.';

  @override
  String savedBillsErrorDeleting(String error) {
    return 'Erro ao eliminar a conta: $error';
  }

  @override
  String get savedBillsNoFriendsAssigned => 'Sem amigos atribuídos';

  @override
  String savedBillsAllSettled(int paid, int total) {
    return 'Tudo acertado ($paid/$total)';
  }

  @override
  String get savedBillsTitle => 'Contas guardadas';

  @override
  String savedBillsErrorLoading(String error) {
    return 'Erro ao carregar contas guardadas: $error';
  }

  @override
  String get savedBillsEmptyTitle => 'Ainda não há contas guardadas.';

  @override
  String get savedBillsEmptySubtitle =>
      'Divida um talão e toque em «Guardar conta» para acompanhar quem já lhe pagou.';

  @override
  String savedBillsMeta(String date, int items, int people) {
    return '$date • $items it. • $people pes.';
  }

  @override
  String get savedBillsDeleteTooltip => 'Eliminar conta guardada';

  @override
  String get supportTipCoffeeTitle => 'Pagar um café';

  @override
  String get supportTipCoffeeSubtitle =>
      'Combustível para uma sessão noturna de código';

  @override
  String get supportTipPintTitle => 'Pagar uma imperial UK';

  @override
  String get supportTipPintSubtitle => 'Saúde do PaG Studio!';

  @override
  String get supportTipMealTitle => 'Oferecer uma refeição';

  @override
  String get supportTipMealSubtitle =>
      'Ajuda a manter servidores e atualizações';

  @override
  String get supportPurchaseError => 'Não foi possível concluir a compra.';

  @override
  String get supportStoreNotReady =>
      'As gorjetas da loja estão a ser configuradas. Obrigado por querer apoiar!';

  @override
  String get supportCheckoutError =>
      'Não é possível iniciar o pagamento neste momento.';

  @override
  String get supportThankYouTitle => 'Obrigado!';

  @override
  String get supportThankYouMessage =>
      'O seu apoio significa muito para um programador independente e ajuda a manter o QuidSplit totalmente gratuito e sem anúncios para todos.';

  @override
  String get supportYouAreWelcome => 'De nada!';

  @override
  String get supportTitle => 'Apoiar o QuidSplit';

  @override
  String get supportNoAdsTitle => 'Sem anúncios. Sem subscrições.';

  @override
  String get supportParagraph1 =>
      'O QuidSplit é desenvolvido por um programador independente com uma promessa simples: sem anúncios intrusivos, sem contas obrigatórias e sem barreiras pagas quando só quer dividir uma conta com amigos.';

  @override
  String get supportParagraph2 =>
      'Conseguimos manter a aplicação totalmente sem anúncios graças às gorjetas voluntárias de utilizadores como você. Se o QuidSplit lhe poupou tempo hoje, pode oferecer um café, uma imperial ou uma refeição abaixo.';

  @override
  String get supportChooseTip => 'Escolha uma gorjeta';

  @override
  String get supportDisclaimer =>
      'Esta é uma gorjeta única 100% opcional processada em segurança através da sua conta da loja. Não desbloqueia funcionalidades extra nem inicia uma subscrição.';

  @override
  String termsErrorSaving(String error) {
    return 'Erro ao guardar a aceitação: $error';
  }

  @override
  String get termsCardDisclaimerTitle => 'Termos de utilização e aviso legal';

  @override
  String get termsCardDisclaimerBody =>
      'O QuidSplit (da PaG Studio) é estritamente uma calculadora para dividir contas e um gerador de QR code/links. Não somos um banco nem uma instituição de pagamento e nunca retemos, recebemos ou processamos os seus fundos diretamente.';

  @override
  String get termsCard1Title => '1. Divisão rápida (OCR e discriminada)';

  @override
  String get termsCard1Body =>
      'Leia talões em papel ou introduza itens manualmente, atribua pratos e bebidas às pessoas na mesa e calcule gorjetas ou taxas de serviço proporcionais. O reconhecimento de texto é feito localmente no seu dispositivo e os reembolsos ocorrem fora do QuidSplit através da sua app bancária ou link de pagamento.';

  @override
  String get termsCard2Title => '2. Transferência bancária grátis (QR / Link)';

  @override
  String get termsCard2Body =>
      'O QuidSplit gera um código QR ou link de pagamento para transferências diretas sem limites de valor ou utilização. Para usar esta função precisa de uma conta Revolut, Monzo, Starling Bank ou PayPal, pois esses fornecedores executam a transferência real fora da nossa app.';

  @override
  String get termsCard3Title => '3. Viagens em grupo e dados bancários';

  @override
  String get termsCard3Body =>
      'Viagens em grupo regista despesas partilhadas e calcula quem deve quanto a quem. Os acertos finais ocorrem fora do QuidSplit — através de Revolut, Monzo, Starling Bank, PayPal ou transferência bancária normal na sua app bancária. Para facilitar transferências normais, a app pode mostrar os dados do beneficiário (apenas se este os guardar no perfil).';

  @override
  String termsVersionFooter(String version) {
    return 'Termos Versão $version • PaG Studio • Feito no Reino Unido 🇬🇧';
  }

  @override
  String get termsHeaderReadOnlySubtitle => 'COMO FUNCIONA O QUIDSPLIT';

  @override
  String get termsHeaderAcceptSubtitle => 'LEIA E ACEITE PARA CONTINUAR';

  @override
  String get termsCheckboxLabel =>
      'Compreendo como funciona o QuidSplit e aceito os Termos e o aviso legal acima.';

  @override
  String get termsAcceptContinueButton => 'Aceitar e continuar';

  @override
  String get welcomeEnterDisplayName => 'Introduza o seu nome de exibição.';

  @override
  String get welcomeEnterRecoveryKey => 'Introduza a sua chave de recuperação.';

  @override
  String get welcomeRestoreAccountTitle => 'Repor conta';

  @override
  String get welcomeTitle => 'Bem-vindo';

  @override
  String get welcomeRestoreSubtitle =>
      'Cole a sua chave de recuperação de 16 caracteres.';

  @override
  String get welcomeSubtitle => 'Como devem os seus amigos tratá-lo?';

  @override
  String get welcomeDisplayNameHint => 'Nome de exibição (ex. Paulo)';

  @override
  String get welcomeRestoreButton => 'Repor';

  @override
  String get welcomeCreateNewAccount => 'Não tenho chave. Criar nova conta.';

  @override
  String get welcomeRestoreViaKey => 'Já tem conta? Repor com chave';

  @override
  String get supportBannerDefaultTitle => 'Gosta do QuidSplit sem anúncios?';

  @override
  String get supportBannerDefaultSubtitle =>
      'Pague um café ou uma imperial ao criador independente';

  @override
  String get profileLanguageTitle => 'Idioma';

  @override
  String get profileSelectLanguageTitle => 'Selecionar idioma';
}
