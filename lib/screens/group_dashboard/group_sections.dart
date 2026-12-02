import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import 'group_payment_dialog.dart';

class GroupHeaderSection extends StatelessWidget {
  final String tripPin;
  final String adminName;
  final String currencyCode;
  final bool isClosed;
  final Color primaryColor;

  const GroupHeaderSection({
    super.key,
    required this.tripPin,
    required this.adminName,
    required this.currencyCode,
    required this.isClosed,
    required this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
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
              color: primaryColor,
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
                Icon(Icons.admin_panel_settings, color: primaryColor, size: 16),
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
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                l10n.groupSettledClosedBadge,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class GroupTripSummaryCard extends StatelessWidget {
  final String currencyCode;
  final double totalSpent;
  final double perPerson;
  final int memberCount;
  final int expenseCount;
  final Map<String, double> paidTotals;
  final bool showPaidBreakdown;
  final Color primaryColor;
  final Map<String, String> userNameCache;
  final Future<Map<String, String>> Function(Iterable<String>) resolveNamesMap;
  final VoidCallback onTogglePaidBreakdown;

  const GroupTripSummaryCard({
    super.key,
    required this.currencyCode,
    required this.totalSpent,
    required this.perPerson,
    required this.memberCount,
    required this.expenseCount,
    required this.paidTotals,
    required this.showPaidBreakdown,
    required this.primaryColor,
    required this.userNameCache,
    required this.resolveNamesMap,
    required this.onTogglePaidBreakdown,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
                        formatGroupAmount(totalSpent, currencyCode),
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
                        formatGroupAmount(perPerson, currencyCode),
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: primaryColor,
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
              onTap: onTogglePaidBreakdown,
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 2),
                child: Row(
                  children: [
                    Icon(
                      Icons.people_outline,
                      size: 18,
                      color: primaryColor,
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
                      showPaidBreakdown
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      size: 20,
                      color: const Color(0xFF64748B),
                    ),
                  ],
                ),
              ),
            ),
            if (showPaidBreakdown)
              FutureBuilder<Map<String, String>>(
                future: resolveNamesMap(
                  sortedPaid.map((entry) => entry.key),
                ),
                builder: (context, snapshot) {
                  final Map<String, String> names = snapshot.data ?? {};
                  return Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Column(
                      children: sortedPaid.map((entry) {
                        final String displayName = names[entry.key] ??
                            (userNameCache[entry.key] ?? '...');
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
                                formatGroupAmount(entry.value, currencyCode),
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
}

class GroupSettlementResultsSection extends StatelessWidget {
  final List<dynamic> settlement;
  final bool isAdmin;
  final String effectiveCurrentUserId;
  final String currencyCode;
  final double totalSpent;
  final double perPerson;
  final int memberCount;
  final int expenseCount;
  final Map<String, double> paidTotals;
  final bool showPaidBreakdown;
  final bool isSharingSummary;
  final Color primaryColor;
  final Map<String, String> userNameCache;
  final Future<String> Function(String uid) getCachedUserName;
  final Future<Map<String, String>> Function(Iterable<String>) resolveNamesMap;
  final VoidCallback onTogglePaidBreakdown;
  final VoidCallback onShareSummary;
  final void Function(String creditorId, String creditorName, double amount)
      onShowPaymentDetails;
  final Future<void> Function(String fromId, String toId, bool isPaid)
      onToggleDebtPaid;

  const GroupSettlementResultsSection({
    super.key,
    required this.settlement,
    required this.isAdmin,
    required this.effectiveCurrentUserId,
    required this.currencyCode,
    required this.totalSpent,
    required this.perPerson,
    required this.memberCount,
    required this.expenseCount,
    required this.paidTotals,
    required this.showPaidBreakdown,
    required this.isSharingSummary,
    required this.primaryColor,
    required this.userNameCache,
    required this.getCachedUserName,
    required this.resolveNamesMap,
    required this.onTogglePaidBreakdown,
    required this.onShareSummary,
    required this.onShowPaymentDetails,
    required this.onToggleDebtPaid,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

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
                  onPressed: isSharingSummary ? null : onShareSummary,
                  style: TextButton.styleFrom(
                    backgroundColor: primaryColor.withValues(alpha: 0.12),
                    foregroundColor: primaryColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: isSharingSummary
                      ? SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: primaryColor,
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
            GroupTripSummaryCard(
              currencyCode: currencyCode,
              totalSpent: totalSpent,
              perPerson: perPerson,
              memberCount: memberCount,
              expenseCount: expenseCount,
              paidTotals: paidTotals,
              showPaidBreakdown: showPaidBreakdown,
              primaryColor: primaryColor,
              userNameCache: userNameCache,
              resolveNamesMap: resolveNamesMap,
              onTogglePaidBreakdown: onTogglePaidBreakdown,
            ),
            const SizedBox(height: 16),
            if (settlement.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.0),
                child: Center(
                  child: Text(
                    l10n.groupSettledEven,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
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
                    getCachedUserName(fromId),
                    getCachedUserName(toId),
                  ]),
                  builder: (builderContext, snapshot) {
                    String fromName = userNameCache[fromId] ?? '...';
                    String toName = userNameCache[toId] ?? '...';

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
                          color: isPaid
                              ? Colors.grey.shade300
                              : Colors.green.shade200,
                        ),
                      ),
                      child: ListTile(
                        onTap: !isPaid
                            ? () => onShowPaymentDetails(toId, toName, amount)
                            : null,
                        leading: Icon(
                          isPaid ? Icons.check_circle : Icons.payment,
                          color: isPaid ? Colors.grey : Colors.green,
                        ),
                        title: Text(
                          l10n.groupMustPay(fromName, toName),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            decoration:
                                isPaid ? TextDecoration.lineThrough : null,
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
                                icon: Icon(
                                  Icons.account_balance,
                                  color: primaryColor,
                                ),
                                tooltip: l10n.groupPaymentDetailsTooltip,
                                onPressed: () =>
                                    onShowPaymentDetails(toId, toName, amount),
                              ),
                            Text(
                              formatGroupAmount(amount, currencyCode),
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: isPaid
                                    ? Colors.grey.shade500
                                    : Colors.green,
                                decoration:
                                    isPaid ? TextDecoration.lineThrough : null,
                              ),
                            ),
                            if (isAdmin ||
                                fromId == effectiveCurrentUserId ||
                                toId == effectiveCurrentUserId)
                              Checkbox(
                                value: isPaid,
                                activeColor: Colors.grey,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                onChanged: (bool? newValue) async {
                                  if (newValue != null) {
                                    await onToggleDebtPaid(
                                      fromId,
                                      toId,
                                      newValue,
                                    );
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
}

class GroupBottomActionPanel extends StatelessWidget {
  final bool isAdmin;
  final String adminName;
  final bool isSettling;
  final Color primaryColor;
  final VoidCallback onAddPerson;
  final VoidCallback onAddExpense;
  final VoidCallback onSettleGroup;

  const GroupBottomActionPanel({
    super.key,
    required this.isAdmin,
    required this.adminName,
    required this.isSettling,
    required this.primaryColor,
    required this.onAddPerson,
    required this.onAddExpense,
    required this.onSettleGroup,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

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
                    onPressed: onAddPerson,
                    icon: const Icon(
                      Icons.person_add,
                      color: Colors.white,
                      size: 20,
                    ),
                    label: Text(
                      l10n.groupAddPerson,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 19, 45, 105),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: onAddExpense,
                    icon: const Icon(Icons.add, color: Colors.white, size: 20),
                    label: Text(
                      l10n.groupAddExpense,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (isAdmin) ...[
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: isSettling ? null : onSettleGroup,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 205, 3, 77),
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: isSettling
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                        l10n.groupSettleUpButton,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ] else ...[
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      size: 18,
                      color: Color(0xFF64748B),
                    ),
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
}