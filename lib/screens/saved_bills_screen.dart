import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../l10n/app_localizations.dart';
import '../models/quick_split_bill.dart';
import '../services/quick_split_service.dart';
import '../services/region_service.dart';

class SavedBillsScreen extends StatefulWidget {
  final String? activeBillId;
  final ValueChanged<String>? onBillDeleted;

  const SavedBillsScreen({
    super.key,
    this.activeBillId,
    this.onBillDeleted,
  });

  @override
  State<SavedBillsScreen> createState() => _SavedBillsScreenState();
}

class _SavedBillsScreenState extends State<SavedBillsScreen> {
  final QuickSplitService _quickSplitService = QuickSplitService();
  final RegionService _regionService = RegionService.instance;
  final Color _primaryColor = const Color.fromARGB(255, 25, 113, 6);
  final Color _darkColor = const Color(0xFF0F172A);
  final Color _bgColor = const Color(0xFFF8FAFC);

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

  String _formatMoney(double amount) {
    return _regionService.formatAmount(amount);
  }

  String _formatDate(DateTime dt, String locale) {
    return DateFormat('dd MMM yyyy, HH:mm', locale).format(dt);
  }

  void _confirmDeleteBill(SavedQuickBill bill) {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l10n.historyDeleteTitle(bill.title)),
        content: Text(l10n.savedBillsDeleteConfirmContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.commonCancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.pop(dialogContext);
              try {
                await _quickSplitService.deleteBill(bill.id);
                widget.onBillDeleted?.call(bill.id);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.savedBillsDeletedSuccess)),
                  );
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.savedBillsErrorDeleting(e.toString())),
                    ),
                  );
                }
              }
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

  Widget _buildStatusBadge(SavedQuickBill bill, AppLocalizations l10n) {
    final int totalDebtors = bill.debtors.length;
    final int paidCount = bill.paidDebtorsCount;

    if (totalDebtors == 0) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          l10n.savedBillsNoFriendsAssigned,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade700,
          ),
        ),
      );
    }

    if (bill.isFullySettled) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: _primaryColor.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle, size: 14, color: _primaryColor),
            const SizedBox(width: 4),
            Text(
              l10n.savedBillsAllSettled(paidCount, totalDebtors),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: _primaryColor,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.amber.shade300),
      ),
      child: Text(
        l10n.historyPartialPaid(
          paidCount,
          totalDebtors,
          _formatMoney(bill.remainingUnpaidAmount),
        ),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.amber.shade900,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final String locale = Localizations.localeOf(context).languageCode;

    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        title: Text(
          l10n.savedBillsTitle,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFFF59E0B),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: StreamBuilder<List<SavedQuickBill>>(
        stream: _quickSplitService.watchSavedBills(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l10n.savedBillsErrorLoading(snapshot.error.toString()),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            );
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(color: _primaryColor),
            );
          }

          final bills = snapshot.data ?? [];

          if (bills.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.history,
                      size: 68,
                      color: Colors.grey.shade300,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.savedBillsEmptyTitle,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _darkColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.savedBillsEmptySubtitle,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: bills.length,
            itemBuilder: (context, index) {
              final bill = bills[index];
              final bool isCurrentlyOpen = bill.id == widget.activeBillId;

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                elevation: 0,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: isCurrentlyOpen
                        ? _primaryColor
                        : Colors.grey.shade200,
                    width: isCurrentlyOpen ? 1.5 : 1,
                  ),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => Navigator.pop(context, bill),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              backgroundColor: bill.isFullySettled
                                  ? _primaryColor.withValues(alpha: 0.14)
                                  : _darkColor.withValues(alpha: 0.08),
                              child: Icon(
                                bill.isFullySettled
                                    ? Icons.check_circle_outline
                                    : Icons.receipt_long,
                                color: bill.isFullySettled
                                    ? _primaryColor
                                    : _darkColor,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    bill.title,
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w800,
                                      color: _darkColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    l10n.savedBillsMeta(
                                      _formatDate(bill.createdAt, locale),
                                      bill.items.length,
                                      bill.people.length,
                                    ),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF64748B),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _formatMoney(bill.grandTotal),
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: _darkColor,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildStatusBadge(bill, l10n),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.redAccent,
                                  ),
                                  tooltip: l10n.savedBillsDeleteTooltip,
                                  onPressed: () => _confirmDeleteBill(bill),
                                ),
                                const Icon(
                                  Icons.chevron_right,
                                  color: Colors.grey,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}