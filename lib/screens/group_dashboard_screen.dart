import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../l10n/app_localizations.dart';
import '../services/group_service.dart';
import '../services/auth_service.dart';
import '../services/region_service.dart';

typedef StringMap = Map<String, String>;
typedef StringList = List<String>;
typedef PaidEntry = MapEntry<String, double>;
typedef JsonMap = Map<String, dynamic>;

class GroupDashboardScreen extends StatefulWidget {
  final String groupId;
  final String currentUserId;

  const GroupDashboardScreen({
    super.key,
    required this.groupId,
    this.currentUserId = 'mock_user_id',
  });

  @override
  State<GroupDashboardScreen> createState() => _GroupDashboardScreenState();
}

class _GroupDashboardScreenState extends State<GroupDashboardScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GroupService _groupService = GroupService();
  final AuthService _authService = AuthService();
  final Color _primaryColor = const Color(0xFF10B981);

  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _personNameController = TextEditingController();

  final StringMap _userNameCache = {};

  bool _isSettling = false;
  bool _showPaidBreakdown = false;
  bool _isSharingSummary = false;

  String get _effectiveCurrentUserId {
    final authUid = FirebaseAuth.instance.currentUser?.uid;
    if (authUid != null && authUid.isNotEmpty) {
      return authUid;
    }
    return widget.currentUserId;
  }

  String _formatAmount(double amount, String currencyCode) {
    return RegionService.instance.formatAmount(
      amount,
      currencyCodeOverride: currencyCode,
    );
  }

  String _currencySymbol(String currencyCode) {
    switch (currencyCode.toUpperCase()) {
      case 'PLN':
        return 'zł';
      case 'EUR':
        return '€';
      case 'GBP':
      default:
        return '£';
    }
  }

  String _formatBlikPhone(String phone) {
    final clean = phone.replaceAll(RegExp(r'[^0-9]'), '');
    if (clean.length != 9) return phone;
    return '${clean.substring(0, 3)} ${clean.substring(3, 6)} ${clean.substring(6, 9)}';
  }

  String _formatNrb(String nrb) {
    final clean = nrb.replaceAll(RegExp(r'[^0-9]'), '');
    if (clean.length != 26) return nrb;
    return '${clean.substring(0, 2)} ${clean.substring(2, 6)} ${clean.substring(6, 10)} ${clean.substring(10, 14)} ${clean.substring(14, 18)} ${clean.substring(18, 22)} ${clean.substring(22, 26)}';
  }

  String _buildQrLink(String baseLink, double amount, String currencyCode) {
    final cleanLink = baseLink.endsWith('/')
        ? baseLink.substring(0, baseLink.length - 1)
        : baseLink;
    final lower = cleanLink.toLowerCase();
    final formattedAmount = amount.toStringAsFixed(2);
    final upperCurrency = currencyCode.toUpperCase();

    if (lower.contains('monzo.me') && upperCurrency == 'GBP') {
      return '$cleanLink/$formattedAmount';
    }
    if (lower.contains('paypal.me')) {
      return '$cleanLink/$formattedAmount$upperCurrency';
    }
    return cleanLink;
  }

  String _buildEpcQrPayload({
    required String iban,
    required String holderName,
    required double amount,
  }) {
    final cleanIban = iban.replaceAll(RegExp(r'\s+'), '').toUpperCase();
    return [
      'BCD',
      '002',
      '1',
      'SCT',
      '',
      holderName,
      cleanIban,
      'EUR${amount.toStringAsFixed(2)}',
      '',
      '',
      'QuidSplit Group Settlement',
    ].join('\n');
  }

  @override
  void dispose() {
    _amountController.dispose();
    _titleController.dispose();
    _personNameController.dispose();
    super.dispose();
  }

  Future<String> _getCachedUserName(String uid) async {
    if (_userNameCache.containsKey(uid)) {
      return _userNameCache[uid]!;
    }
    final String name = await _authService.getUserName(uid);
    _userNameCache[uid] = name;
    return name;
  }

  Future<StringMap> _resolveNamesMap(Iterable<String> ids) async {
    final StringMap resolved = {};
    for (final String id in ids) {
      resolved[id] = await _getCachedUserName(id);
    }
    return resolved;
  }

  Future<String> _resolveAdminName(String adminId, String unknownLabel) async {
    if (adminId.isEmpty) return unknownLabel;
    return await _getCachedUserName(adminId);
  }

  void _showCurrencyPicker(String currentCurrency) {
    final l10n = AppLocalizations.of(context)!;
    final currencies = [
      ('GBP', '🇬🇧', l10n.groupCurrencyGbp),
      ('PLN', '🇵🇱', l10n.groupCurrencyPln),
      ('EUR', '🇪🇺', l10n.groupCurrencyEur),
    ];

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.groupTripCurrency,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 12),
              ...currencies.map((entry) {
                final String code = entry.$1;
                final String flag = entry.$2;
                final String label = entry.$3;
                final bool isSelected = currentCurrency.toUpperCase() == code;
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                  leading: Text(flag, style: const TextStyle(fontSize: 24)),
                  title: Text(
                    label,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: isSelected
                          ? _primaryColor
                          : const Color(0xFF0F172A),
                    ),
                  ),
                  trailing: isSelected
                      ? Icon(Icons.check_circle_rounded, color: _primaryColor)
                      : null,
                  onTap: () async {
                    Navigator.pop(sheetContext);
                    try {
                      await _groupService.updateGroupCurrency(
                        widget.groupId,
                        code,
                      );
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              l10n.groupErrorUpdatingCurrency(e.toString()),
                            ),
                          ),
                        );
                      }
                    }
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _addGhostUser() async {
    final l10n = AppLocalizations.of(context)!;
    final name = _personNameController.text.trim();
    if (name.isEmpty) return;

    try {
      await _groupService.addGhostUserToGroup(
        groupId: widget.groupId,
        ghostName: name,
        currentUserId: _effectiveCurrentUserId,
      );

      _personNameController.clear();
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.groupPersonAdded(name))),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.groupErrorAddingPerson(e.toString()))),
        );
      }
    }
  }

  void _showAddPersonDialog() {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.groupAddPerson),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.groupAddPersonHint,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _personNameController,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  labelText: l10n.groupFriendNameLabel,
                  prefixIcon: const Icon(Icons.person),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.commonCancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
            onPressed: _addGhostUser,
            child: Text(
              l10n.commonAdd,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showAddExpenseDialog(
    List<dynamic> memberIds,
    String currencyCode,
  ) async {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (loadingContext) => const Center(child: CircularProgressIndicator()),
    );

    final String currentUid = _effectiveCurrentUserId;
    final StringMap membersMap = {};
    for (String id in memberIds) {
      membersMap[id] = await _getCachedUserName(id);
    }

    if (mounted) Navigator.pop(context);

    String? selectedPayerId;
    if (membersMap.containsKey(currentUid)) {
      selectedPayerId = currentUid;
    } else if (membersMap.isNotEmpty) {
      selectedPayerId = membersMap.keys.first;
    }

    final String symbol = _currencySymbol(currencyCode);

    if (mounted) {
      showDialog(
        context: context,
        builder: (dialogContext) => StatefulBuilder(
          builder: (builderContext, setDialogState) => AlertDialog(
            title: Text(l10n.groupAddNewExpense),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: _titleController,
                    decoration: InputDecoration(
                      labelText: l10n.groupExpenseWhatForHint,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: l10n.transferAmountLabel(symbol),
                      prefixText: '$symbol ',
                    ),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: l10n.groupWhoPaid,
                      prefixIcon: const Icon(Icons.person),
                    ),
                    initialValue: selectedPayerId,
                    isExpanded: true,
                    items: membersMap.entries.map((entry) {
                      return DropdownMenuItem<String>(
                        value: entry.key,
                        child: Text(entry.value, style: const TextStyle(fontWeight: FontWeight.bold)),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        setDialogState(() {
                          selectedPayerId = newValue;
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(l10n.commonCancel),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
                onPressed: () => _addExpense(selectedPayerId ?? currentUid),
                child: Text(
                  l10n.commonAdd,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

  Future<void> _addExpense(String payerId) async {
    final l10n = AppLocalizations.of(context)!;
    final amountText = _amountController.text.trim().replaceAll(',', '.');
    final title = _titleController.text.trim();

    if (amountText.isEmpty || title.isEmpty) return;

    final amount = double.tryParse(amountText);
    if (amount == null || amount <= 0) return;

    try {
      await _firestore
          .collection('groups')
          .doc(widget.groupId)
          .collection('expenses')
          .add({
        'title': title,
        'amount': amount,
        'paidBy': payerId,
        'timestamp': FieldValue.serverTimestamp(),
      });

      _amountController.clear();
      _titleController.clear();
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.groupErrorAddingExpense(e.toString()))),
        );
      }
    }
  }

  Future<void> _showEditExpenseDialog(
    String expenseId,
    String currentTitle,
    double currentAmount,
    String currentPaidBy,
    List<dynamic> memberIds,
    String currencyCode,
  ) async {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (loadingContext) => const Center(child: CircularProgressIndicator()),
    );

    final StringMap membersMap = {};
    for (String id in memberIds) {
      membersMap[id] = await _getCachedUserName(id);
    }

    if (mounted) Navigator.pop(context);

    final TextEditingController editTitleController = TextEditingController(text: currentTitle);
    final TextEditingController editAmountController = TextEditingController(text: currentAmount.toString());

    String? selectedPayerId;
    if (membersMap.containsKey(currentPaidBy)) {
      selectedPayerId = currentPaidBy;
    } else if (membersMap.isNotEmpty) {
      selectedPayerId = membersMap.keys.first;
    }

    final String symbol = _currencySymbol(currencyCode);

    if (mounted) {
      showDialog(
        context: context,
        builder: (dialogContext) => StatefulBuilder(
          builder: (builderContext, setDialogState) => AlertDialog(
            title: Text(l10n.groupEditDeleteExpense),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: editTitleController,
                    decoration: InputDecoration(labelText: l10n.groupExpenseWhatFor),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: editAmountController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: l10n.transferAmountLabel(symbol),
                      prefixText: '$symbol ',
                    ),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: l10n.groupWhoPaid,
                      prefixIcon: const Icon(Icons.person),
                    ),
                    initialValue: selectedPayerId,
                    isExpanded: true,
                    items: membersMap.entries.map((entry) {
                      return DropdownMenuItem<String>(
                        value: entry.key,
                        child: Text(entry.value, style: const TextStyle(fontWeight: FontWeight.bold)),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        setDialogState(() {
                          selectedPayerId = newValue;
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
            actions: [
              TextButton.icon(
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                onPressed: () async {
                  try {
                    await _firestore
                        .collection('groups')
                        .doc(widget.groupId)
                        .collection('expenses')
                        .doc(expenseId)
                        .delete();

                    if (dialogContext.mounted) {
                      Navigator.pop(dialogContext);
                    }
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.groupExpenseDeleted)),
                      );
                    }
                  } catch (e) {
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            l10n.groupErrorDeletingExpense(e.toString()),
                          ),
                        ),
                      );
                    }
                  }
                },
                icon: const Icon(Icons.delete, size: 18),
                label: Text(l10n.commonDelete),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(l10n.commonCancel),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
                onPressed: () async {
                  final title = editTitleController.text.trim();
                  final amount = double.tryParse(
                    editAmountController.text.trim().replaceAll(',', '.'),
                  );

                  if (title.isEmpty || amount == null || amount <= 0 || selectedPayerId == null) return;

                  try {
                    await _firestore
                        .collection('groups')
                        .doc(widget.groupId)
                        .collection('expenses')
                        .doc(expenseId)
                        .update({
                      'title': title,
                      'amount': amount,
                      'paidBy': selectedPayerId,
                    });

                    if (dialogContext.mounted) {
                      Navigator.pop(dialogContext);
                    }
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.groupExpenseUpdated)),
                      );
                    }
                  } catch (e) {
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            l10n.groupErrorUpdatingExpense(e.toString()),
                          ),
                        ),
                      );
                    }
                  }
                },
                child: Text(
                  l10n.commonSave,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

  Future<void> _settleGroup() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isSettling = true);
    try {
      await _groupService.settleGroup(widget.groupId, _effectiveCurrentUserId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.groupSettledSuccess)),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.groupErrorSettling(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isSettling = false);
    }
  }

  Future<void> _showPaymentDetails(
    String creditorId,
    String creditorName,
    double amount,
    String currencyCode,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final doc = await _firestore.collection('users').doc(creditorId).get();

      if (!doc.exists) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.groupUserNoAccount)),
          );
        }
        return;
      }

      final data = doc.data() as JsonMap;
      final String realName =
          (data['displayName'] ?? data['name'] ?? creditorName).toString();
      final String sortCode = (data['sortCode'] ?? '').toString().trim();
      final String accountNumber = (data['accountNumber'] ?? '').toString().trim();
      final String blikPhone = (data['blikPhone'] ?? '').toString().trim();
      final String plAccountNumber = (data['plAccountNumber'] ?? '').toString().trim();
      final String iban = (data['iban'] ?? '').toString().trim();
      final String ibanName = (data['ibanName'] ?? '').toString().trim();
      final String paymentLink = (data['paymentLink'] ?? '').toString().trim();

      final bool hasUk = sortCode.isNotEmpty || accountNumber.isNotEmpty;
      final bool hasBlik = blikPhone.isNotEmpty;
      final bool hasPlAcc = plAccountNumber.isNotEmpty;
      final bool hasIban = iban.isNotEmpty;
      final bool isEur = currencyCode.toUpperCase() == 'EUR';

      if (!hasUk && !hasBlik && !hasPlAcc && !hasIban && paymentLink.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.groupNoBankDetails(realName))),
          );
        }
        return;
      }

      final String cleanSortCode = sortCode.replaceAll(RegExp(r'[^0-9]'), '');
      final String displaySortCode = cleanSortCode.length >= 6
          ? '${cleanSortCode.substring(0, 2)}-${cleanSortCode.substring(2, 4)}-${cleanSortCode.substring(4, 6)}'
          : sortCode;
      final String cleanPlAccountNumber =
          plAccountNumber.replaceAll(RegExp(r'[^0-9]'), '');
      final String resolvedPaymentLink = paymentLink.isNotEmpty
          ? _buildQrLink(paymentLink, amount, currencyCode)
          : '';

      final String formattedMoney = _formatAmount(amount, currencyCode);

      final StringBuffer shareBuf = StringBuffer();
      shareBuf.writeln(l10n.groupShareSettlementHeader(formattedMoney, realName));
      if (resolvedPaymentLink.isNotEmpty) {
        shareBuf.writeln(l10n.groupSharePayOnline(resolvedPaymentLink));
      }
      if (hasBlik) {
        shareBuf.writeln(l10n.groupShareBlik(_formatBlikPhone(blikPhone)));
      }
      if (hasPlAcc) {
        shareBuf.writeln(l10n.groupShareNrb(_formatNrb(plAccountNumber)));
      }
      if (hasIban) {
        if (ibanName.isNotEmpty) shareBuf.writeln(l10n.groupShareRecipient(ibanName));
        shareBuf.writeln(l10n.groupShareIban(iban));
      }
      if (hasUk) {
        if (displaySortCode.isNotEmpty) shareBuf.writeln(l10n.groupShareSortCode(displaySortCode));
        if (accountNumber.isNotEmpty) shareBuf.writeln(l10n.groupShareAccount(accountNumber));
      }
      final String shareMessage = shareBuf.toString().trim();

      if (mounted) {
        showDialog(
          context: context,
          builder: (dialogContext) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text(
              l10n.groupPayUser(realName),
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF0F172A)),
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    formattedMoney,
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF10B981),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (resolvedPaymentLink.isNotEmpty) ...[
                    SizedBox(
                      width: 180,
                      height: 180,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: QrImageView(
                          data: resolvedPaymentLink,
                          eyeStyle: const QrEyeStyle(
                            eyeShape: QrEyeShape.square,
                            color: Color(0xFF0F172A),
                          ),
                          dataModuleStyle: const QrDataModuleStyle(
                            dataModuleShape: QrDataModuleShape.square,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  if (hasBlik) ...[
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: _primaryColor.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: _primaryColor.withValues(alpha: 0.35)),
                      ),
                      child: Column(
                        children: [
                          Text(
                            l10n.groupBlikHeading,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: _primaryColor,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _formatBlikPhone(blikPhone),
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.2,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            alignment: WrapAlignment.center,
                            children: [
                              OutlinedButton.icon(
                                onPressed: () {
                                  Clipboard.setData(ClipboardData(text: blikPhone));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(l10n.groupBlikPhoneCopied)),
                                  );
                                },
                                icon: const Icon(Icons.copy, size: 15),
                                label: Text(l10n.transferCopyPhone),
                              ),
                              OutlinedButton.icon(
                                onPressed: () {
                                  final cleanAmt = amount
                                      .toStringAsFixed(2)
                                      .replaceAll('.', ',');
                                  Clipboard.setData(ClipboardData(text: cleanAmt));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(l10n.transferAmountCopied)),
                                  );
                                },
                                icon: const Icon(Icons.copy, size: 15),
                                label: Text(l10n.transferCopyAmount),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (hasPlAcc) ...[
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.bankSummaryNrb,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _formatNrb(plAccountNumber),
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w900,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.copy, size: 20, color: Color(0xFF64748B)),
                            onPressed: () {
                              Clipboard.setData(
                                ClipboardData(
                                  text: cleanPlAccountNumber.isNotEmpty
                                      ? cleanPlAccountNumber
                                      : plAccountNumber,
                                ),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(l10n.groupNrbCopied)),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (hasIban) ...[
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Column(
                        children: [
                          if (paymentLink.isEmpty && isEur) ...[
                            Text(
                              l10n.groupSepaEpcQrCode,
                              style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: 170,
                              height: 170,
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.grey.shade300),
                                ),
                                child: QrImageView(
                                  data: _buildEpcQrPayload(
                                    iban: iban,
                                    holderName: ibanName.isNotEmpty ? ibanName : realName,
                                    amount: amount,
                                  ),
                                  eyeStyle: const QrEyeStyle(
                                    eyeShape: QrEyeShape.square,
                                    color: Color(0xFF0F172A),
                                  ),
                                  dataModuleStyle: const QrDataModuleStyle(
                                    dataModuleShape: QrDataModuleShape.square,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      l10n.bankSummaryIban,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF64748B),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      iban,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xFF0F172A),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.copy, size: 20, color: Color(0xFF64748B)),
                                onPressed: () {
                                  Clipboard.setData(ClipboardData(text: iban));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(l10n.groupIbanCopied)),
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (hasUk)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.bankSummarySortCode,
                                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF64748B)),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    displaySortCode,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 1.5,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                ],
                              ),
                              IconButton(
                                icon: const Icon(Icons.copy, size: 20, color: Color(0xFF64748B)),
                                tooltip: l10n.groupCopySortCode,
                                onPressed: () {
                                  Clipboard.setData(ClipboardData(text: cleanSortCode));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(l10n.groupSortCodeCopied)),
                                  );
                                },
                              ),
                            ],
                          ),
                          const Divider(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.bankSummaryAccountNumber,
                                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF64748B)),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    accountNumber,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 1.5,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                ],
                              ),
                              IconButton(
                                icon: const Icon(Icons.copy, size: 20, color: Color(0xFF64748B)),
                                tooltip: l10n.groupCopyAccountNumber,
                                onPressed: () {
                                  Clipboard.setData(ClipboardData(text: accountNumber));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(l10n.groupAccountNumberCopied)),
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: const BorderSide(color: Color(0xFF0F172A)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      icon: const Icon(Icons.share, color: Color(0xFF0F172A), size: 20),
                      label: Text(
                        l10n.groupCopyForWhatsapp,
                        style: const TextStyle(color: Color(0xFF0F172A), fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: shareMessage));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(l10n.groupPaymentMessageCopied)),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(
                  l10n.commonClose,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      debugPrint('Payment details error: $e');
    }
  }

  Map<String, double> _calculatePaidTotals(
    List<QueryDocumentSnapshot> expenses,
    List<dynamic> members,
  ) {
    final Map<String, double> totals = {};
    for (final dynamic member in members) {
      final String id = member.toString();
      if (id.isNotEmpty) {
        totals[id] = 0.0;
      }
    }

    for (final QueryDocumentSnapshot doc in expenses) {
      final JsonMap data = doc.data() as JsonMap;
      final double amount = (data['amount'] as num?)?.toDouble() ?? 0.0;
      final String paidById = (data['paidBy'] ?? _effectiveCurrentUserId).toString();
      totals[paidById] = (totals[paidById] ?? 0.0) + amount;
    }

    return totals;
  }

  Future<void> _shareSettlementSummary({
    required String tripName,
    required String tripPin,
    required String currencyCode,
    required double totalSpent,
    required double perPerson,
    required int memberCount,
    required Map<String, double> paidTotals,
    required List<dynamic> settlement,
  }) async {
    if (_isSharingSummary) return;
    final l10n = AppLocalizations.of(context)!;

    setState(() => _isSharingSummary = true);
    try {
      final Set<String> allIds = <String>{...paidTotals.keys};
      for (final dynamic s in settlement) {
        allIds.add(s['fromUserId'].toString());
        allIds.add(s['toUserId'].toString());
      }

      final StringMap realNames = await _resolveNamesMap(allIds);

      final List<PaidEntry> sortedPaid = paidTotals.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));

      final StringBuffer sb = StringBuffer();
      final String heading = tripName.isNotEmpty
          ? l10n.groupSummaryHeadingName(tripName)
          : l10n.groupSummaryHeadingPin(tripPin);

      sb.writeln(heading);
      sb.writeln(
        l10n.groupSummaryTotalSpent(
          _formatAmount(totalSpent, currencyCode),
          l10n.groupPersonCount(memberCount),
        ),
      );
      sb.writeln(
        l10n.groupSummaryPerPerson(_formatAmount(perPerson, currencyCode)),
      );

      if (sortedPaid.isNotEmpty) {
        sb.writeln('\n${l10n.groupSummaryWhoPaid}');
        for (final PaidEntry entry in sortedPaid) {
          final String name = realNames[entry.key] ?? l10n.commonUnknown;
          sb.writeln('• $name: ${_formatAmount(entry.value, currencyCode)}');
        }
      }

      sb.writeln('\n${l10n.groupSummaryFinalSettlement}');
      if (settlement.isEmpty) {
        sb.writeln(l10n.groupSummaryEveryoneEven);
      } else {
        for (final dynamic s in settlement) {
          final double amount = (s['amount'] as num).toDouble();
          final String fromName = realNames[s['fromUserId'].toString()] ?? l10n.commonUnknown;
          final String toName = realNames[s['toUserId'].toString()] ?? l10n.commonUnknown;
          final bool isPaid = s['isPaid'] ?? false;
          final String statusSuffix = isPaid ? l10n.groupSummaryPaidSuffix : '';
          sb.writeln('• $fromName → $toName: ${_formatAmount(amount, currencyCode)}$statusSuffix');
        }
      }

      await SharePlus.instance.share(
        ShareParams(text: sb.toString().trim()),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.groupErrorSharingSummary(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isSharingSummary = false);
    }
  }

  Widget _buildTripSummaryCard({
    required AppLocalizations l10n,
    required String currencyCode,
    required double totalSpent,
    required double perPerson,
    required int memberCount,
    required int expenseCount,
    required Map<String, double> paidTotals,
  }) {
    final List<PaidEntry> sortedPaid = paidTotals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.groupTotalSpentLabel,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF64748B),
                          letterSpacing: 0.6,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _formatAmount(totalSpent, currencyCode),
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.groupExpenseCount(expenseCount),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
                VerticalDivider(
                  width: 24,
                  thickness: 1,
                  color: Colors.grey.shade300,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.groupPerPersonLabel,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF64748B),
                          letterSpacing: 0.6,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _formatAmount(perPerson, currencyCode),
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: _primaryColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.groupPersonCount(memberCount),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (sortedPaid.isNotEmpty) ...[
            const SizedBox(height: 12),
            Divider(height: 1, color: Colors.grey.shade200),
            InkWell(
              onTap: () {
                setState(() {
                  _showPaidBreakdown = !_showPaidBreakdown;
                });
              },
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 2),
                child: Row(
                  children: [
                    Icon(
                      Icons.people_outline,
                      size: 18,
                      color: _primaryColor,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.groupWhoPaidWhat,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),
                    Icon(
                      _showPaidBreakdown
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      size: 20,
                      color: const Color(0xFF64748B),
                    ),
                  ],
                ),
              ),
            ),
            if (_showPaidBreakdown)
              FutureBuilder<StringMap>(
                future: _resolveNamesMap(
                  sortedPaid.map((entry) => entry.key),
                ),
                builder: (context, snapshot) {
                  final StringMap names = snapshot.data ?? {};
                  return Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Column(
                      children: sortedPaid.map((entry) {
                        final String displayName =
                            names[entry.key] ?? (_userNameCache[entry.key] ?? '...');
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  displayName,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF334155),
                                  ),
                                ),
                              ),
                              Text(
                                _formatAmount(entry.value, currencyCode),
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  );
                },
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildSettlementResults({
    required AppLocalizations l10n,
    required List<dynamic> settlement,
    required bool isAdmin,
    required List<QueryDocumentSnapshot> expenses,
    required List<dynamic> members,
    required String tripPin,
    required String tripName,
    required String currencyCode,
  }) {
    final Map<String, double> paidTotals = _calculatePaidTotals(expenses, members);
    final double totalSpent = paidTotals.values.fold(0.0, (acc, v) => acc + v);
    final int memberCount = paidTotals.length;
    final double perPerson = memberCount > 0 ? totalSpent / memberCount : 0.0;

    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.all(24),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.groupFinalSettlement,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF0F172A),
                  ),
                ),
                TextButton.icon(
                  onPressed: _isSharingSummary
                      ? null
                      : () => _shareSettlementSummary(
                            tripName: tripName,
                            tripPin: tripPin,
                            currencyCode: currencyCode,
                            totalSpent: totalSpent,
                            perPerson: perPerson,
                            memberCount: memberCount,
                            paidTotals: paidTotals,
                            settlement: settlement,
                          ),
                  style: TextButton.styleFrom(
                    backgroundColor: _primaryColor.withValues(alpha: 0.12),
                    foregroundColor: _primaryColor,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: _isSharingSummary
                      ? SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: _primaryColor,
                          ),
                        )
                      : const Icon(Icons.share, size: 18),
                  label: Text(
                    l10n.commonShare,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildTripSummaryCard(
              l10n: l10n,
              currencyCode: currencyCode,
              totalSpent: totalSpent,
              perPerson: perPerson,
              memberCount: memberCount,
              expenseCount: expenses.length,
              paidTotals: paidTotals,
            ),
            const SizedBox(height: 16),
            if (settlement.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.0),
                child: Center(
                  child: Text(
                    l10n.groupSettledEven,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              )
            else
              ...settlement.map((s) {
                final double amount = (s['amount'] as num).toDouble();
                final String fromId = s['fromUserId'];
                final String toId = s['toUserId'];

                final bool isPaid = s['isPaid'] ?? false;

                return FutureBuilder<StringList>(
                  future: Future.wait([
                    _getCachedUserName(fromId),
                    _getCachedUserName(toId),
                  ]),
                  builder: (builderContext, snapshot) {
                    String fromName = _userNameCache[fromId] ?? '...';
                    String toName = _userNameCache[toId] ?? '...';

                    if (snapshot.hasData) {
                      fromName = snapshot.data![0];
                      toName = snapshot.data![1];
                    }

                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      color: isPaid ? Colors.grey.shade50 : Colors.green.shade50,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: isPaid ? Colors.grey.shade300 : Colors.green.shade200,
                        ),
                      ),
                      child: ListTile(
                        onTap: !isPaid
                            ? () => _showPaymentDetails(
                                  toId,
                                  toName,
                                  amount,
                                  currencyCode,
                                )
                            : null,
                        leading: Icon(
                          isPaid ? Icons.check_circle : Icons.payment,
                          color: isPaid ? Colors.grey : Colors.green,
                        ),
                        title: Text(
                          l10n.groupMustPay(fromName, toName),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            decoration: isPaid ? TextDecoration.lineThrough : null,
                            color: isPaid ? Colors.grey.shade600 : Colors.black,
                          ),
                        ),
                        subtitle: isPaid
                            ? Text(
                                l10n.historySettled,
                                style: TextStyle(
                                  color: Colors.grey.shade500,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            : null,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (!isPaid)
                              IconButton(
                                icon: Icon(Icons.account_balance, color: _primaryColor),
                                tooltip: l10n.groupPaymentDetailsTooltip,
                                onPressed: () => _showPaymentDetails(
                                  toId,
                                  toName,
                                  amount,
                                  currencyCode,
                                ),
                              ),
                            Text(
                              _formatAmount(amount, currencyCode),
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: isPaid ? Colors.grey.shade500 : Colors.green,
                                decoration: isPaid ? TextDecoration.lineThrough : null,
                              ),
                            ),
                            if (isAdmin ||
                                fromId == _effectiveCurrentUserId ||
                                toId == _effectiveCurrentUserId)
                              Checkbox(
                                value: isPaid,
                                activeColor: Colors.grey,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                                onChanged: (bool? newValue) async {
                                  if (newValue != null) {
                                    try {
                                      await _groupService.toggleDebtPaymentStatus(
                                        widget.groupId,
                                        fromId,
                                        toId,
                                        newValue,
                                      );
                                    } catch (e) {
                                      if (mounted) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              l10n.commonError(e.toString()),
                                            ),
                                          ),
                                        );
                                      }
                                    }
                                  }
                                },
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomActionPanel(
    AppLocalizations l10n,
    bool isAdmin,
    String adminName,
    List<dynamic> members,
    String currencyCode,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _showAddPersonDialog,
                    icon: const Icon(Icons.person_add, color: Colors.white, size: 20),
                    label: Text(
                      l10n.groupAddPerson,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 19, 45, 105),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _showAddExpenseDialog(members, currencyCode),
                    icon: const Icon(Icons.add, color: Colors.white, size: 20),
                    label: Text(
                      l10n.groupAddExpense,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
            if (isAdmin) ...[
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _isSettling ? null : _settleGroup,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 205, 3, 77),
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: _isSettling
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                        l10n.groupSettleUpButton,
                        style: const TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                      ),
              ),
            ] else ...[
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline, size: 18, color: Color(0xFF64748B)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.groupOnlyAdminCanSettle(adminName),
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF475569),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final String currentUid = _effectiveCurrentUserId;

    return StreamBuilder<DocumentSnapshot>(
      stream: _firestore.collection('groups').doc(widget.groupId).snapshots(),
      builder: (context, groupSnapshot) {
        if (groupSnapshot.hasError) {
          return Scaffold(
            backgroundColor: const Color(0xFFF8FAFC),
            appBar: AppBar(
              title: Text(
                l10n.groupDashboardTitle,
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
              backgroundColor: _primaryColor,
              iconTheme: const IconThemeData(color: Colors.white),
              elevation: 0,
            ),
            body: Center(child: Text(l10n.groupErrorLoadingData)),
          );
        }
        if (groupSnapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            backgroundColor: const Color(0xFFF8FAFC),
            appBar: AppBar(
              title: Text(
                l10n.groupDashboardTitle,
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
              backgroundColor: _primaryColor,
              iconTheme: const IconThemeData(color: Colors.white),
              elevation: 0,
            ),
            body: Center(child: CircularProgressIndicator(color: _primaryColor)),
          );
        }

        final groupData = groupSnapshot.data?.data() as JsonMap?;
        if (groupData == null) {
          return Scaffold(
            backgroundColor: const Color(0xFFF8FAFC),
            appBar: AppBar(
              title: Text(
                l10n.groupDashboardTitle,
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
              backgroundColor: _primaryColor,
              iconTheme: const IconThemeData(color: Colors.white),
              elevation: 0,
            ),
            body: Center(child: Text(l10n.groupNotFound)),
          );
        }

        final bool isClosed = groupData['status'] == 'closed';
        final String adminId = (groupData['adminId'] ?? '').toString();
        final bool isAdmin = adminId == currentUid;
        final List<dynamic> settlementData = groupData['settlement'] ?? [];
        final List<dynamic> members = groupData['members'] as List<dynamic>? ?? [];
        final String tripPin = (groupData['pin'] ?? 'ERROR').toString();
        final String tripName = (groupData['name'] ?? groupData['title'] ?? '').toString().trim();
        final String currencyCode =
            (groupData['currencyCode'] ?? 'GBP').toString().toUpperCase();

        return Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
          appBar: AppBar(
            title: Text(
              tripName.isNotEmpty ? tripName : l10n.groupDashboardTitle,
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
            backgroundColor: _primaryColor,
            iconTheme: const IconThemeData(color: Colors.white),
            elevation: 0,
            actions: [
              if (isAdmin && !isClosed)
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 10, 12, 10),
                  child: TextButton(
                    onPressed: () => _showCurrencyPicker(currencyCode),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.white.withValues(alpha: 0.2),
                      foregroundColor: Colors.white,
                      minimumSize: Size.zero,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      currencyCode,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          body: FutureBuilder<String>(
            future: _resolveAdminName(adminId, l10n.commonUnknown),
            builder: (context, adminSnapshot) {
              final String adminName = adminSnapshot.data ?? '...';

              return StreamBuilder<QuerySnapshot>(
                stream: _firestore
                    .collection('groups')
                    .doc(widget.groupId)
                    .collection('expenses')
                    .orderBy('timestamp', descending: true)
                    .snapshots(),
                builder: (context, expenseSnapshot) {
                  final List<QueryDocumentSnapshot> expenses = expenseSnapshot.data?.docs ?? [];

                  return CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: Container(
                          width: double.infinity,
                          color: const Color(0xFFF8FAFC),
                          padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                          child: Column(
                            children: [
                              Text(
                                l10n.groupPinLabel,
                                style: const TextStyle(
                                  color: Color(0xFF0F172A),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                tripPin,
                                style: TextStyle(
                                  color: _primaryColor,
                                  fontSize: 40,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 8,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: Colors.grey.shade300),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.admin_panel_settings, color: _primaryColor, size: 16),
                                    const SizedBox(width: 6),
                                    Text(
                                      l10n.groupAdminBadge(adminName, currencyCode),
                                      style: const TextStyle(
                                        color: Color(0xFF0F172A),
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (isClosed)
                                Container(
                                  margin: const EdgeInsets.only(top: 12),
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(12)),
                                  child: Text(
                                    l10n.groupSettledClosedBadge,
                                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      if (expenseSnapshot.hasError)
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Center(child: Text(l10n.groupErrorLoadingExpenses)),
                          ),
                        )
                      else if (expenseSnapshot.connectionState == ConnectionState.waiting)
                        const SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.all(32),
                            child: Center(child: CircularProgressIndicator()),
                          ),
                        )
                      else if (expenses.isEmpty)
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
                            child: Center(
                              child: Text(
                                l10n.groupNoExpensesYet,
                                style: const TextStyle(color: Colors.grey, fontSize: 16),
                              ),
                            ),
                          ),
                        )
                      else
                        SliverPadding(
                          padding: const EdgeInsets.all(16),
                          sliver: SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                final expDoc = expenses[index];
                                final expenseId = expDoc.id;
                                final expData = expDoc.data() as JsonMap;

                                final amount = (expData['amount'] as num?)?.toDouble() ?? 0.0;
                                final title = expData['title'] ?? l10n.commonUnknown;
                                final String paidById = expData['paidBy'] ?? currentUid;

                                return Card(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                  child: ListTile(
                                    onTap: () {
                                      if (!isClosed) {
                                        _showEditExpenseDialog(
                                          expenseId,
                                          title,
                                          amount,
                                          paidById,
                                          members,
                                          currencyCode,
                                        );
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text(l10n.groupCannotEditSettled)),
                                        );
                                      }
                                    },
                                    contentPadding: const EdgeInsets.all(16),
                                    leading: CircleAvatar(
                                      backgroundColor: _primaryColor.withValues(alpha: 0.1),
                                      child: Icon(Icons.receipt_long, color: _primaryColor),
                                    ),
                                    title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                                    subtitle: FutureBuilder<String>(
                                      future: _getCachedUserName(paidById),
                                      builder: (context, snapshot) {
                                        final name = snapshot.data ??
                                            (_userNameCache[paidById] ?? '...');
                                        return Text(
                                          !isClosed
                                              ? l10n.groupPaidByTapToEdit(name)
                                              : l10n.groupPaidBy(name),
                                        );
                                      },
                                    ),
                                    trailing: Text(
                                      _formatAmount(amount, currencyCode),
                                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                );
                              },
                              childCount: expenses.length,
                            ),
                          ),
                        ),
                      if (isClosed)
                        SliverToBoxAdapter(
                          child: _buildSettlementResults(
                            l10n: l10n,
                            settlement: settlementData,
                            isAdmin: isAdmin,
                            expenses: expenses,
                            members: members,
                            tripPin: tripPin,
                            tripName: tripName,
                            currencyCode: currencyCode,
                          ),
                        )
                      else
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: _buildBottomActionPanel(
                              l10n,
                              isAdmin,
                              adminName,
                              members,
                              currencyCode,
                            ),
                          ),
                        ),
                    ],
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}