import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../services/group_service.dart';
import '../services/auth_service.dart';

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

  final Map<String, String> _userNameCache = {};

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

  @override
  void dispose() {
    _amountController.dispose();
    _titleController.dispose();
    _personNameController.dispose();
    super.dispose();
  }

  Future<String> _getCachedUserName(
    String uid, {
    bool showYou = true,
  }) async {
    if (showYou && uid == _effectiveCurrentUserId) {
      return 'You';
    }
    if (_userNameCache.containsKey(uid)) {
      return _userNameCache[uid]!;
    }
    final String name = await _authService.getUserName(uid);
    _userNameCache[uid] = name;
    return name;
  }

  Future<Map<String, String>> _resolveNamesMap(
    Iterable<String> ids, {
    bool showYou = true,
  }) async {
    final Map<String, String> resolved = {};
    for (final String id in ids) {
      resolved[id] = await _getCachedUserName(id, showYou: showYou);
    }
    return resolved;
  }

  Future<String> _resolveAdminName(String adminId) async {
    if (adminId.isEmpty) return 'Unknown';
    return await _getCachedUserName(adminId, showYou: true);
  }

  Future<void> _addGhostUser() async {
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
          SnackBar(content: Text('$name added to the group!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error adding person: $e')),
        );
      }
    }
  }

  void _showAddPersonDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add Person'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Add someone who doesn\'t have the app. You can assign expenses to them later.',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _personNameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Friend\'s Name (e.g., Aga)',
                  prefixIcon: Icon(Icons.person),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
            onPressed: _addGhostUser,
            child: const Text('Add', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Future<void> _showAddExpenseDialog(List<dynamic> memberIds) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (loadingContext) => const Center(child: CircularProgressIndicator()),
    );

    final String currentUid = _effectiveCurrentUserId;
    Map<String, String> membersMap = {};
    for (String id in memberIds) {
      membersMap[id] = await _getCachedUserName(id, showYou: true);
    }

    if (mounted) Navigator.pop(context);

    String? selectedPayerId;
    if (membersMap.containsKey(currentUid)) {
      selectedPayerId = currentUid;
    } else if (membersMap.isNotEmpty) {
      selectedPayerId = membersMap.keys.first;
    }

    if (mounted) {
      showDialog(
        context: context,
        builder: (dialogContext) => StatefulBuilder(
          builder: (builderContext, setDialogState) => AlertDialog(
            title: const Text('Add New Expense'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'What for? (e.g., Pizza, Taxi)',
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Amount (£)',
                      prefixIcon: Icon(Icons.currency_pound),
                    ),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Who paid?',
                      prefixIcon: Icon(Icons.person),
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
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
                onPressed: () => _addExpense(selectedPayerId ?? currentUid),
                child: const Text('Add', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      );
    }
  }

  Future<void> _addExpense(String payerId) async {
    final amountText = _amountController.text.trim();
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
          SnackBar(content: Text('Error adding expense: $e')),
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
  ) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (loadingContext) => const Center(child: CircularProgressIndicator()),
    );

    Map<String, String> membersMap = {};
    for (String id in memberIds) {
      membersMap[id] = await _getCachedUserName(id, showYou: true);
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

    if (mounted) {
      showDialog(
        context: context,
        builder: (dialogContext) => StatefulBuilder(
          builder: (builderContext, setDialogState) => AlertDialog(
            title: const Text('Edit / Delete Expense'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: editTitleController,
                    decoration: const InputDecoration(labelText: 'What for?'),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: editAmountController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Amount (£)',
                      prefixIcon: Icon(Icons.currency_pound),
                    ),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Who paid?',
                      prefixIcon: Icon(Icons.person),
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
                        const SnackBar(content: Text('Expense deleted successfully')),
                      );
                    }
                  } catch (e) {
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error deleting expense: $e')),
                      );
                    }
                  }
                },
                icon: const Icon(Icons.delete, size: 18),
                label: const Text('Delete'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
                onPressed: () async {
                  final title = editTitleController.text.trim();
                  final amount = double.tryParse(editAmountController.text.trim());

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
                        const SnackBar(content: Text('Expense updated successfully')),
                      );
                    }
                  } catch (e) {
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error updating expense: $e')),
                      );
                    }
                  }
                },
                child: const Text('Save', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      );
    }
  }

  Future<void> _settleGroup() async {
    setState(() => _isSettling = true);
    try {
      await _groupService.settleGroup(widget.groupId, _effectiveCurrentUserId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Group settled successfully!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error settling group: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSettling = false);
    }
  }

  Future<void> _showPaymentDetails(String creditorId, String creditorName, double amount) async {
    try {
      final doc = await _firestore.collection('users').doc(creditorId).get();

      if (!doc.exists) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('This user does not have an account.')),
          );
        }
        return;
      }

      final data = doc.data() as Map<String, dynamic>;
      final String realName = data['name'] ?? creditorName;
      final String sortCode = (data['sortCode'] ?? '').toString().trim();
      final String accountNumber = (data['accountNumber'] ?? '').toString().trim();
      final String paymentLink = (data['paymentLink'] ?? '').toString().trim();

      if (sortCode.isEmpty && accountNumber.isEmpty && paymentLink.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('No bank details saved for $realName.')),
          );
        }
        return;
      }

      final String cleanSortCode = sortCode.replaceAll(RegExp(r'[^0-9]'), '');
      final String displaySortCode = cleanSortCode.length >= 6
          ? '${cleanSortCode.substring(0, 2)}-${cleanSortCode.substring(2, 4)}-${cleanSortCode.substring(4, 6)}'
          : sortCode;

      final String formattedAmount = amount.toStringAsFixed(2);
      final String shareMessage = paymentLink.isNotEmpty
          ? 'Quid Split settlement: £$formattedAmount to $realName.\nPay online: $paymentLink\nSort Code: $displaySortCode\nAccount: $accountNumber'
          : 'Quid Split settlement: £$formattedAmount to $realName.\nSort Code: $displaySortCode\nAccount: $accountNumber';

      if (mounted) {
        showDialog(
          context: context,
          builder: (dialogContext) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text(
              'Pay $realName',
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF0F172A)),
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '£$formattedAmount',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF10B981),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (paymentLink.isNotEmpty) ...[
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
                          data: paymentLink,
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
                  if (sortCode.isNotEmpty || accountNumber.isNotEmpty)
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
                                  const Text(
                                    'SORT CODE',
                                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF64748B)),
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
                                tooltip: 'Copy Sort Code',
                                onPressed: () {
                                  Clipboard.setData(ClipboardData(text: cleanSortCode));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Sort Code copied!')),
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
                                  const Text(
                                    'ACCOUNT NUMBER',
                                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF64748B)),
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
                                tooltip: 'Copy Account Number',
                                onPressed: () {
                                  Clipboard.setData(ClipboardData(text: accountNumber));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Account Number copied!')),
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 16),
                  if (accountNumber.isNotEmpty)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryColor,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        icon: const Icon(Icons.copy, color: Colors.white, size: 20),
                        label: const Text(
                          'Copy Account Number',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: accountNumber));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Account Number copied! Open your bank app to paste.')),
                          );
                        },
                      ),
                    ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: const BorderSide(color: Color(0xFF0F172A)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      icon: const Icon(Icons.share, color: Color(0xFF0F172A), size: 20),
                      label: const Text(
                        'Copy for WhatsApp / SMS',
                        style: TextStyle(color: Color(0xFF0F172A), fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: shareMessage));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Payment message copied! Paste it into WhatsApp or SMS.')),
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
                child: const Text('Close', style: TextStyle(fontWeight: FontWeight.bold)),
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
      final Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      final double amount = (data['amount'] as num?)?.toDouble() ?? 0.0;
      final String paidById = (data['paidBy'] ?? _effectiveCurrentUserId).toString();
      totals[paidById] = (totals[paidById] ?? 0.0) + amount;
    }

    return totals;
  }

  Future<void> _shareSettlementSummary({
    required String tripName,
    required String tripPin,
    required double totalSpent,
    required double perPerson,
    required int memberCount,
    required Map<String, double> paidTotals,
    required List<dynamic> settlement,
  }) async {
    if (_isSharingSummary) return;

    setState(() => _isSharingSummary = true);
    try {
      final Set<String> allIds = <String>{...paidTotals.keys};
      for (final dynamic s in settlement) {
        allIds.add(s['fromUserId'].toString());
        allIds.add(s['toUserId'].toString());
      }

      final Map<String, String> realNames = await _resolveNamesMap(
        allIds,
        showYou: false,
      );

      final List<MapEntry<String, double>> sortedPaid = paidTotals.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));

      final StringBuffer sb = StringBuffer();
      final String heading = tripName.isNotEmpty
          ? 'QuidSplit — $tripName'
          : 'QuidSplit — Trip Summary (PIN: $tripPin)';

      sb.writeln(heading);
      sb.writeln(
        'Total spent: £${totalSpent.toStringAsFixed(2)} ($memberCount ${memberCount == 1 ? 'person' : 'people'})',
      );
      sb.writeln('Share per person: £${perPerson.toStringAsFixed(2)}');

      if (sortedPaid.isNotEmpty) {
        sb.writeln('\nWho paid:');
        for (final MapEntry<String, double> entry in sortedPaid) {
          final String name = realNames[entry.key] ?? 'Unknown';
          sb.writeln('• $name: £${entry.value.toStringAsFixed(2)}');
        }
      }

      sb.writeln('\nFinal Settlement:');
      if (settlement.isEmpty) {
        sb.writeln('Everyone is even — no transfers needed!');
      } else {
        for (final dynamic s in settlement) {
          final double amount = (s['amount'] as num).toDouble();
          final String fromName = realNames[s['fromUserId'].toString()] ?? 'Unknown';
          final String toName = realNames[s['toUserId'].toString()] ?? 'Unknown';
          final bool isPaid = s['isPaid'] ?? false;
          final String statusSuffix = isPaid ? ' (Paid)' : '';
          sb.writeln('• $fromName → $toName: £${amount.toStringAsFixed(2)}$statusSuffix');
        }
      }

      await SharePlus.instance.share(
        ShareParams(text: sb.toString().trim()),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error sharing summary: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSharingSummary = false);
    }
  }

  Widget _buildTripSummaryCard({
    required double totalSpent,
    required double perPerson,
    required int memberCount,
    required int expenseCount,
    required Map<String, double> paidTotals,
  }) {
    final List<MapEntry<String, double>> sortedPaid = paidTotals.entries.toList()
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
                      const Text(
                        'TOTAL SPENT',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF64748B),
                          letterSpacing: 0.6,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '£${totalSpent.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$expenseCount ${expenseCount == 1 ? 'expense' : 'expenses'}',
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
                      const Text(
                        'PER PERSON',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF64748B),
                          letterSpacing: 0.6,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '£${perPerson.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: _primaryColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$memberCount ${memberCount == 1 ? 'person' : 'people'}',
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
                    const Expanded(
                      child: Text(
                        'Who paid what',
                        style: TextStyle(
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
              FutureBuilder<Map<String, String>>(
                future: _resolveNamesMap(
                  sortedPaid.map((entry) => entry.key),
                  showYou: true,
                ),
                builder: (context, snapshot) {
                  final Map<String, String> names = snapshot.data ?? {};
                  return Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Column(
                      children: sortedPaid.map((entry) {
                        final String fallbackName =
                            entry.key == _effectiveCurrentUserId
                                ? 'You'
                                : (_userNameCache[entry.key] ?? '...');
                        final String displayName =
                            names[entry.key] ?? fallbackName;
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
                                '£${entry.value.toStringAsFixed(2)}',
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
    required List<dynamic> settlement,
    required bool isAdmin,
    required List<QueryDocumentSnapshot> expenses,
    required List<dynamic> members,
    required String tripPin,
    required String tripName,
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
                const Text(
                  'Final Settlement',
                  style: TextStyle(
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
                  label: const Text(
                    'Share',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildTripSummaryCard(
              totalSpent: totalSpent,
              perPerson: perPerson,
              memberCount: memberCount,
              expenseCount: expenses.length,
              paidTotals: paidTotals,
            ),
            const SizedBox(height: 16),
            if (settlement.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12.0),
                child: Center(
                  child: Text(
                    'Group settled! Everyone is even.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              )
            else
              ...settlement.map((s) {
                final double amount = (s['amount'] as num).toDouble();
                final String fromId = s['fromUserId'];
                final String toId = s['toUserId'];

                final bool isPaid = s['isPaid'] ?? false;

                return FutureBuilder<List<String>>(
                  future: Future.wait([
                    _getCachedUserName(fromId, showYou: true),
                    _getCachedUserName(toId, showYou: true),
                  ]),
                  builder: (builderContext, snapshot) {
                    String fromName = fromId == _effectiveCurrentUserId
                        ? 'You'
                        : (_userNameCache[fromId] ?? '...');
                    String toName = toId == _effectiveCurrentUserId
                        ? 'You'
                        : (_userNameCache[toId] ?? '...');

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
                        onTap: !isPaid ? () => _showPaymentDetails(toId, toName, amount) : null,
                        leading: Icon(
                          isPaid ? Icons.check_circle : Icons.payment,
                          color: isPaid ? Colors.grey : Colors.green,
                        ),
                        title: Text(
                          '$fromName must pay $toName',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            decoration: isPaid ? TextDecoration.lineThrough : null,
                            color: isPaid ? Colors.grey.shade600 : Colors.black,
                          ),
                        ),
                        subtitle: isPaid
                            ? Text('Settled', style: TextStyle(color: Colors.grey.shade500, fontWeight: FontWeight.bold))
                            : null,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (!isPaid)
                              IconButton(
                                icon: Icon(Icons.account_balance, color: _primaryColor),
                                tooltip: 'Payment Details',
                                onPressed: () => _showPaymentDetails(toId, toName, amount),
                              ),
                            Text(
                              '£${amount.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: isPaid ? Colors.grey.shade500 : Colors.green,
                                decoration: isPaid ? TextDecoration.lineThrough : null,
                              ),
                            ),
                            if (isAdmin)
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
                                          SnackBar(content: Text('Error: $e')),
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

  Widget _buildBottomActionPanel(bool isAdmin, String adminName, List<dynamic> members) {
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
                    label: const Text('Add Person', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
                    onPressed: () => _showAddExpenseDialog(members),
                    icon: const Icon(Icons.add, color: Colors.white, size: 20),
                    label: const Text('Add Expense', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
                    : const Text('Settle Up Group', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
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
                        'Only the group admin ($adminName) can settle up and close this trip.',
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
    final String currentUid = _effectiveCurrentUserId;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'Group Dashboard',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: _primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: _firestore.collection('groups').doc(widget.groupId).snapshots(),
        builder: (context, groupSnapshot) {
          if (groupSnapshot.hasError) return const Center(child: Text('Error loading group data.'));
          if (groupSnapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator(color: _primaryColor));
          }

          final groupData = groupSnapshot.data?.data() as Map<String, dynamic>?;
          if (groupData == null) return const Center(child: Text('Group not found.'));

          final bool isClosed = groupData['status'] == 'closed';
          final String adminId = (groupData['adminId'] ?? '').toString();
          final bool isAdmin = adminId == currentUid;
          final List<dynamic> settlementData = groupData['settlement'] ?? [];
          final List<dynamic> members = groupData['members'] as List<dynamic>? ?? [];
          final String tripPin = (groupData['pin'] ?? 'ERROR').toString();
          final String tripName = (groupData['name'] ?? groupData['title'] ?? '').toString().trim();

          return FutureBuilder<String>(
            future: _resolveAdminName(adminId),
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
                              const Text(
                                'Group PIN',
                                style: TextStyle(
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
                                      'Admin: $adminName',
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
                                  child: const Text('SETTLED & CLOSED', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                ),
                            ],
                          ),
                        ),
                      ),
                      if (expenseSnapshot.hasError)
                        const SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.all(24),
                            child: Center(child: Text('Error loading expenses.')),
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
                        const SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 36),
                            child: Center(
                              child: Text(
                                'No expenses yet. Add the first one!',
                                style: TextStyle(color: Colors.grey, fontSize: 16),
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
                                final expData = expDoc.data() as Map<String, dynamic>;

                                final amount = (expData['amount'] as num?)?.toDouble() ?? 0.0;
                                final title = expData['title'] ?? 'Unknown';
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
                                        );
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(content: Text('Cannot edit expenses in a settled group.')),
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
                                      future: _getCachedUserName(paidById, showYou: true),
                                      builder: (context, snapshot) {
                                        final name = snapshot.data ??
                                            (paidById == currentUid
                                                ? 'You'
                                                : (_userNameCache[paidById] ?? '...'));
                                        return Text(!isClosed ? 'Paid by: $name (Tap to edit)' : 'Paid by: $name');
                                      },
                                    ),
                                    trailing: Text(
                                      '£${amount.toStringAsFixed(2)}',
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
                            settlement: settlementData,
                            isAdmin: isAdmin,
                            expenses: expenses,
                            members: members,
                            tripPin: tripPin,
                            tripName: tripName,
                          ),
                        )
                      else
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: _buildBottomActionPanel(isAdmin, adminName, members),
                          ),
                        ),
                    ],
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}