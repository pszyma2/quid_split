import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import '../l10n/app_localizations.dart';
import '../models/quick_split_bill.dart';
import '../services/quick_split_service.dart';
import '../services/region_service.dart';
import 'quick_split_screen.dart';
import 'group_dashboard_screen.dart';

enum _HistoryFilter {
  all,
  quickSplit,
  groupTrips,
  transfers,
}

class _UnifiedHistoryEntry {
  final String id;
  final _HistoryFilter category;
  final String title;
  final String subtitle;
  final double amount;
  final String? currencyCode;
  final DateTime timestamp;
  final String statusText;
  final bool isSettled;
  final bool canDelete;
  final SavedQuickBill? quickBill;
  final String? groupId;
  final String? transferId;

  _UnifiedHistoryEntry({
    required this.id,
    required this.category,
    required this.title,
    required this.subtitle,
    required this.amount,
    this.currencyCode,
    required this.timestamp,
    required this.statusText,
    required this.isSettled,
    required this.canDelete,
    this.quickBill,
    this.groupId,
    this.transferId,
  });
}

class AllHistoryScreen extends StatefulWidget {
  const AllHistoryScreen({super.key});

  @override
  State<AllHistoryScreen> createState() => _AllHistoryScreenState();
}

class _AllHistoryScreenState extends State<AllHistoryScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final QuickSplitService _quickSplitService = QuickSplitService();
  final RegionService _regionService = RegionService.instance;

  final Color _primaryColor = const Color(0xFF10B981);
  final Color _amberColor = const Color(0xFFF59E0B);
  final Color _purpleColor = const Color(0xFF8B5CF6);
  final Color _darkColor = const Color(0xFF0F172A);
  final Color _bgColor = const Color(0xFFF8FAFC);

  _HistoryFilter _selectedFilter = _HistoryFilter.all;

  @override
  void initState() {
    super.initState();
    _regionService.addListener(_onRegionChanged);
  }

  @override
  void dispose() {
    _regionService.removeListener(_onRegionChanged);
    super.dispose();
  }

  void _onRegionChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  String _formatMoney(double amount, {String? currencyCode}) {
    if (currencyCode != null && currencyCode.isNotEmpty) {
      return _regionService.formatAmount(
        amount,
        currencyCodeOverride: currencyCode,
      );
    }
    return _regionService.formatAmount(amount);
  }

  String get _currentUid => FirebaseAuth.instance.currentUser?.uid ?? '';

  DateTime _parseDate(dynamic raw) {
    if (raw is Timestamp) return raw.toDate();
    if (raw is DateTime) return raw;
    return DateTime.now();
  }

  String _formatDate(DateTime dt, String locale) {
    return DateFormat('dd MMM yyyy, HH:mm', locale).format(dt);
  }

  List<_UnifiedHistoryEntry> _mergeEntries({
    required List<SavedQuickBill> savedBills,
    required List<QueryDocumentSnapshot> groupDocs,
    required List<QueryDocumentSnapshot> transferDocs,
    required AppLocalizations l10n,
    required String locale,
  }) {
    final List<_UnifiedHistoryEntry> list = [];

    for (final bill in savedBills) {
      final int totalDebtors = bill.debtors.length;
      final int paidCount = bill.paidDebtorsCount;

      String status;
      bool settled;
      if (totalDebtors == 0) {
        status = l10n.historyFilterQuickSplit;
        settled = true;
      } else if (bill.isFullySettled) {
        status = l10n.historyAllPaid(paidCount, totalDebtors);
        settled = true;
      } else {
        status = l10n.historyPartialPaid(
          paidCount,
          totalDebtors,
          _formatMoney(bill.remainingUnpaidAmount),
        );
        settled = false;
      }

      list.add(
        _UnifiedHistoryEntry(
          id: 'qs_${bill.id}',
          category: _HistoryFilter.quickSplit,
          title: bill.title,
          subtitle: l10n.historyQuickBillSplitSubtitle(
            _formatDate(bill.createdAt, locale),
          ),
          amount: bill.grandTotal,
          timestamp: bill.createdAt,
          statusText: status,
          isSettled: settled,
          canDelete: true,
          quickBill: bill,
        ),
      );
    }

    for (final doc in groupDocs) {
      final raw = doc.data();
      final Map data = raw is Map ? raw : {};
      final String name =
          (data['name'] ?? l10n.historyDefaultGroupTrip).toString();
      final String statusVal = (data['status'] ?? 'open').toString();
      final String currencyCode =
          (data['currencyCode'] ?? 'GBP').toString().toUpperCase();
      final bool isClosed = statusVal == 'closed';
      final DateTime created = _parseDate(data['createdAt']);

      final List rawSettlement =
          data['settlement'] is List ? data['settlement'] as List : [];
      double groupTotal = 0.0;
      int unpaidCount = 0;

      for (final item in rawSettlement) {
        if (item is Map) {
          final double amt = (item['amount'] as num?)?.toDouble() ?? 0.0;
          final bool isPaid = item['isPaid'] == true;
          groupTotal += amt;
          if (!isPaid && amt > 0) {
            unpaidCount++;
          }
        }
      }

      final String statusLabel = !isClosed
          ? l10n.historyOpenTrip
          : (rawSettlement.isEmpty || unpaidCount == 0
              ? l10n.historySettled
              : l10n.historyPendingCount(unpaidCount));

      final bool isFullySettledAndClosed = isClosed && unpaidCount == 0;

      list.add(
        _UnifiedHistoryEntry(
          id: 'grp_${doc.id}',
          category: _HistoryFilter.groupTrips,
          title: name,
          subtitle: l10n.historyGroupTripsSubtitle(
            _formatDate(created, locale),
          ),
          amount: groupTotal,
          currencyCode: currencyCode,
          timestamp: created,
          statusText: statusLabel,
          isSettled: isFullySettledAndClosed,
          canDelete: isFullySettledAndClosed,
          groupId: doc.id,
        ),
      );
    }

    for (final doc in transferDocs) {
      final raw = doc.data();
      final Map data = raw is Map ? raw : {};
      final double amount = (data['amount'] as num?)?.toDouble() ?? 0.0;
      final String currencyCode =
          (data['currency'] ?? _regionService.currencyCode)
              .toString()
              .toUpperCase();
      final String provider = (data['provider'] ?? '').toString().trim();
      final DateTime created = _parseDate(data['createdAt']);

      final String title = provider.isNotEmpty
          ? l10n.historyProviderQrTransfer(provider)
          : l10n.historyDirectQrTransfer;

      list.add(
        _UnifiedHistoryEntry(
          id: 'tr_${doc.id}',
          category: _HistoryFilter.transfers,
          title: title,
          subtitle: l10n.historyFreeBankTransferSubtitle(
            _formatDate(created, locale),
          ),
          amount: amount,
          currencyCode: currencyCode,
          timestamp: created,
          statusText: l10n.historyQrGenerated,
          isSettled: true,
          canDelete: true,
          transferId: doc.id,
        ),
      );
    }

    list.sort((a, b) => b.timestamp.compareTo(a.timestamp));

    if (_selectedFilter == _HistoryFilter.all) {
      return list;
    }
    return list.where((entry) => entry.category == _selectedFilter).toList();
  }

  Future<void> _confirmDeleteEntry(_UnifiedHistoryEntry entry) async {
    if (!entry.canDelete) return;
    final l10n = AppLocalizations.of(context)!;

    String dialogMessage;
    if (entry.category == _HistoryFilter.groupTrips) {
      dialogMessage = l10n.historyDeleteGroupConfirm(entry.title);
    } else if (entry.category == _HistoryFilter.quickSplit) {
      dialogMessage = l10n.historyDeleteQuickSplitConfirm(entry.title);
    } else {
      dialogMessage = l10n.historyDeleteTransferConfirm(entry.title);
    }

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.historyDeleteTitle(entry.title)),
        content: Text(dialogMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.commonCancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.pop(dialogContext);
              await _deleteEntry(entry);
            },
            child: Text(
              l10n.commonDelete,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteEntry(_UnifiedHistoryEntry entry) async {
    final String uid = _currentUid;
    if (uid.isEmpty) return;

    try {
      if (entry.category == _HistoryFilter.quickSplit &&
          entry.quickBill != null) {
        await _firestore
            .collection('users')
            .doc(uid)
            .collection('quick_splits')
            .doc(entry.quickBill!.id)
            .delete();
      } else if (entry.category == _HistoryFilter.groupTrips &&
          entry.groupId != null &&
          entry.canDelete) {
        await _firestore.collection('groups').doc(entry.groupId!).delete();
      } else if (entry.category == _HistoryFilter.transfers &&
          entry.transferId != null) {
        await _firestore
            .collection('users')
            .doc(uid)
            .collection('friend_transfers')
            .doc(entry.transferId!)
            .delete();
      }

      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.historyEntryDeleted)),
        );
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.historyErrorDeleting(e.toString()))),
        );
      }
    }
  }

  Color _categoryColor(_HistoryFilter category) {
    switch (category) {
      case _HistoryFilter.quickSplit:
        return _amberColor;
      case _HistoryFilter.groupTrips:
        return _primaryColor;
      case _HistoryFilter.transfers:
        return _purpleColor;
      case _HistoryFilter.all:
        return _darkColor;
    }
  }

  IconData _categoryIcon(_HistoryFilter category) {
    switch (category) {
      case _HistoryFilter.quickSplit:
        return Icons.receipt_long_rounded;
      case _HistoryFilter.groupTrips:
        return Icons.flight_takeoff_rounded;
      case _HistoryFilter.transfers:
        return Icons.qr_code_2_rounded;
      case _HistoryFilter.all:
        return Icons.history_rounded;
    }
  }

  void _handleEntryTap(_UnifiedHistoryEntry entry) {
    if (entry.category == _HistoryFilter.quickSplit &&
        entry.quickBill != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => QuickSplitScreen(initialBill: entry.quickBill),
        ),
      );
    } else if (entry.category == _HistoryFilter.groupTrips &&
        entry.groupId != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => GroupDashboardScreen(
            groupId: entry.groupId!,
            currentUserId: _currentUid,
          ),
        ),
      );
    }
  }

  Widget _buildFilterChip(_HistoryFilter filter, String label) {
    final bool selected = _selectedFilter == filter;
    final Color activeColor = _categoryColor(filter);

    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12.5,
          color: selected ? Colors.white : _darkColor,
        ),
      ),
      selected: selected,
      selectedColor: activeColor,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(999),
        side: BorderSide(
          color: selected ? activeColor : Colors.grey.shade300,
        ),
      ),
      onSelected: (_) {
        setState(() => _selectedFilter = filter);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final String locale = Localizations.localeOf(context).languageCode;
    final String uid = _currentUid;

    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        title: Text(
          l10n.historyTitle,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF0284C7),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: uid.isEmpty
          ? Center(child: Text(l10n.historyLoginRequired))
          : Column(
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
                  child: Row(
                    children: [
                      _buildFilterChip(
                        _HistoryFilter.all,
                        l10n.historyFilterAll,
                      ),
                      const SizedBox(width: 8),
                      _buildFilterChip(
                        _HistoryFilter.quickSplit,
                        l10n.historyFilterQuickSplit,
                      ),
                      const SizedBox(width: 8),
                      _buildFilterChip(
                        _HistoryFilter.groupTrips,
                        l10n.historyFilterGroupTrips,
                      ),
                      const SizedBox(width: 8),
                      _buildFilterChip(
                        _HistoryFilter.transfers,
                        l10n.historyFilterTransfers,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: StreamBuilder<List<SavedQuickBill>>(
                    stream: _quickSplitService.watchSavedBills(),
                    builder: (context, quickSnap) {
                      return StreamBuilder<QuerySnapshot>(
                        stream: _firestore
                            .collection('groups')
                            .where('members', arrayContains: uid)
                            .snapshots(),
                        builder: (context, groupSnap) {
                          return StreamBuilder<QuerySnapshot>(
                            stream: _firestore
                                .collection('users')
                                .doc(uid)
                                .collection('friend_transfers')
                                .orderBy('createdAt', descending: true)
                                .snapshots(),
                            builder: (context, transferSnap) {
                              if (quickSnap.connectionState ==
                                      ConnectionState.waiting &&
                                  !quickSnap.hasData &&
                                  !groupSnap.hasData &&
                                  !transferSnap.hasData) {
                                return Center(
                                  child: CircularProgressIndicator(
                                    color: _primaryColor,
                                  ),
                                );
                              }

                              final entries = _mergeEntries(
                                savedBills: quickSnap.data ?? [],
                                groupDocs: groupSnap.data?.docs ?? [],
                                transferDocs: transferSnap.data?.docs ?? [],
                                l10n: l10n,
                                locale: locale,
                              );

                              if (entries.isEmpty) {
                                return Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(32),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.receipt_long_outlined,
                                          size: 64,
                                          color: Colors.grey.shade300,
                                        ),
                                        const SizedBox(height: 14),
                                        Text(
                                          l10n.historyEmptyTitle,
                                          style: TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.bold,
                                            color: _darkColor,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          l10n.historyEmptySubtitle,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            fontSize: 13.5,
                                            color: Color(0xFF64748B),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }

                              return ListView.builder(
                                padding:
                                    const EdgeInsets.fromLTRB(16, 8, 16, 28),
                                itemCount: entries.length,
                                itemBuilder: (context, index) {
                                  final entry = entries[index];
                                  final Color accent =
                                      _categoryColor(entry.category);
                                  final bool canOpen = entry.category !=
                                      _HistoryFilter.transfers;

                                  return Card(
                                    margin: const EdgeInsets.only(bottom: 10),
                                    elevation: 0,
                                    color: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      side: BorderSide(
                                        color: Colors.grey.shade200,
                                      ),
                                    ),
                                    child: ListTile(
                                      onTap: canOpen
                                          ? () => _handleEntryTap(entry)
                                          : null,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 10,
                                      ),
                                      leading: CircleAvatar(
                                        backgroundColor:
                                            accent.withValues(alpha: 0.14),
                                        child: Icon(
                                          _categoryIcon(entry.category),
                                          color: accent,
                                        ),
                                      ),
                                      title: Text(
                                        entry.title,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 16,
                                          color: _darkColor,
                                        ),
                                      ),
                                      subtitle: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(height: 2),
                                          Text(
                                            entry.subtitle,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF64748B),
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 3,
                                            ),
                                            decoration: BoxDecoration(
                                              color: entry.isSettled
                                                  ? _primaryColor
                                                      .withValues(alpha: 0.12)
                                                  : Colors.amber.shade50,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Text(
                                              entry.statusText,
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold,
                                                color: entry.isSettled
                                                    ? _primaryColor
                                                    : Colors.amber.shade900,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      trailing: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            _formatMoney(
                                              entry.amount,
                                              currencyCode: entry.currencyCode,
                                            ),
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w900,
                                              color: _darkColor,
                                            ),
                                          ),
                                          if (entry.canDelete)
                                            IconButton(
                                              icon: const Icon(
                                                Icons.delete_outline,
                                                color: Colors.redAccent,
                                                size: 20,
                                              ),
                                              visualDensity:
                                                  VisualDensity.compact,
                                              tooltip: l10n.historyDeleteTooltip,
                                              onPressed: () =>
                                                  _confirmDeleteEntry(entry),
                                            ),
                                          if (canOpen)
                                            const Icon(
                                              Icons.chevron_right,
                                              color: Colors.grey,
                                              size: 20,
                                            ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}