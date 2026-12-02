import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import 'group_payment_dialog.dart';

void showGroupCurrencyPicker({
  required BuildContext context,
  required String currentCurrency,
  required Color primaryColor,
  required ValueChanged<String> onSelectCurrency,
}) {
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
                        ? primaryColor
                        : const Color(0xFF0F172A),
                  ),
                ),
                trailing: isSelected
                    ? Icon(Icons.check_circle_rounded, color: primaryColor)
                    : null,
                onTap: () {
                  Navigator.pop(sheetContext);
                  onSelectCurrency(code);
                },
              );
            }),
          ],
        ),
      ),
    ),
  );
}

void showGroupAddPersonDialog({
  required BuildContext context,
  required TextEditingController personNameController,
  required Color primaryColor,
  required Future<bool> Function(String name) onAddPerson,
}) {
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
              controller: personNameController,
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
          style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
          onPressed: () async {
            final name = personNameController.text.trim();
            if (name.isEmpty) return;
            final bool added = await onAddPerson(name);
            if (added) {
              personNameController.clear();
              if (dialogContext.mounted) {
                Navigator.pop(dialogContext);
              }
            }
          },
          child: Text(
            l10n.commonAdd,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    ),
  );
}

void showGroupAddExpenseDialog({
  required BuildContext context,
  required TextEditingController titleController,
  required TextEditingController amountController,
  required Map<String, String> membersMap,
  required String currentUserId,
  required String currencyCode,
  required Color primaryColor,
  required Future<bool> Function(String title, double amount, String payerId)
      onAddExpense,
}) {
  final l10n = AppLocalizations.of(context)!;

  String? selectedPayerId;
  if (membersMap.containsKey(currentUserId)) {
    selectedPayerId = currentUserId;
  } else if (membersMap.isNotEmpty) {
    selectedPayerId = membersMap.keys.first;
  }

  final String symbol = groupCurrencySymbol(currencyCode);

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
                controller: titleController,
                decoration: InputDecoration(
                  labelText: l10n.groupExpenseWhatForHint,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: amountController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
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
                    child: Text(
                      entry.value,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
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
            style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
            onPressed: () async {
              final amountText =
                  amountController.text.trim().replaceAll(',', '.');
              final title = titleController.text.trim();
              if (amountText.isEmpty || title.isEmpty) return;

              final amount = double.tryParse(amountText);
              if (amount == null || amount <= 0) return;

              final bool saved = await onAddExpense(
                title,
                amount,
                selectedPayerId ?? currentUserId,
              );
              if (saved) {
                amountController.clear();
                titleController.clear();
                if (dialogContext.mounted) {
                  Navigator.pop(dialogContext);
                }
              }
            },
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

void showGroupEditExpenseDialog({
  required BuildContext context,
  required String currentTitle,
  required double currentAmount,
  required String currentPaidBy,
  required Map<String, String> membersMap,
  required String currencyCode,
  required Color primaryColor,
  required Future<bool> Function() onDelete,
  required Future<bool> Function(String title, double amount, String payerId)
      onSave,
}) {
  final l10n = AppLocalizations.of(context)!;
  final TextEditingController editTitleController =
      TextEditingController(text: currentTitle);
  final TextEditingController editAmountController =
      TextEditingController(text: currentAmount.toString());

  String? selectedPayerId;
  if (membersMap.containsKey(currentPaidBy)) {
    selectedPayerId = currentPaidBy;
  } else if (membersMap.isNotEmpty) {
    selectedPayerId = membersMap.keys.first;
  }

  final String symbol = groupCurrencySymbol(currencyCode);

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
                decoration: InputDecoration(
                  labelText: l10n.groupExpenseWhatFor,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: editAmountController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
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
                    child: Text(
                      entry.value,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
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
              final bool deleted = await onDelete();
              if (deleted && dialogContext.mounted) {
                Navigator.pop(dialogContext);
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
            style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
            onPressed: () async {
              final title = editTitleController.text.trim();
              final amount = double.tryParse(
                editAmountController.text.trim().replaceAll(',', '.'),
              );
              if (title.isEmpty ||
                  amount == null ||
                  amount <= 0 ||
                  selectedPayerId == null) {
                return;
              }

              final bool updated =
                  await onSave(title, amount, selectedPayerId!);
              if (updated && dialogContext.mounted) {
                Navigator.pop(dialogContext);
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