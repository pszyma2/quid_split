import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../../models/quick_split_bill.dart';
import '../../widgets/support_banner.dart';

class QuickSplitActiveLiveBanner extends StatelessWidget {
  final String? activeLiveTitle;
  final String activeLiveCode;
  final bool showRenameButton;
  final Color primaryColor;
  final Color darkColor;
  final VoidCallback onOpenLive;
  final VoidCallback onRename;

  const QuickSplitActiveLiveBanner({
    super.key,
    required this.activeLiveTitle,
    required this.activeLiveCode,
    required this.showRenameButton,
    required this.primaryColor,
    required this.darkColor,
    required this.onOpenLive,
    required this.onRename,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onOpenLive,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: primaryColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: primaryColor.withValues(alpha: 0.35),
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.sensors,
                color: primaryColor,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      activeLiveTitle ?? l10n.liveTableSplitTitle,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: darkColor,
                      ),
                    ),
                    Text(
                      l10n.quickSplitSyncedLive,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF475569),
                      ),
                    ),
                  ],
                ),
              ),
              TextButton.icon(
                onPressed: onOpenLive,
                style: TextButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.qr_code_2, size: 16),
                label: Text(
                  activeLiveCode,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ),
              if (showRenameButton)
                IconButton(
                  icon: Icon(
                    Icons.edit_outlined,
                    size: 20,
                    color: darkColor,
                  ),
                  tooltip: l10n.quickSplitRenameSavedBill,
                  onPressed: onRename,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class QuickSplitSavedBillBanner extends StatelessWidget {
  final String? currentBillTitle;
  final bool hasUnsavedChanges;
  final String? liveSessionCode;
  final Color primaryColor;
  final Color darkColor;
  final ValueChanged<String> onOpenLiveCode;
  final VoidCallback onRename;

  const QuickSplitSavedBillBanner({
    super.key,
    required this.currentBillTitle,
    required this.hasUnsavedChanges,
    required this.liveSessionCode,
    required this.primaryColor,
    required this.darkColor,
    required this.onOpenLiveCode,
    required this.onRename,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: primaryColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: primaryColor.withValues(alpha: 0.35),
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.bookmark_added_outlined,
              color: primaryColor,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currentBillTitle ?? l10n.quickSplitSavedBillFallback,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: darkColor,
                    ),
                  ),
                  Text(
                    hasUnsavedChanges
                        ? l10n.quickSplitUnsavedEdits
                        : (liveSessionCode != null
                            ? l10n.quickSplitSyncedLive
                            : l10n.quickSplitSavedInHistory),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF475569),
                    ),
                  ),
                ],
              ),
            ),
            if (liveSessionCode != null && liveSessionCode!.isNotEmpty)
              TextButton.icon(
                onPressed: () => onOpenLiveCode(liveSessionCode!),
                style: TextButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.qr_code_2, size: 16),
                label: Text(
                  liveSessionCode!,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ),
            IconButton(
              icon: Icon(
                Icons.edit_outlined,
                size: 20,
                color: darkColor,
              ),
              tooltip: l10n.quickSplitRenameSavedBill,
              onPressed: onRename,
            ),
          ],
        ),
      ),
    );
  }
}

class QuickSplitBillItemCard extends StatelessWidget {
  final BillItem item;
  final List<String> people;
  final String formattedPrice;
  final Color primaryColor;
  final Color darkColor;
  final Color bgColor;
  final VoidCallback onEdit;
  final ValueChanged<bool> onToggleAll;
  final void Function(String person, bool selected) onTogglePerson;

  const QuickSplitBillItemCard({
    super.key,
    required this.item,
    required this.people,
    required this.formattedPrice,
    required this.primaryColor,
    required this.darkColor,
    required this.bgColor,
    required this.onEdit,
    required this.onToggleAll,
    required this.onTogglePerson,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool allSelected =
        people.isNotEmpty && item.assignedTo.length == people.length;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: item.assignedTo.isEmpty
              ? Colors.amber.shade300
              : Colors.grey.shade200,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: onEdit,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      item.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: darkColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    formattedPrice,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                      color: item.price < 0 ? primaryColor : darkColor,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.edit_outlined,
                    size: 16,
                    color: Color(0xFF94A3B8),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                FilterChip(
                  label: Text(
                    l10n.historyFilterAll,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: allSelected ? Colors.white : darkColor,
                    ),
                  ),
                  selected: allSelected,
                  selectedColor: darkColor,
                  checkmarkColor: Colors.white,
                  backgroundColor: bgColor,
                  onSelected: onToggleAll,
                ),
                ...people.map((person) {
                  final bool isAssigned = item.assignedTo.contains(person);
                  return FilterChip(
                    label: Text(
                      person,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: isAssigned ? Colors.white : darkColor,
                      ),
                    ),
                    selected: isAssigned,
                    selectedColor: primaryColor,
                    checkmarkColor: Colors.white,
                    backgroundColor: bgColor,
                    onSelected: (selected) => onTogglePerson(person, selected),
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class QuickSplitSummarySection extends StatelessWidget {
  final List<String> people;
  final Set<String> paidPeople;
  final double tipPercent;
  final bool useCustomTipAmount;
  final double customTipAmount;
  final double totalTip;
  final double grandTotal;
  final String currencySymbol;
  final String Function(double) formatMoney;
  final double Function(String) personGrandTotal;
  final String? currentBillId;
  final bool hasUnsavedChanges;
  final bool isSaving;
  final Color primaryColor;
  final Color darkColor;
  final ValueChanged<double> onSelectTipPercent;
  final VoidCallback onTapCustomTip;
  final ValueChanged<String> onTapPerson;
  final void Function(String person, bool isPaid) onTogglePersonPaid;
  final VoidCallback onSaveOrUpdate;

  const QuickSplitSummarySection({
    super.key,
    required this.people,
    required this.paidPeople,
    required this.tipPercent,
    required this.useCustomTipAmount,
    required this.customTipAmount,
    required this.totalTip,
    required this.grandTotal,
    required this.currencySymbol,
    required this.formatMoney,
    required this.personGrandTotal,
    required this.currentBillId,
    required this.hasUnsavedChanges,
    required this.isSaving,
    required this.primaryColor,
    required this.darkColor,
    required this.onSelectTipPercent,
    required this.onTapCustomTip,
    required this.onTapPerson,
    required this.onTogglePersonPaid,
    required this.onSaveOrUpdate,
  });

  Widget _buildTipChip(String label, double percent) {
    final bool isSelected = !useCustomTipAmount && tipPercent == percent;
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: isSelected ? Colors.white : darkColor,
        ),
      ),
      selected: isSelected,
      selectedColor: primaryColor,
      backgroundColor: Colors.white,
      onSelected: (_) => onSelectTipPercent(percent),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            elevation: 0,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.grey.shade200),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.liveServiceChargeTip,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: darkColor,
                        ),
                      ),
                      Text(
                        formatMoney(totalTip),
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: primaryColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      _buildTipChip('0%', 0.0),
                      _buildTipChip('10%', 10.0),
                      _buildTipChip('12.5%', 12.5),
                      ChoiceChip(
                        label: Text(
                          useCustomTipAmount
                              ? formatMoney(customTipAmount)
                              : l10n.liveCustomCurrency(currencySymbol),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color:
                                useCustomTipAmount ? Colors.white : darkColor,
                          ),
                        ),
                        selected: useCustomTipAmount,
                        selectedColor: primaryColor,
                        backgroundColor: Colors.white,
                        onSelected: (_) => onTapCustomTip(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.quickSplitSummaryTitle,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: darkColor,
                ),
              ),
              Text(
                l10n.liveTotalLabel(formatMoney(grandTotal)),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...people.map((person) {
            final double total = personGrandTotal(person);
            final bool canMarkPaid = total > 0.005;
            final bool isPaid = canMarkPaid && paidPeople.contains(person);

            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              elevation: 0,
              color: isPaid ? Colors.grey.shade50 : Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(
                  color: isPaid ? Colors.grey.shade300 : Colors.grey.shade200,
                ),
              ),
              child: ListTile(
                onTap: total > 0 ? () => onTapPerson(person) : null,
                leading: CircleAvatar(
                  backgroundColor: isPaid
                      ? Colors.grey.shade200
                      : primaryColor.withValues(alpha: 0.12),
                  child: Icon(
                    isPaid ? Icons.check_circle : Icons.qr_code_2,
                    color: isPaid ? Colors.grey : primaryColor,
                  ),
                ),
                title: Text(
                  person,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    decoration: isPaid ? TextDecoration.lineThrough : null,
                    color: isPaid ? Colors.grey.shade600 : darkColor,
                  ),
                ),
                subtitle: Text(
                  total > 0
                      ? (isPaid
                          ? l10n.quickSplitPaidTapBreakdown
                          : l10n.quickSplitTapQrWhatsapp)
                      : l10n.quickSplitNothingAssigned,
                  style: TextStyle(
                    fontSize: 12,
                    color: isPaid
                        ? Colors.grey.shade500
                        : const Color(0xFF64748B),
                  ),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      formatMoney(total),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        decoration: isPaid ? TextDecoration.lineThrough : null,
                        color: isPaid
                            ? Colors.grey.shade500
                            : (total > 0 ? primaryColor : Colors.grey),
                      ),
                    ),
                    if (canMarkPaid)
                      Checkbox(
                        value: isPaid,
                        activeColor: primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        onChanged: (bool? newValue) {
                          if (newValue != null) {
                            onTogglePersonPaid(person, newValue);
                          }
                        },
                      ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: isSaving ? null : onSaveOrUpdate,
              style: ElevatedButton.styleFrom(
                backgroundColor: currentBillId == null || hasUnsavedChanges
                    ? primaryColor
                    : darkColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: isSaving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : Icon(
                      currentBillId == null
                          ? Icons.bookmark_add_outlined
                          : Icons.save_outlined,
                      color: Colors.white,
                    ),
              label: Text(
                currentBillId == null
                    ? l10n.quickSplitSaveBill
                    : (hasUnsavedChanges
                        ? l10n.quickSplitSaveChanges
                        : l10n.liveUpdateSavedBill),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SupportBanner(
            title: l10n.quickSplitSupportTitle,
            subtitle: l10n.quickSplitSupportSubtitle,
          ),
        ],
      ),
    );
  }
}