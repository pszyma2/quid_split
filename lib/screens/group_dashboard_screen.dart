import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:share_plus/share_plus.dart';
import '../l10n/app_localizations.dart';
import '../services/group_service.dart';
import '../services/auth_service.dart';
import 'group_dashboard/group_dialogs.dart';
import 'group_dashboard/group_payment_dialog.dart';
import 'group_dashboard/group_sections.dart';

typedef StringMap = Map<String, String>;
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

  Future<StringMap> _loadMembersWithSpinner(List<dynamic> memberIds) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (loadingContext) =>
          const Center(child: CircularProgressIndicator()),
    );

    final StringMap membersMap = {};
    for (final dynamic id in memberIds) {
      final String uid = id.toString();
      membersMap[uid] = await _getCachedUserName(uid);
    }

    if (mounted) Navigator.pop(context);
    return membersMap;
  }

  void _openCurrencyPicker(String currentCurrency) {
    final l10n = AppLocalizations.of(context)!;
    showGroupCurrencyPicker(
      context: context,
      currentCurrency: currentCurrency,
      primaryColor: _primaryColor,
      onSelectCurrency: (code) async {
        try {
          await _groupService.updateGroupCurrency(widget.groupId, code);
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.groupErrorUpdatingCurrency(e.toString())),
              ),
            );
          }
        }
      },
    );
  }

  void _openAddPersonDialog() {
    final l10n = AppLocalizations.of(context)!;
    showGroupAddPersonDialog(
      context: context,
      personNameController: _personNameController,
      primaryColor: _primaryColor,
      onAddPerson: (name) async {
        try {
          await _groupService.addGhostUserToGroup(
            groupId: widget.groupId,
            ghostName: name,
            currentUserId: _effectiveCurrentUserId,
          );
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.groupPersonAdded(name))),
            );
          }
          return true;
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.groupErrorAddingPerson(e.toString()))),
            );
          }
          return false;
        }
      },
    );
  }

  Future<void> _openAddExpenseDialog(
    List<dynamic> memberIds,
    String currencyCode,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final StringMap membersMap = await _loadMembersWithSpinner(memberIds);
    if (!mounted) return;

    showGroupAddExpenseDialog(
      context: context,
      titleController: _titleController,
      amountController: _amountController,
      membersMap: membersMap,
      currentUserId: _effectiveCurrentUserId,
      currencyCode: currencyCode,
      primaryColor: _primaryColor,
      onAddExpense: (title, amount, payerId) async {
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
          return true;
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.groupErrorAddingExpense(e.toString())),
              ),
            );
          }
          return false;
        }
      },
    );
  }

  Future<void> _openEditExpenseDialog(
    String expenseId,
    String currentTitle,
    double currentAmount,
    String currentPaidBy,
    List<dynamic> memberIds,
    String currencyCode,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final StringMap membersMap = await _loadMembersWithSpinner(memberIds);
    if (!mounted) return;

    showGroupEditExpenseDialog(
      context: context,
      currentTitle: currentTitle,
      currentAmount: currentAmount,
      currentPaidBy: currentPaidBy,
      membersMap: membersMap,
      currencyCode: currencyCode,
      primaryColor: _primaryColor,
      onDelete: () async {
        try {
          await _firestore
              .collection('groups')
              .doc(widget.groupId)
              .collection('expenses')
              .doc(expenseId)
              .delete();
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.groupExpenseDeleted)),
            );
          }
          return true;
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.groupErrorDeletingExpense(e.toString())),
              ),
            );
          }
          return false;
        }
      },
      onSave: (title, amount, payerId) async {
        try {
          await _firestore
              .collection('groups')
              .doc(widget.groupId)
              .collection('expenses')
              .doc(expenseId)
              .update({
            'title': title,
            'amount': amount,
            'paidBy': payerId,
          });
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.groupExpenseUpdated)),
            );
          }
          return true;
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.groupErrorUpdatingExpense(e.toString())),
              ),
            );
          }
          return false;
        }
      },
    );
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

  Future<void> _toggleDebtPayment(
    String fromId,
    String toId,
    bool isPaid,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await _groupService.toggleDebtPaymentStatus(
        widget.groupId,
        fromId,
        toId,
        isPaid,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.commonError(e.toString()))),
        );
      }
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
      final String paidById =
          (data['paidBy'] ?? _effectiveCurrentUserId).toString();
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
          formatGroupAmount(totalSpent, currencyCode),
          l10n.groupPersonCount(memberCount),
        ),
      );
      sb.writeln(
        l10n.groupSummaryPerPerson(formatGroupAmount(perPerson, currencyCode)),
      );

      if (sortedPaid.isNotEmpty) {
        sb.writeln('\n${l10n.groupSummaryWhoPaid}');
        for (final PaidEntry entry in sortedPaid) {
          final String name = realNames[entry.key] ?? l10n.commonUnknown;
          sb.writeln(
            '• $name: ${formatGroupAmount(entry.value, currencyCode)}',
          );
        }
      }

      sb.writeln('\n${l10n.groupSummaryFinalSettlement}');
      if (settlement.isEmpty) {
        sb.writeln(l10n.groupSummaryEveryoneEven);
      } else {
        for (final dynamic s in settlement) {
          final double amount = (s['amount'] as num).toDouble();
          final String fromName =
              realNames[s['fromUserId'].toString()] ?? l10n.commonUnknown;
          final String toName =
              realNames[s['toUserId'].toString()] ?? l10n.commonUnknown;
          final bool isPaid = s['isPaid'] ?? false;
          final String statusSuffix = isPaid ? l10n.groupSummaryPaidSuffix : '';
          sb.writeln(
            '• $fromName → $toName: ${formatGroupAmount(amount, currencyCode)}$statusSuffix',
          );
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
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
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
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              backgroundColor: _primaryColor,
              iconTheme: const IconThemeData(color: Colors.white),
              elevation: 0,
            ),
            body: Center(
              child: CircularProgressIndicator(color: _primaryColor),
            ),
          );
        }

        final groupData = groupSnapshot.data?.data() as JsonMap?;
        if (groupData == null) {
          return Scaffold(
            backgroundColor: const Color(0xFFF8FAFC),
            appBar: AppBar(
              title: Text(
                l10n.groupDashboardTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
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
        final List<dynamic> members =
            groupData['members'] as List<dynamic>? ?? [];
        final String tripPin = (groupData['pin'] ?? 'ERROR').toString();
        final String tripName =
            (groupData['name'] ?? groupData['title'] ?? '').toString().trim();
        final String currencyCode =
            (groupData['currencyCode'] ?? 'GBP').toString().toUpperCase();

        return Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
          appBar: AppBar(
            title: Text(
              tripName.isNotEmpty ? tripName : l10n.groupDashboardTitle,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            backgroundColor: _primaryColor,
            iconTheme: const IconThemeData(color: Colors.white),
            elevation: 0,
            actions: [
              if (isAdmin && !isClosed)
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 10, 12, 10),
                  child: TextButton(
                    onPressed: () => _openCurrencyPicker(currencyCode),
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
                  final List<QueryDocumentSnapshot> expenses =
                      expenseSnapshot.data?.docs ?? [];
                  final Map<String, double> paidTotals =
                      _calculatePaidTotals(expenses, members);
                  final double totalSpent =
                      paidTotals.values.fold(0.0, (acc, v) => acc + v);
                  final int memberCount = paidTotals.length;
                  final double perPerson =
                      memberCount > 0 ? totalSpent / memberCount : 0.0;

                  return CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: GroupHeaderSection(
                          tripPin: tripPin,
                          adminName: adminName,
                          currencyCode: currencyCode,
                          isClosed: isClosed,
                          primaryColor: _primaryColor,
                        ),
                      ),
                      if (expenseSnapshot.hasError)
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Center(
                              child: Text(l10n.groupErrorLoadingExpenses),
                            ),
                          ),
                        )
                      else if (expenseSnapshot.connectionState ==
                          ConnectionState.waiting)
                        const SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.all(32),
                            child: Center(child: CircularProgressIndicator()),
                          ),
                        )
                      else if (expenses.isEmpty)
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 36,
                            ),
                            child: Center(
                              child: Text(
                                l10n.groupNoExpensesYet,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 16,
                                ),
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

                                final amount =
                                    (expData['amount'] as num?)?.toDouble() ??
                                        0.0;
                                final title =
                                    expData['title'] ?? l10n.commonUnknown;
                                final String paidById =
                                    expData['paidBy'] ?? currentUid;

                                return Card(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: ListTile(
                                    onTap: () {
                                      if (!isClosed) {
                                        _openEditExpenseDialog(
                                          expenseId,
                                          title,
                                          amount,
                                          paidById,
                                          members,
                                          currencyCode,
                                        );
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              l10n.groupCannotEditSettled,
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                    contentPadding: const EdgeInsets.all(16),
                                    leading: CircleAvatar(
                                      backgroundColor:
                                          _primaryColor.withValues(alpha: 0.1),
                                      child: Icon(
                                        Icons.receipt_long,
                                        color: _primaryColor,
                                      ),
                                    ),
                                    title: Text(
                                      title,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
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
                                      formatGroupAmount(amount, currencyCode),
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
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
                          child: GroupSettlementResultsSection(
                            settlement: settlementData,
                            isAdmin: isAdmin,
                            effectiveCurrentUserId: currentUid,
                            currencyCode: currencyCode,
                            totalSpent: totalSpent,
                            perPerson: perPerson,
                            memberCount: memberCount,
                            expenseCount: expenses.length,
                            paidTotals: paidTotals,
                            showPaidBreakdown: _showPaidBreakdown,
                            isSharingSummary: _isSharingSummary,
                            primaryColor: _primaryColor,
                            userNameCache: _userNameCache,
                            getCachedUserName: _getCachedUserName,
                            resolveNamesMap: _resolveNamesMap,
                            onTogglePaidBreakdown: () {
                              setState(() {
                                _showPaidBreakdown = !_showPaidBreakdown;
                              });
                            },
                            onShareSummary: () => _shareSettlementSummary(
                              tripName: tripName,
                              tripPin: tripPin,
                              currencyCode: currencyCode,
                              totalSpent: totalSpent,
                              perPerson: perPerson,
                              memberCount: memberCount,
                              paidTotals: paidTotals,
                              settlement: settlementData,
                            ),
                            onShowPaymentDetails: (creditorId, creditorName, amount) {
                              showGroupPaymentDetailsDialog(
                                context: context,
                                firestore: _firestore,
                                creditorId: creditorId,
                                creditorName: creditorName,
                                amount: amount,
                                currencyCode: currencyCode,
                                primaryColor: _primaryColor,
                              );
                            },
                            onToggleDebtPaid: _toggleDebtPayment,
                          ),
                        )
                      else
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: GroupBottomActionPanel(
                              isAdmin: isAdmin,
                              adminName: adminName,
                              isSettling: _isSettling,
                              primaryColor: _primaryColor,
                              onAddPerson: _openAddPersonDialog,
                              onAddExpense: () =>
                                  _openAddExpenseDialog(members, currencyCode),
                              onSettleGroup: _settleGroup,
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