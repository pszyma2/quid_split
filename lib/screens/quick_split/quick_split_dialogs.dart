import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../l10n/app_localizations.dart';
import '../../models/quick_split_bill.dart';
import '../../services/live_bill_service.dart';
import 'live_qr_scanner_page.dart';

class QuickSplitJoinResult {
  final String sessionCode;
  final String sessionTitle;
  final String myName;

  const QuickSplitJoinResult({
    required this.sessionCode,
    required this.sessionTitle,
    required this.myName,
  });
}

Future<QuickSplitJoinResult?> showQuickSplitJoinLiveDialog({
  required BuildContext context,
  required LiveBillService liveBillService,
  required String initialName,
  required Color primaryColor,
  required Color darkColor,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final TextEditingController codeController = TextEditingController();
  final TextEditingController nameController = TextEditingController(
    text: initialName,
  );
  bool isJoining = false;

  return showDialog<QuickSplitJoinResult>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (builderContext, setDialogState) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l10n.quickSplitJoinLiveTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: codeController,
              autofocus: true,
              textCapitalization: TextCapitalization.characters,
              maxLength: 6,
              decoration: InputDecoration(
                labelText: l10n.quickSplitTableCodeLabel,
                hintText: l10n.quickSplitTableCodeHint,
                prefixIcon: const Icon(Icons.tag),
                counterText: '',
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  side: BorderSide(color: primaryColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: Icon(Icons.qr_code_scanner, color: primaryColor, size: 18),
                label: Text(
                  l10n.quickSplitScanQr,
                  style: TextStyle(
                    color: darkColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: isJoining
                    ? null
                    : () async {
                        final String? scannedCode =
                            await Navigator.push<String>(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LiveQrScannerPage(),
                          ),
                        );
                        if (scannedCode != null &&
                            scannedCode.isNotEmpty &&
                            dialogContext.mounted) {
                          setDialogState(() {
                            codeController.text = scannedCode;
                          });
                        }
                      },
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: nameController,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: l10n.quickSplitYourNameLabel,
                hintText: l10n.quickSplitYourNameHint,
                prefixIcon: const Icon(Icons.person_outline),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: isJoining ? null : () => Navigator.pop(dialogContext),
            child: Text(l10n.commonCancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
            onPressed: isJoining
                ? null
                : () async {
                    final code = codeController.text.trim().toUpperCase();
                    final name = nameController.text.trim();
                    if (code.length < 4 || name.isEmpty) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(l10n.quickSplitEnterCodeAndName),
                          ),
                        );
                      }
                      return;
                    }

                    setDialogState(() => isJoining = true);
                    try {
                      final session = await liveBillService.joinSession(
                        code: code,
                        personName: name,
                      );
                      if (!dialogContext.mounted) return;
                      Navigator.pop(
                        dialogContext,
                        QuickSplitJoinResult(
                          sessionCode: session.code,
                          sessionTitle: session.title,
                          myName: name,
                        ),
                      );
                    } catch (e) {
                      if (dialogContext.mounted) {
                        setDialogState(() => isJoining = false);
                      }
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              e.toString().replaceFirst('Exception: ', ''),
                            ),
                          ),
                        );
                      }
                    }
                  },
            child: isJoining
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    l10n.quickSplitJoinButton,
                    style: const TextStyle(color: Colors.white),
                  ),
          ),
        ],
      ),
    ),
  );
}

void showQuickSplitScanSourceSheet({
  required BuildContext context,
  required Color primaryColor,
  required Color darkColor,
  required ValueChanged<ImageSource> onSourceSelected,
}) {
  final l10n = AppLocalizations.of(context)!;

  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.quickSplitScanReceipt,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: CircleAvatar(
                backgroundColor: primaryColor.withValues(alpha: 0.12),
                child: Icon(Icons.camera_alt, color: primaryColor),
              ),
              title: Text(
                l10n.liveTakePhoto,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(l10n.quickSplitTakePhotoSubtitle),
              onTap: () {
                Navigator.pop(sheetContext);
                onSourceSelected(ImageSource.camera);
              },
            ),
            ListTile(
              leading: CircleAvatar(
                backgroundColor: darkColor.withValues(alpha: 0.1),
                child: Icon(Icons.photo_library, color: darkColor),
              ),
              title: Text(
                l10n.liveChooseGallery,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(l10n.liveChooseGallerySubtitle),
              onTap: () {
                Navigator.pop(sheetContext);
                onSourceSelected(ImageSource.gallery);
              },
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.info_outline,
                    size: 18,
                    color: Color(0xFF64748B),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.liveScanTip,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color.fromARGB(255, 228, 40, 11),
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

void showQuickSplitAddPersonDialog({
  required BuildContext context,
  required List<String> existingPeople,
  required Color primaryColor,
  required ValueChanged<String> onPersonAdded,
}) {
  final l10n = AppLocalizations.of(context)!;
  final TextEditingController controller = TextEditingController();

  showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(l10n.groupAddPerson),
      content: TextField(
        controller: controller,
        autofocus: true,
        textCapitalization: TextCapitalization.words,
        decoration: InputDecoration(
          labelText: l10n.quickSplitFriendNameHint,
          prefixIcon: const Icon(Icons.person_add_alt_1),
        ),
        onSubmitted: (_) {
          final name = controller.text.trim();
          if (name.isNotEmpty && !existingPeople.contains(name)) {
            onPersonAdded(name);
          }
          Navigator.pop(dialogContext);
        },
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: Text(l10n.commonCancel),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
          onPressed: () {
            final name = controller.text.trim();
            if (name.isEmpty) return;
            if (existingPeople.contains(name)) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.quickSplitAlreadyAtTable(name))),
              );
              return;
            }
            onPersonAdded(name);
            Navigator.pop(dialogContext);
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

void showQuickSplitAddOrEditItemDialog({
  required BuildContext context,
  BillItem? existingItem,
  required String currencySymbol,
  required IconData currencyIcon,
  required Color primaryColor,
  required void Function(String name, double price) onSave,
  VoidCallback? onDelete,
}) {
  final l10n = AppLocalizations.of(context)!;
  final TextEditingController nameController =
      TextEditingController(text: existingItem?.name ?? '');
  final TextEditingController priceController = TextEditingController(
    text: existingItem != null ? existingItem.price.toStringAsFixed(2) : '',
  );

  showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(existingItem == null ? l10n.liveAddItem : l10n.liveEditItem),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: nameController,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: l10n.quickSplitItemNameHint,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: priceController,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
              signed: true,
            ),
            decoration: InputDecoration(
              labelText: l10n.livePriceDiscountHint(currencySymbol),
              prefixIcon: Icon(currencyIcon),
            ),
          ),
        ],
      ),
      actions: [
        if (existingItem != null && onDelete != null)
          TextButton.icon(
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            onPressed: () {
              onDelete();
              Navigator.pop(dialogContext);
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
          onPressed: () {
            final name = nameController.text.trim();
            final price = double.tryParse(
              priceController.text.trim().replaceAll(',', '.'),
            );
            if (name.isEmpty || price == null || price == 0) return;
            onSave(name, price);
            Navigator.pop(dialogContext);
          },
          child: Text(
            existingItem == null ? l10n.commonAdd : l10n.commonSave,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    ),
  );
}

void showQuickSplitCustomTipDialog({
  required BuildContext context,
  required double currentCustomTip,
  required String currencySymbol,
  required IconData currencyIcon,
  required Color primaryColor,
  required ValueChanged<double?> onApply,
}) {
  final l10n = AppLocalizations.of(context)!;
  final TextEditingController controller = TextEditingController(
    text: currentCustomTip > 0 ? currentCustomTip.toStringAsFixed(2) : '',
  );

  showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(l10n.liveCustomTipTitle),
      content: TextField(
        controller: controller,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: l10n.transferAmountLabel(currencySymbol),
          prefixIcon: Icon(currencyIcon),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: Text(l10n.commonCancel),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
          onPressed: () {
            final val = double.tryParse(
              controller.text.trim().replaceAll(',', '.'),
            );
            onApply(val);
            Navigator.pop(dialogContext);
          },
          child: Text(
            l10n.commonApply,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    ),
  );
}

class BillTitleDialog extends StatefulWidget {
  final String titleText;
  final String confirmLabel;
  final String initialTitle;
  final Color primaryColor;

  const BillTitleDialog({
    super.key,
    required this.titleText,
    required this.confirmLabel,
    required this.initialTitle,
    required this.primaryColor,
  });

  @override
  State<BillTitleDialog> createState() => _BillTitleDialogState();
}

class _BillTitleDialogState extends State<BillTitleDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialTitle);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(widget.titleText),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: 50,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(
          labelText: l10n.quickSplitBillNameHint,
          counterText: '',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: widget.primaryColor, width: 2),
          ),
        ),
        onSubmitted: (_) {
          final text = _controller.text.trim();
          if (text.isNotEmpty) {
            Navigator.pop(context, text);
          }
        },
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.commonCancel),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: widget.primaryColor),
          onPressed: () {
            final text = _controller.text.trim();
            if (text.isEmpty) return;
            Navigator.pop(context, text);
          },
          child: Text(
            widget.confirmLabel,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}