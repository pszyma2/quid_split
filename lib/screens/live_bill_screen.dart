import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../l10n/app_localizations.dart';
import '../models/live_bill_session.dart';
import '../models/quick_split_bill.dart';
import '../services/live_bill_service.dart';
import '../services/quick_split_service.dart';
import '../services/receipt_parser_service.dart';
import '../services/region_service.dart';

class LiveBillScreen extends StatefulWidget {
  final String sessionCode;
  final String myName;

  const LiveBillScreen({
    super.key,
    required this.sessionCode,
    required this.myName,
  });

  @override
  State<LiveBillScreen> createState() => _LiveBillScreenState();
}

class _LiveBillScreenState extends State<LiveBillScreen> {
  final Color _primaryColor = const Color(0xFF10B981);
  final Color _darkColor = const Color(0xFF0F172A);
  final Color _bgColor = const Color(0xFFF8FAFC);

  final LiveBillService _liveBillService = LiveBillService();
  final QuickSplitService _quickSplitService = QuickSplitService();
  final ImagePicker _imagePicker = ImagePicker();
  final ReceiptParserService _parserService = ReceiptParserService();

  bool _isScanning = false;
  bool _isSavingBill = false;
  String? _savedBillId;
  String? _savedBillTitle;

  @override
  void dispose() {
    _parserService.dispose();
    super.dispose();
  }

  String _formatAmount(LiveBillSession session, double amount) {
    return RegionService.instance.formatAmount(
      amount,
      currencyCodeOverride: session.currencyCode,
    );
  }

  String _currencySymbol(LiveBillSession session) {
    switch (session.currencyCode.toUpperCase()) {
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

  String _buildEpcQrPayload(LiveBillSession session, {double? amount}) {
    final cleanIban =
        session.hostIban.replaceAll(RegExp(r'\s+'), '').toUpperCase();
    final holder = session.hostIbanName.trim().isNotEmpty
        ? session.hostIbanName.trim()
        : session.hostName;
    final amountLine = (amount != null && amount > 0)
        ? 'EUR${amount.toStringAsFixed(2)}'
        : '';
    final ref = 'QuidSplit ${session.title}';
    return [
      'BCD',
      '002',
      '1',
      'SCT',
      '',
      holder,
      cleanIban,
      amountLine,
      '',
      '',
      ref,
    ].join('\n');
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _showCurrencyPicker(LiveBillSession session) {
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
                l10n.liveTableCurrency,
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                  color: _darkColor,
                ),
              ),
              const SizedBox(height: 12),
              ...currencies.map((entry) {
                final String code = entry.$1;
                final String flag = entry.$2;
                final String label = entry.$3;
                final bool isSelected =
                    session.currencyCode.toUpperCase() == code;
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                  leading: Text(flag, style: const TextStyle(fontSize: 24)),
                  title: Text(
                    label,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: isSelected ? _primaryColor : _darkColor,
                    ),
                  ),
                  trailing: isSelected
                      ? Icon(Icons.check_circle_rounded, color: _primaryColor)
                      : null,
                  onTap: () async {
                    Navigator.pop(sheetContext);
                    try {
                      await _liveBillService.updateCurrency(
                        code: session.code,
                        currencyCode: code,
                      );
                    } catch (e) {
                      _showError(l10n.liveErrorUpdatingCurrency(e.toString()));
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

  double _personConsumedSubtotal(LiveBillSession session, String person) {
    double total = 0.0;
    for (final item in session.items) {
      if (item.assignedTo.isNotEmpty && item.assignedTo.contains(person)) {
        total += item.price / item.assignedTo.length;
      }
    }
    return total;
  }

  double _personTipShare(LiveBillSession session, String person) {
    final double assignedSubtotal = session.items
        .where((item) => item.assignedTo.isNotEmpty)
        .fold(0.0, (acc, item) => acc + item.price);
    final double personSubtotal = _personConsumedSubtotal(session, person);
    if (assignedSubtotal <= 0 || session.totalTip <= 0 || personSubtotal <= 0) {
      return 0.0;
    }
    return session.totalTip * (personSubtotal / assignedSubtotal);
  }

  double _personConsumedTotal(LiveBillSession session, String person) {
    return _personConsumedSubtotal(session, person) +
        _personTipShare(session, person);
  }

  double _personPaidOutOfPocket(LiveBillSession session, String person) {
    double paid = 0.0;
    for (final item in session.items) {
      final String payer =
          item.paidBy.isNotEmpty ? item.paidBy : session.hostName;
      if (payer == person) {
        paid += item.price;
      }
    }
    return paid;
  }

  String _buildFullSettlementShareText(
    LiveBillSession session,
    AppLocalizations l10n, {
    LiveBillTransfer? focusTransfer,
  }) {
    final String cleanSort =
        session.hostSortCode.replaceAll(RegExp(r'[^0-9]'), '');
    final String displaySort = cleanSort.length >= 6
        ? '${cleanSort.substring(0, 2)}-${cleanSort.substring(2, 4)}-${cleanSort.substring(4, 6)}'
        : session.hostSortCode;
    final bool hasUkBank =
        session.hostSortCode.isNotEmpty || session.hostAccountNumber.isNotEmpty;
    final bool hasBlik = session.hostBlikPhone.isNotEmpty;
    final bool hasPlAcc = session.hostPlAccountNumber.isNotEmpty;
    final bool hasIban = session.hostIban.isNotEmpty;

    final StringBuffer sb = StringBuffer();
    sb.writeln(l10n.liveShareHeader(session.title, session.code));

    if (focusTransfer != null) {
      sb.writeln(
        l10n.liveShareTransfer(
          focusTransfer.from,
          focusTransfer.to,
          _formatAmount(session, focusTransfer.amount),
        ),
      );
      sb.writeln('\n${l10n.liveShareItemsBreakdown(focusTransfer.from)}');
      for (final item in session.items) {
        if (item.assignedTo.contains(focusTransfer.from) &&
            item.assignedTo.isNotEmpty) {
          final double share = item.price / item.assignedTo.length;
          final String splitNote = item.assignedTo.length > 1
              ? ' (1/${item.assignedTo.length})'
              : '';
          sb.writeln('- ${item.name}$splitNote: ${_formatAmount(session, share)}');
        }
      }
      final double tipShare = _personTipShare(session, focusTransfer.from);
      if (tipShare > 0) {
        sb.writeln(
          l10n.liveShareTipShare(_formatAmount(session, tipShare)),
        );
      }
      final double paidByPerson =
          _personPaidOutOfPocket(session, focusTransfer.from);
      if (paidByPerson != 0) {
        sb.writeln(
          l10n.liveSharePaidOutOfPocket(_formatAmount(session, paidByPerson)),
        );
      }
    } else {
      final transfers = session.calculateSettlements();
      if (transfers.isNotEmpty) {
        sb.writeln('\n${l10n.liveShareWhoOwesWhom}');
        for (final t in transfers) {
          sb.writeln(
            '- ${t.from} → ${t.to}: ${_formatAmount(session, t.amount)}',
          );
        }
      }
      sb.writeln('\n${l10n.liveSharePaidVsShare}');
      for (final person in session.people) {
        final double paid = _personPaidOutOfPocket(session, person);
        final double share = _personConsumedTotal(session, person);
        sb.writeln(
          l10n.liveSharePersonPaidVsShare(
            person,
            _formatAmount(session, paid),
            _formatAmount(session, share),
          ),
        );
      }
    }

    if (session.hostPaymentLink.isNotEmpty) {
      sb.writeln(
        '\n${l10n.liveSharePayHostOnline(session.hostName, session.hostPaymentLink)}',
      );
    }
    if (hasBlik) {
      sb.writeln(l10n.groupShareBlik(_formatBlikPhone(session.hostBlikPhone)));
    }
    if (hasPlAcc) {
      sb.writeln(l10n.groupShareNrb(session.hostPlAccountNumber));
    }
    if (hasIban) {
      if (session.hostIbanName.isNotEmpty) {
        sb.writeln(l10n.groupShareRecipient(session.hostIbanName));
      }
      sb.writeln(l10n.groupShareIban(session.hostIban));
    }
    if (hasUkBank) {
      if (displaySort.isNotEmpty) sb.writeln(l10n.groupShareSortCode(displaySort));
      if (session.hostAccountNumber.isNotEmpty) {
        sb.writeln(l10n.groupShareAccount(session.hostAccountNumber));
      }
    }

    return sb.toString().trim();
  }

  Widget _buildHostBankDetailsBox(
    LiveBillSession session,
    AppLocalizations l10n, {
    double? transferAmount,
  }) {
    final String cleanSort =
        session.hostSortCode.replaceAll(RegExp(r'[^0-9]'), '');
    final String displaySort = cleanSort.length >= 6
        ? '${cleanSort.substring(0, 2)}-${cleanSort.substring(2, 4)}-${cleanSort.substring(4, 6)}'
        : session.hostSortCode;
    final bool hasUkBank =
        session.hostSortCode.isNotEmpty || session.hostAccountNumber.isNotEmpty;
    final bool hasBlik = session.hostBlikPhone.isNotEmpty;
    final bool hasPlAcc = session.hostPlAccountNumber.isNotEmpty;
    final bool hasIban = session.hostIban.isNotEmpty;
    final bool isEur = session.currencyCode.toUpperCase() == 'EUR';

    if (!hasUkBank && !hasBlik && !hasPlAcc && !hasIban) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        if (hasBlik) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _primaryColor.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _primaryColor.withValues(alpha: 0.35)),
            ),
            child: Column(
              children: [
                Text(
                  l10n.transferBlikPhoneTitle,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: _primaryColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatBlikPhone(session.hostBlikPhone),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: _darkColor,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  alignment: WrapAlignment.center,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        Clipboard.setData(
                          ClipboardData(text: session.hostBlikPhone),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(l10n.transferBlikCopied),
                          ),
                        );
                      },
                      icon: const Icon(Icons.copy, size: 15),
                      label: Text(l10n.transferCopyPhone),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _darkColor,
                        side: BorderSide(color: _darkColor),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                      ),
                    ),
                    if (transferAmount != null && transferAmount > 0)
                      OutlinedButton.icon(
                        onPressed: () {
                          final formatted = transferAmount
                              .toStringAsFixed(2)
                              .replaceAll('.', ',');
                          Clipboard.setData(ClipboardData(text: formatted));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.transferAmountCopied)),
                          );
                        },
                        icon: const Icon(Icons.copy, size: 15),
                        label: Text(l10n.transferCopyAmount),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _darkColor,
                          side: BorderSide(color: _darkColor),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
        if (hasPlAcc) ...[
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _bgColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              children: [
                Text(
                  l10n.groupShareNrb(session.hostPlAccountNumber),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: _darkColor,
                  ),
                ),
              ],
            ),
          ),
        ],
        if (hasIban) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _bgColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              children: [
                if (session.hostPaymentLink.isEmpty && isEur) ...[
                  Text(
                    l10n.liveSepaBankTransferQr,
                    style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: 160,
                    height: 160,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: QrImageView(
                        data: _buildEpcQrPayload(
                          session,
                          amount: transferAmount,
                        ),
                        eyeStyle: QrEyeStyle(
                          eyeShape: QrEyeShape.square,
                          color: _darkColor,
                        ),
                        dataModuleStyle: QrDataModuleStyle(
                          dataModuleShape: QrDataModuleShape.square,
                          color: _darkColor,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                if (session.hostIbanName.isNotEmpty)
                  Text(
                    session.hostIbanName,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: _darkColor,
                    ),
                  ),
                Text(
                  l10n.groupShareIban(session.hostIban),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: _darkColor,
                  ),
                ),
              ],
            ),
          ),
        ],
        if (hasUkBank) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _bgColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              children: [
                if (displaySort.isNotEmpty)
                  Text(
                    l10n.groupShareSortCode(displaySort),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: _darkColor,
                    ),
                  ),
                if (session.hostAccountNumber.isNotEmpty)
                  Text(
                    l10n.groupShareAccount(session.hostAccountNumber),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: _darkColor,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Future<void> _saveLiveBillToHistory(LiveBillSession session) async {
    final l10n = AppLocalizations.of(context)!;
    if (session.items.isEmpty) {
      _showError(l10n.liveAddOneItemBeforeSave);
      return;
    }

    setState(() => _isSavingBill = true);
    try {
      final now = DateTime.now();
      final String title = _savedBillTitle ?? session.title;
      final List<BillItem> convertedItems = session.items
          .map(
            (liveItem) => BillItem(
              id: liveItem.id,
              name: liveItem.name,
              price: liveItem.price,
              assignedTo: Set<String>.from(liveItem.assignedTo),
            ),
          )
          .toList();

      final Set<String> settledPeople = <String>{};
      for (final key in session.settledTransferKeys) {
        final parts = key.split('->');
        if (parts.isNotEmpty && parts.first.isNotEmpty) {
          settledPeople.add(parts.first);
        }
      }

      final cleanPeople =
          session.people.where((p) => p.isNotEmpty && p != 'You').toList();

      if (_savedBillId == null) {
        final newBill = SavedQuickBill(
          id: '',
          title: title,
          people: cleanPeople,
          paidPeople: settledPeople,
          items: convertedItems,
          tipPercent: session.tipPercent,
          useCustomTipAmount: session.useCustomTipAmount,
          customTipAmount: session.customTipAmount,
          liveSessionCode: session.code,
          createdAt: now,
          updatedAt: now,
        );
        final createdId = await _quickSplitService.saveNewBill(newBill);
        if (!mounted) return;
        setState(() {
          _savedBillId = createdId;
          _savedBillTitle = title;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.liveSavedToSavedBills(title))),
        );
      } else {
        final updatedBill = SavedQuickBill(
          id: _savedBillId!,
          title: title,
          people: cleanPeople,
          paidPeople: settledPeople,
          items: convertedItems,
          tipPercent: session.tipPercent,
          useCustomTipAmount: session.useCustomTipAmount,
          customTipAmount: session.customTipAmount,
          liveSessionCode: session.code,
          createdAt: now,
          updatedAt: now,
        );
        await _quickSplitService.updateBill(updatedBill);
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.liveUpdatedInSavedBills(title))),
        );
      }
    } catch (e) {
      _showError(l10n.liveErrorSavingBill(e.toString()));
    } finally {
      if (mounted) setState(() => _isSavingBill = false);
    }
  }

  void _showInviteDialog(LiveBillSession session) {
    final l10n = AppLocalizations.of(context)!;
    final String shareText = l10n.liveInviteShareText(
      session.title,
      session.code,
    );

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          l10n.liveTableCodeTitle(session.code),
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.w900, color: _darkColor),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.liveInviteDescription,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 180,
              height: 180,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: QrImageView(
                  data: 'QUIDSPLIT_LIVE:${session.code}',
                  eyeStyle: QrEyeStyle(
                    eyeShape: QrEyeShape.square,
                    color: _darkColor,
                  ),
                  dataModuleStyle: QrDataModuleStyle(
                    dataModuleShape: QrDataModuleShape.square,
                    color: _darkColor,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.share, color: Colors.white, size: 18),
                label: Text(
                  l10n.liveShareTableCode,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  SharePlus.instance.share(ShareParams(text: shareText));
                },
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  side: BorderSide(color: _darkColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: Icon(Icons.copy, color: _darkColor, size: 18),
                label: Text(
                  l10n.liveCopyCode,
                  style: TextStyle(
                    color: _darkColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: session.code));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.liveTableCodeCopied)),
                  );
                },
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.commonClose),
          ),
        ],
      ),
    );
  }

  void _showHostPaymentQrDialog(LiveBillSession session) {
    final l10n = AppLocalizations.of(context)!;
    final String shareText = _buildFullSettlementShareText(session, l10n);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          l10n.liveSettlementAndPay(session.hostName),
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.w900, color: _darkColor),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (session.hostPaymentLink.isNotEmpty) ...[
                Text(
                  l10n.liveScanQrPaymentLink,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: 180,
                  height: 180,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: QrImageView(
                      data: session.hostPaymentLink,
                      eyeStyle: QrEyeStyle(
                        eyeShape: QrEyeShape.square,
                        color: _darkColor,
                      ),
                      dataModuleStyle: QrDataModuleStyle(
                        dataModuleShape: QrDataModuleShape.square,
                        color: _darkColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  session.hostPaymentLink,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _darkColor,
                  ),
                ),
              ],
              _buildHostBankDetailsBox(session, l10n),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _bgColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.livePaidVsShareSummary,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: _darkColor,
                      ),
                    ),
                    const SizedBox(height: 6),
                    ...session.people.map((person) {
                      final double paid =
                          _personPaidOutOfPocket(session, person);
                      final double share =
                          _personConsumedTotal(session, person);
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              person,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              l10n.livePaidAndShareRow(
                                _formatAmount(session, paid),
                                _formatAmount(session, share),
                              ),
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.share, color: Colors.white, size: 18),
                  label: Text(
                    l10n.liveShareSettlementDetails,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {
                    SharePlus.instance.share(ShareParams(text: shareText));
                  },
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    side: BorderSide(color: _darkColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: Icon(Icons.copy, color: _darkColor, size: 18),
                  label: Text(
                    l10n.liveCopySettlementText,
                    style: TextStyle(
                      color: _darkColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: shareText));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.liveSettlementCopied)),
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
            child: Text(l10n.commonClose),
          ),
        ],
      ),
    );
  }

  Future<String?> _pickPayerDialog(LiveBillSession session) async {
    final l10n = AppLocalizations.of(context)!;
    String selectedPayer = session.people.contains(widget.myName)
        ? widget.myName
        : session.hostName;
    final TextEditingController customController = TextEditingController();

    return showDialog<String>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(l10n.liveWhoPaidReceiptTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.liveWhoPaidReceiptSubtitle,
                style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: session.people.map((person) {
                  final bool isSelected = selectedPayer == person &&
                      customController.text.trim().isEmpty;
                  return ChoiceChip(
                    label: Text(
                      person,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : _darkColor,
                      ),
                    ),
                    selected: isSelected,
                    selectedColor: _primaryColor,
                    backgroundColor: _bgColor,
                    onSelected: (_) {
                      setDialogState(() {
                        selectedPayer = person;
                        customController.clear();
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: customController,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  labelText: l10n.liveOrTypeAnotherName,
                  prefixIcon: const Icon(Icons.person_outline),
                ),
                onChanged: (_) => setDialogState(() {}),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n.commonCancel),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
              onPressed: () {
                final custom = customController.text.trim();
                Navigator.pop(
                  dialogContext,
                  custom.isNotEmpty ? custom : selectedPayer,
                );
              },
              child: Text(
                l10n.commonContinue,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _scanAnotherReceipt(
    LiveBillSession session,
    ImageSource source,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final String? payer = await _pickPayerDialog(session);
    if (payer == null || payer.isEmpty || !mounted) return;

    try {
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: source,
        imageQuality: 90,
      );
      if (pickedFile == null) return;

      setState(() => _isScanning = true);

      final ReceiptParseResult result =
          await _parserService.scanReceipt(File(pickedFile.path));

      if (!mounted) return;

      if (result.items.isEmpty) {
        _showError(l10n.liveScanNoItemsError);
        return;
      }

      final int now = DateTime.now().millisecondsSinceEpoch;
      final List<LiveBillItem> newItems = [];
      for (int i = 0; i < result.items.length; i++) {
        final parsed = result.items[i];
        newItems.add(
          LiveBillItem(
            id: '${now}_$i',
            name: parsed.name,
            price: parsed.price,
            assignedTo: const [],
            paidBy: payer,
          ),
        );
      }

      await _liveBillService.appendReceiptItems(
        code: session.code,
        newItems: newItems,
        paidBy: payer,
        additionalServiceCharge: result.detectedServiceCharge,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.liveScanAddedItems(newItems.length, payer)),
          ),
        );
      }
    } catch (e) {
      _showError(l10n.liveErrorScanningReceipt(e.toString()));
    } finally {
      if (mounted) setState(() => _isScanning = false);
    }
  }

  void _showAddReceiptSheet(LiveBillSession session) {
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
                l10n.liveAddReceipt,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: _primaryColor.withValues(alpha: 0.12),
                  child: Icon(Icons.camera_alt, color: _primaryColor),
                ),
                title: Text(
                  l10n.liveTakePhoto,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(l10n.liveTakePhotoSubtitle),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _scanAnotherReceipt(session, ImageSource.camera);
                },
              ),
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: _darkColor.withValues(alpha: 0.1),
                  child: Icon(Icons.photo_library, color: _darkColor),
                ),
                title: Text(
                  l10n.liveChooseGallery,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(l10n.liveChooseGallerySubtitle),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _scanAnotherReceipt(session, ImageSource.gallery);
                },
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _bgColor,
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
                          color: Color(0xFF64748B),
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

  void _showAddOrEditItemDialog(
    LiveBillSession session, {
    LiveBillItem? existingItem,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final TextEditingController nameController =
        TextEditingController(text: existingItem?.name ?? '');
    final TextEditingController priceController = TextEditingController(
      text: existingItem != null ? existingItem.price.toStringAsFixed(2) : '',
    );
    String selectedPayer = existingItem?.paidBy.isNotEmpty == true
        ? existingItem!.paidBy
        : (session.people.contains(widget.myName)
            ? widget.myName
            : session.hostName);
    final String symbol = _currencySymbol(session);

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(
            existingItem == null ? l10n.liveAddRoundItem : l10n.liveEditItem,
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: nameController,
                  autofocus: true,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    labelText: l10n.liveItemRoundHint,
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
                    labelText: l10n.livePriceDiscountHint(symbol),
                    prefixText: '$symbol ',
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.livePaidByLabel,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF475569),
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: session.people.map((person) {
                    final bool isSelected = selectedPayer == person;
                    return ChoiceChip(
                      label: Text(
                        person,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: isSelected ? Colors.white : _darkColor,
                        ),
                      ),
                      selected: isSelected,
                      selectedColor: _primaryColor,
                      backgroundColor: _bgColor,
                      onSelected: (_) {
                        setDialogState(() => selectedPayer = person);
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          actions: [
            if (existingItem != null)
              TextButton.icon(
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                onPressed: () async {
                  Navigator.pop(dialogContext);
                  try {
                    await _liveBillService.deleteItem(
                      code: session.code,
                      itemId: existingItem.id,
                    );
                  } catch (e) {
                    _showError(l10n.liveErrorDeletingItem(e.toString()));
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
                final name = nameController.text.trim();
                final price = double.tryParse(
                  priceController.text.trim().replaceAll(',', '.'),
                );
                if (name.isEmpty || price == null || price == 0) return;

                Navigator.pop(dialogContext);
                try {
                  final item = existingItem != null
                      ? existingItem.copyWith(
                          name: name,
                          price: price,
                          paidBy: selectedPayer,
                        )
                      : LiveBillItem(
                          id: DateTime.now().millisecondsSinceEpoch.toString(),
                          name: name,
                          price: price,
                          assignedTo: const [],
                          receiptLabel:
                              l10n.liveRoundReceiptLabel(session.receiptCount),
                          paidBy: selectedPayer,
                        );
                  await _liveBillService.addOrUpdateItem(
                    code: session.code,
                    item: item,
                  );
                } catch (e) {
                  _showError(l10n.liveErrorSavingItem(e.toString()));
                }
              },
              child: Text(
                existingItem == null ? l10n.commonAdd : l10n.commonSave,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCustomTipDialog(LiveBillSession session) {
    final l10n = AppLocalizations.of(context)!;
    final TextEditingController controller = TextEditingController(
      text: session.customTipAmount > 0
          ? session.customTipAmount.toStringAsFixed(2)
          : '',
    );
    final String symbol = _currencySymbol(session);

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
            labelText: l10n.transferAmountLabel(symbol),
            prefixText: '$symbol ',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.commonCancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
            onPressed: () async {
              final val = double.tryParse(
                controller.text.trim().replaceAll(',', '.'),
              );
              Navigator.pop(dialogContext);
              try {
                if (val != null && val > 0) {
                  await _liveBillService.updateTip(
                    code: session.code,
                    tipPercent: 0.0,
                    useCustomTipAmount: true,
                    customTipAmount: val,
                  );
                } else {
                  await _liveBillService.updateTip(
                    code: session.code,
                    tipPercent: 0.0,
                    useCustomTipAmount: false,
                    customTipAmount: 0.0,
                  );
                }
              } catch (e) {
                _showError(l10n.liveErrorUpdatingTip(e.toString()));
              }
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

  void _showTransferDetailDialog(
    LiveBillSession session,
    LiveBillTransfer transfer,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final String shareText = _buildFullSettlementShareText(
      session,
      l10n,
      focusTransfer: transfer,
    );

    final assignedItems = session.items
        .where(
          (i) => i.assignedTo.contains(transfer.from) && i.assignedTo.isNotEmpty,
        )
        .toList();
    final double tipShare = _personTipShare(session, transfer.from);
    final double paidOutOfPocket =
        _personPaidOutOfPocket(session, transfer.from);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          '${transfer.from} → ${transfer.to}',
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.w900, color: _darkColor),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _formatAmount(session, transfer.amount),
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  color: _primaryColor,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _bgColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.liveBreakdownFor(transfer.from),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: _darkColor,
                      ),
                    ),
                    const SizedBox(height: 6),
                    ...assignedItems.map((item) {
                      final double share = item.price / item.assignedTo.length;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                item.assignedTo.length > 1
                                    ? '${item.name} (1/${item.assignedTo.length})'
                                    : item.name,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                            Text(
                              _formatAmount(session, share),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: share < 0 ? _primaryColor : _darkColor,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    if (tipShare > 0) ...[
                      const Divider(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            l10n.liveTipServiceCharge,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF64748B),
                            ),
                          ),
                          Text(
                            _formatAmount(session, tipShare),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (paidOutOfPocket != 0) ...[
                      const Divider(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            l10n.liveAlreadyPaidOutOfPocket,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF64748B),
                            ),
                          ),
                          Text(
                            _formatAmount(session, -paidOutOfPocket),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: _primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              if (session.hostPaymentLink.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  l10n.liveScanQrPayOnline,
                  style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: 170,
                  height: 170,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: QrImageView(
                      data: session.hostPaymentLink,
                      eyeStyle: QrEyeStyle(
                        eyeShape: QrEyeShape.square,
                        color: _darkColor,
                      ),
                      dataModuleStyle: QrDataModuleStyle(
                        dataModuleShape: QrDataModuleShape.square,
                        color: _darkColor,
                      ),
                    ),
                  ),
                ),
              ],
              _buildHostBankDetailsBox(
                session,
                l10n,
                transferAmount: transfer.amount,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.share, color: Colors.white, size: 18),
                  label: Text(
                    l10n.liveShareSettlementBreakdown,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {
                    SharePlus.instance.share(ShareParams(text: shareText));
                  },
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    side: BorderSide(color: _darkColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: Icon(Icons.copy, color: _darkColor, size: 18),
                  label: Text(
                    l10n.liveCopyText,
                    style: TextStyle(
                      color: _darkColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: shareText));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.liveSettlementCopied)),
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
            child: Text(l10n.commonClose),
          ),
        ],
      ),
    );
  }

  void _confirmCloseSession(LiveBillSession session) {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l10n.liveCloseTableTitle),
        content: Text(l10n.liveCloseTableContent),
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
                await _liveBillService.closeSession(session.code);
              } catch (e) {
                _showError(l10n.liveErrorClosingSession(e.toString()));
              }
            },
            child: Text(
              l10n.liveCloseSessionButton,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipChip(
    LiveBillSession session,
    AppLocalizations l10n,
    String label,
    double percent,
  ) {
    final bool isSelected =
        !session.useCustomTipAmount && session.tipPercent == percent;
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: isSelected ? Colors.white : _darkColor,
        ),
      ),
      selected: isSelected,
      selectedColor: _primaryColor,
      backgroundColor: Colors.white,
      onSelected: (_) async {
        try {
          await _liveBillService.updateTip(
            code: session.code,
            tipPercent: percent,
            useCustomTipAmount: false,
            customTipAmount: 0.0,
          );
        } catch (e) {
          _showError(l10n.liveErrorUpdatingTip(e.toString()));
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final String? currentUid = FirebaseAuth.instance.currentUser?.uid;

    return StreamBuilder<LiveBillSession?>(
      stream: _liveBillService.watchSession(widget.sessionCode),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            backgroundColor: _bgColor,
            appBar: AppBar(
              title: Text(
                l10n.liveTableSplitTitle,
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
              backgroundColor: const Color(0xFFF59E0B),
              iconTheme: const IconThemeData(color: Colors.white),
            ),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        final LiveBillSession? session = snapshot.data;
        if (session == null) {
          return Scaffold(
            backgroundColor: _bgColor,
            appBar: AppBar(
              title: Text(
                l10n.liveTableSplitTitle,
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
              backgroundColor: const Color(0xFFF59E0B),
              iconTheme: const IconThemeData(color: Colors.white),
            ),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l10n.liveSessionNotFound,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Color(0xFF64748B)),
                ),
              ),
            ),
          );
        }

        final bool isHost = currentUid != null && currentUid == session.hostUid;
        final List<LiveBillTransfer> settlements = session.calculateSettlements();

        return Scaffold(
          backgroundColor: _bgColor,
          appBar: AppBar(
            title: Text(
              session.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            backgroundColor: const Color(0xFFF59E0B),
            iconTheme: const IconThemeData(color: Colors.white),
            elevation: 0,
            actions: [
              if (isHost && !session.isClosed)
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 10, 4, 10),
                  child: TextButton(
                    onPressed: () => _showCurrencyPicker(session),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.white.withValues(alpha: 0.2),
                      foregroundColor: Colors.white,
                      minimumSize: Size.zero,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      session.currencyCode.toUpperCase(),
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 10, 8, 10),
                child: TextButton.icon(
                  onPressed: () => _showInviteDialog(session),
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.2),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.qr_code_2, size: 18),
                  label: Text(
                    session.code,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              if (isHost && !session.isClosed)
                IconButton(
                  icon: const Icon(Icons.lock_outline),
                  tooltip: l10n.liveCloseSessionTooltip,
                  onPressed: () => _confirmCloseSession(session),
                ),
            ],
          ),
          body: Stack(
            children: [
              CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: session.isClosed
                              ? Colors.grey.shade200
                              : _primaryColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: session.isClosed
                                ? Colors.grey.shade400
                                : _primaryColor.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  session.isClosed
                                      ? Icons.lock
                                      : Icons.sensors,
                                  color: session.isClosed
                                      ? Colors.grey.shade700
                                      : _primaryColor,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        session.isClosed
                                            ? l10n.liveSessionClosed
                                            : l10n.liveSyncActive(widget.myName),
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w800,
                                          color: _darkColor,
                                        ),
                                      ),
                                      Text(
                                        isHost
                                            ? l10n.liveHostModeSubtitle
                                            : l10n.liveGuestModeSubtitle,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF475569),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            if (!session.isClosed) ...[
                              const SizedBox(height: 12),
                              InkWell(
                                borderRadius: BorderRadius.circular(12),
                                onTap: () => _showInviteDialog(session),
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: _primaryColor.withValues(
                                        alpha: 0.45,
                                      ),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              l10n.liveShareCodePrompt,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xFF475569),
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              session.code,
                                              style: TextStyle(
                                                fontSize: 26,
                                                fontWeight: FontWeight.w900,
                                                letterSpacing: 3.0,
                                                color: _darkColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: _primaryColor,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(
                                              Icons.qr_code_2,
                                              color: Colors.white,
                                              size: 18,
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              l10n.commonShare,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 13,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (!session.isClosed)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () => _showAddReceiptSheet(session),
                                icon: const Icon(
                                  Icons.document_scanner_outlined,
                                  color: Colors.white,
                                ),
                                label: Text(
                                  l10n.liveAddReceipt,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _primaryColor,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 13),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () =>
                                    _showAddOrEditItemDialog(session),
                                icon: const Icon(Icons.add, color: Colors.white),
                                label: Text(
                                  l10n.liveAddItem,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _darkColor,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 13),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (session.hasUnassignedItems)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.amber.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.amber.shade300),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.warning_amber_rounded,
                                color: Colors.amber.shade800,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  l10n.liveUnassignedWarning(
                                    _formatAmount(
                                      session,
                                      session.unassignedTotal,
                                    ),
                                  ),
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.amber.shade900,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  if (session.items.isEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 36,
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.sports_bar_outlined,
                              size: 56,
                              color: Colors.grey.shade300,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              l10n.liveEmptyTableHint,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final LiveBillItem item = session.items[index];
                            final bool allSelected = session.people.isNotEmpty &&
                                item.assignedTo.length == session.people.length;
                            final bool canEditItem = !session.isClosed &&
                                (isHost || item.paidBy == widget.myName);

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
                                      onTap: canEditItem
                                          ? () => _showAddOrEditItemDialog(
                                                session,
                                                existingItem: item,
                                              )
                                          : null,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  item.name,
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                    color: _darkColor,
                                                  ),
                                                ),
                                                const SizedBox(height: 2),
                                                Text(
                                                  l10n.liveItemReceiptPaidBy(
                                                    item.receiptLabel,
                                                    item.paidBy.isNotEmpty
                                                        ? item.paidBy
                                                        : session.hostName,
                                                  ),
                                                  style: const TextStyle(
                                                    fontSize: 11,
                                                    color: Color(0xFF64748B),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            _formatAmount(session, item.price),
                                            style: TextStyle(
                                              fontSize: 17,
                                              fontWeight: FontWeight.w900,
                                              color: item.price < 0
                                                  ? _primaryColor
                                                  : _darkColor,
                                            ),
                                          ),
                                          if (canEditItem) ...[
                                            const SizedBox(width: 4),
                                            const Icon(
                                              Icons.edit_outlined,
                                              size: 16,
                                              color: Color(0xFF94A3B8),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Wrap(
                                      spacing: 6,
                                      runSpacing: 6,
                                      children: [
                                        if (!session.isClosed)
                                          FilterChip(
                                            label: Text(
                                              l10n.historyFilterAll,
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: allSelected
                                                    ? Colors.white
                                                    : _darkColor,
                                              ),
                                            ),
                                            selected: allSelected,
                                            selectedColor: _darkColor,
                                            checkmarkColor: Colors.white,
                                            backgroundColor: _bgColor,
                                            onSelected: (selected) async {
                                              try {
                                                await _liveBillService
                                                    .assignItemToAll(
                                                  code: session.code,
                                                  itemId: item.id,
                                                  selectAll: selected,
                                                );
                                              } catch (e) {
                                                _showError(
                                                  l10n.liveErrorUpdatingItem(
                                                    e.toString(),
                                                  ),
                                                );
                                              }
                                            },
                                          ),
                                        ...session.people.map((person) {
                                          final bool isAssigned =
                                              item.assignedTo.contains(person);
                                          final bool canToggle =
                                              !session.isClosed;

                                          return FilterChip(
                                            label: Text(
                                              person,
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: isAssigned
                                                    ? Colors.white
                                                    : _darkColor,
                                              ),
                                            ),
                                            selected: isAssigned,
                                            selectedColor: _primaryColor,
                                            checkmarkColor: Colors.white,
                                            backgroundColor: _bgColor,
                                            onSelected: canToggle
                                                ? (_) async {
                                                    try {
                                                      await _liveBillService
                                                          .toggleItemAssignment(
                                                        code: session.code,
                                                        itemId: item.id,
                                                        personName: person,
                                                      );
                                                    } catch (e) {
                                                      _showError(
                                                        l10n.liveErrorUpdatingItem(
                                                          e.toString(),
                                                        ),
                                                      );
                                                    }
                                                  }
                                                : null,
                                          );
                                        }),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                          childCount: session.items.length,
                        ),
                      ),
                    ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 36),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (isHost && !session.isClosed)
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          l10n.liveServiceChargeTip,
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w800,
                                            color: _darkColor,
                                          ),
                                        ),
                                        Text(
                                          _formatAmount(
                                            session,
                                            session.totalTip,
                                          ),
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w800,
                                            color: _primaryColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 6,
                                      children: [
                                        _buildTipChip(session, l10n, '0%', 0.0),
                                        _buildTipChip(session, l10n, '10%', 10.0),
                                        _buildTipChip(session, l10n, '12.5%', 12.5),
                                        ChoiceChip(
                                          label: Text(
                                            session.useCustomTipAmount
                                                ? _formatAmount(
                                                    session,
                                                    session.customTipAmount,
                                                  )
                                                : l10n.liveCustomCurrency(
                                                    _currencySymbol(session),
                                                  ),
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: session.useCustomTipAmount
                                                  ? Colors.white
                                                  : _darkColor,
                                            ),
                                          ),
                                          selected: session.useCustomTipAmount,
                                          selectedColor: _primaryColor,
                                          backgroundColor: Colors.white,
                                          onSelected: (_) =>
                                              _showCustomTipDialog(session),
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
                                l10n.liveSettlementsTitle,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                  color: _darkColor,
                                ),
                              ),
                              Text(
                                l10n.liveTotalLabel(
                                  _formatAmount(session, session.grandTotal),
                                ),
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: _primaryColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          if (settlements.isEmpty)
                            Card(
                              elevation: 0,
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                                side: BorderSide(color: Colors.grey.shade200),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Text(
                                  l10n.liveAllSquare,
                                  style: const TextStyle(
                                    color: Color(0xFF64748B),
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            )
                          else
                            ...settlements.map((transfer) {
                              final bool isSettled = session.settledTransferKeys
                                  .contains(transfer.key);

                              return Card(
                                margin: const EdgeInsets.only(bottom: 8),
                                elevation: 0,
                                color: isSettled
                                    ? Colors.grey.shade50
                                    : Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  side: BorderSide(
                                    color: isSettled
                                        ? Colors.grey.shade300
                                        : Colors.grey.shade200,
                                  ),
                                ),
                                child: ListTile(
                                  onTap: () => _showTransferDetailDialog(
                                    session,
                                    transfer,
                                  ),
                                  leading: CircleAvatar(
                                    backgroundColor: isSettled
                                        ? Colors.grey.shade200
                                        : _primaryColor.withValues(alpha: 0.12),
                                    child: Icon(
                                      isSettled
                                          ? Icons.check_circle
                                          : Icons.swap_horiz,
                                      color: isSettled
                                          ? Colors.grey
                                          : _primaryColor,
                                    ),
                                  ),
                                  title: Text(
                                    l10n.liveTransferOwes(
                                      transfer.from,
                                      transfer.to,
                                    ),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      decoration: isSettled
                                          ? TextDecoration.lineThrough
                                          : null,
                                      color: isSettled
                                          ? Colors.grey.shade600
                                          : _darkColor,
                                    ),
                                  ),
                                  subtitle: Text(
                                    isSettled
                                        ? l10n.liveSettledTapDetails
                                        : l10n.liveTapForBreakdown,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: isSettled
                                          ? Colors.grey.shade500
                                          : const Color(0xFF64748B),
                                    ),
                                  ),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        _formatAmount(session, transfer.amount),
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w900,
                                          decoration: isSettled
                                              ? TextDecoration.lineThrough
                                              : null,
                                          color: isSettled
                                              ? Colors.grey.shade500
                                              : _primaryColor,
                                        ),
                                      ),
                                      if (isHost ||
                                          transfer.from == widget.myName ||
                                          transfer.to == widget.myName)
                                        Checkbox(
                                          value: isSettled,
                                          activeColor: _primaryColor,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4),
                                          ),
                                          onChanged: (bool? value) async {
                                            if (value == null) return;
                                            try {
                                              await _liveBillService
                                                  .toggleTransferSettled(
                                                code: session.code,
                                                transferKey: transfer.key,
                                                isSettled: value,
                                              );
                                            } catch (e) {
                                              _showError(
                                                l10n.liveErrorUpdatingSettlement(
                                                  e.toString(),
                                                ),
                                              );
                                            }
                                          },
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          if (session.people.isNotEmpty &&
                              session.items.isNotEmpty) ...[
                            const SizedBox(height: 14),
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
                                    Text(
                                      l10n.livePaidVsShareBreakdown,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                        color: _darkColor,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    ...session.people.map((person) {
                                      final double paid =
                                          _personPaidOutOfPocket(
                                        session,
                                        person,
                                      );
                                      final double share =
                                          _personConsumedTotal(session, person);
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 4,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              person,
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: _darkColor,
                                              ),
                                            ),
                                            Text(
                                              l10n.livePaidAndShareRow(
                                                _formatAmount(session, paid),
                                                _formatAmount(session, share),
                                              ),
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: Color(0xFF475569),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }),
                                    const SizedBox(height: 10),
                                    SizedBox(
                                      width: double.infinity,
                                      child: OutlinedButton.icon(
                                        onPressed: () =>
                                            _showHostPaymentQrDialog(session),
                                        icon: Icon(
                                          Icons.qr_code_2,
                                          color: _primaryColor,
                                          size: 18,
                                        ),
                                        label: Text(
                                          l10n.liveShowPaymentQrButton,
                                          style: TextStyle(
                                            color: _darkColor,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        style: OutlinedButton.styleFrom(
                                          side:
                                              BorderSide(color: _primaryColor),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 10,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                          if (session.items.isNotEmpty) ...[
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: _isSavingBill
                                    ? null
                                    : () => _saveLiveBillToHistory(session),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _savedBillId == null
                                      ? _primaryColor
                                      : _darkColor,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                icon: _isSavingBill
                                    ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : Icon(
                                        _savedBillId == null
                                            ? Icons.bookmark_add_outlined
                                            : Icons.save_outlined,
                                        color: Colors.white,
                                      ),
                                label: Text(
                                  _savedBillId == null
                                      ? l10n.liveSaveToSavedBills
                                      : l10n.liveUpdateSavedBill,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              if (_isScanning)
                Container(
                  color: Colors.black.withValues(alpha: 0.45),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const CircularProgressIndicator(color: Colors.white),
                        const SizedBox(height: 16),
                        Text(
                          l10n.liveScanningReceipt,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}