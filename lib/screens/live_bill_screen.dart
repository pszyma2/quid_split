import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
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
    const currencies = [
      ('GBP', '🇬🇧', 'British Pound (£)'),
      ('PLN', '🇵🇱', 'Polski Złoty (zł)'),
      ('EUR', '🇪🇺', 'Euro (€)'),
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
                'Table Currency',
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
                      _showError('Could not update currency: $e');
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
    LiveBillSession session, {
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
    sb.writeln('QuidSplit Live — ${session.title} (Code: ${session.code})');

    if (focusTransfer != null) {
      sb.writeln(
        'Transfer: ${focusTransfer.from} owes ${focusTransfer.to} ${_formatAmount(session, focusTransfer.amount)}',
      );
      sb.writeln('\nItems breakdown for ${focusTransfer.from}:');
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
          '- Tip / Service charge share: ${_formatAmount(session, tipShare)}',
        );
      }
      final double paidByPerson =
          _personPaidOutOfPocket(session, focusTransfer.from);
      if (paidByPerson != 0) {
        sb.writeln(
          '- Paid out of pocket: ${_formatAmount(session, paidByPerson)}',
        );
      }
    } else {
      final transfers = session.calculateSettlements();
      if (transfers.isNotEmpty) {
        sb.writeln('\nWho owes whom:');
        for (final t in transfers) {
          sb.writeln(
            '- ${t.from} → ${t.to}: ${_formatAmount(session, t.amount)}',
          );
        }
      }
      sb.writeln('\nPaid vs. Share:');
      for (final person in session.people) {
        final double paid = _personPaidOutOfPocket(session, person);
        final double share = _personConsumedTotal(session, person);
        sb.writeln(
          '- $person: Paid ${_formatAmount(session, paid)} | Share ${_formatAmount(session, share)}',
        );
      }
    }

    if (session.hostPaymentLink.isNotEmpty) {
      sb.writeln('\nPay ${session.hostName} online: ${session.hostPaymentLink}');
    }
    if (hasBlik) {
      sb.writeln('BLIK na telefon: ${_formatBlikPhone(session.hostBlikPhone)}');
    }
    if (hasPlAcc) {
      sb.writeln('NRB: ${session.hostPlAccountNumber}');
    }
    if (hasIban) {
      if (session.hostIbanName.isNotEmpty) {
        sb.writeln('Recipient: ${session.hostIbanName}');
      }
      sb.writeln('IBAN: ${session.hostIban}');
    }
    if (hasUkBank) {
      if (displaySort.isNotEmpty) sb.writeln('Sort Code: $displaySort');
      if (session.hostAccountNumber.isNotEmpty) {
        sb.writeln('Account: ${session.hostAccountNumber}');
      }
    }

    return sb.toString().trim();
  }

  Widget _buildHostBankDetailsBox(
    LiveBillSession session, {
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
                  'BLIK na telefon',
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
                          const SnackBar(
                            content: Text('BLIK phone number copied!'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.copy, size: 15),
                      label: const Text('Copy Phone'),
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
                            const SnackBar(content: Text('Amount copied!')),
                          );
                        },
                        icon: const Icon(Icons.copy, size: 15),
                        label: const Text('Copy Amount'),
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
                  'NRB: ${session.hostPlAccountNumber}',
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
                if (session.hostPaymentLink.isEmpty) ...[
                  const Text(
                    'SEPA Bank Transfer QR (EPC)',
                    style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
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
                  'IBAN: ${session.hostIban}',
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
                    'Sort Code: $displaySort',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: _darkColor,
                    ),
                  ),
                if (session.hostAccountNumber.isNotEmpty)
                  Text(
                    'Account: ${session.hostAccountNumber}',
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
    if (session.items.isEmpty) {
      _showError('Add at least one item before saving the bill.');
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
          SnackBar(content: Text('Saved "$title" to Saved Bills!')),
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
          SnackBar(content: Text('Updated "$title" in Saved Bills!')),
        );
      }
    } catch (e) {
      _showError('Could not save bill: $e');
    } finally {
      if (mounted) setState(() => _isSavingBill = false);
    }
  }

  void _showInviteDialog(LiveBillSession session) {
    final String shareText =
        'Join our live bill "${session.title}" on QuidSplit!\nTable Code: ${session.code}';

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Table Code: ${session.code}',
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.w900, color: _darkColor),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Friends can enter this code in QuidSplit to tap their own items live.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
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
                label: const Text(
                  'Share Table Code',
                  style: TextStyle(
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
                  'Copy Code',
                  style: TextStyle(
                    color: _darkColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: session.code));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Table code copied!')),
                  );
                },
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showHostPaymentQrDialog(LiveBillSession session) {
    final String shareText = _buildFullSettlementShareText(session);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Settlement & Pay ${session.hostName}',
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.w900, color: _darkColor),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (session.hostPaymentLink.isNotEmpty) ...[
                const Text(
                  'Scan QR code to open payment link',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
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
              _buildHostBankDetailsBox(session),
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
                      'Paid vs. Share Summary',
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
                              'Paid ${_formatAmount(session, paid)} • Share ${_formatAmount(session, share)}',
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
                  label: const Text(
                    'Share Settlement & Details',
                    style: TextStyle(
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
                    'Copy Settlement Text',
                    style: TextStyle(
                      color: _darkColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: shareText));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Settlement copied!')),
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
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<String?> _pickPayerDialog(LiveBillSession session) async {
    String selectedPayer = session.people.contains(widget.myName)
        ? widget.myName
        : session.hostName;
    final TextEditingController customController = TextEditingController();

    return showDialog<String>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('Who Paid This Receipt?'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Select who paid for this round / receipt so settlements calculate automatically:',
                style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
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
                decoration: const InputDecoration(
                  labelText: 'Or type another name',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                onChanged: (_) => setDialogState(() {}),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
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
              child: const Text(
                'Continue',
                style: TextStyle(color: Colors.white),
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
        _showError(
          'Could not read items clearly. Try better lighting or add items manually.',
        );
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
            content: Text(
              'Added ${newItems.length} item(s) paid by $payer!',
            ),
          ),
        );
      }
    } catch (e) {
      _showError('Error scanning receipt: $e');
    } finally {
      if (mounted) setState(() => _isScanning = false);
    }
  }

  void _showAddReceiptSheet(LiveBillSession session) {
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
              const Text(
                'Add Receipt',
                style: TextStyle(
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
                title: const Text(
                  'Take a Photo',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text('Scan a pub round or restaurant bill'),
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
                title: const Text(
                  'Choose from Gallery',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text('Pick an existing receipt photo'),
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
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 18,
                      color: Color(0xFF64748B),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Tip: Always double-check scanned items against the receipt total — folds, glare, or faint print can occasionally misread a digit. Tap any item to edit.',
                        style: TextStyle(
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
          title: Text(existingItem == null ? 'Add Round / Item' : 'Edit Item'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: nameController,
                  autofocus: true,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Item / Round (e.g., 3 Pints, Duck)',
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
                    labelText: 'Price ($symbol) — use minus for discount',
                    prefixText: '$symbol ',
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Paid by:',
                  style: TextStyle(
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
                    _showError('Error deleting item: $e');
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
                          receiptLabel: 'Round / Receipt ${session.receiptCount}',
                          paidBy: selectedPayer,
                        );
                  await _liveBillService.addOrUpdateItem(
                    code: session.code,
                    item: item,
                  );
                } catch (e) {
                  _showError('Error saving item: $e');
                }
              },
              child: Text(
                existingItem == null ? 'Add' : 'Save',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCustomTipDialog(LiveBillSession session) {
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
        title: const Text('Custom Service Charge / Tip'),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: 'Amount ($symbol)',
            prefixText: '$symbol ',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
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
                _showError('Error updating tip: $e');
              }
            },
            child: const Text('Apply', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showTransferDetailDialog(
    LiveBillSession session,
    LiveBillTransfer transfer,
  ) {
    final String shareText = _buildFullSettlementShareText(
      session,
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
                      'Breakdown for ${transfer.from}',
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
                          const Text(
                            'Tip / Service Charge',
                            style: TextStyle(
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
                          const Text(
                            'Already paid out of pocket',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF64748B),
                            ),
                          ),
                          Text(
                            '-${_formatAmount(session, paidOutOfPocket)}',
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
                const Text(
                  'Scan QR to pay online',
                  style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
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
                  label: const Text(
                    'Share Settlement & Breakdown',
                    style: TextStyle(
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
                    'Copy Text',
                    style: TextStyle(
                      color: _darkColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: shareText));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Settlement copied!')),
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
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _confirmCloseSession(LiveBillSession session) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Close Live Table?'),
        content: const Text(
          'Closing locks the bill so no one can change items anymore. Everyone can still view final settlements.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.pop(dialogContext);
              try {
                await _liveBillService.closeSession(session.code);
              } catch (e) {
                _showError('Error closing session: $e');
              }
            },
            child: const Text(
              'Close Session',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipChip(LiveBillSession session, String label, double percent) {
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
          _showError('Error updating tip: $e');
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final String? currentUid = FirebaseAuth.instance.currentUser?.uid;

    return StreamBuilder<LiveBillSession?>(
      stream: _liveBillService.watchSession(widget.sessionCode),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            backgroundColor: _bgColor,
            appBar: AppBar(
              title: const Text(
                'Live Table Split',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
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
              title: const Text(
                'Live Table Split',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
              backgroundColor: const Color(0xFFF59E0B),
              iconTheme: const IconThemeData(color: Colors.white),
            ),
            body: const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'This live table session could not be found or has expired.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Color(0xFF64748B)),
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
                  tooltip: 'Close Live Session',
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
                                            ? 'Session Closed'
                                            : 'Live Sync Active • You are ${widget.myName}',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w800,
                                          color: _darkColor,
                                        ),
                                      ),
                                      Text(
                                        isHost
                                            ? 'Host mode • Scan receipts, add rounds, edit items & tick settlements'
                                            : 'Guest mode • Tap your items or add a round you paid for',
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
                                            const Text(
                                              'Share this code with others to join:',
                                              style: TextStyle(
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
                                        child: const Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.qr_code_2,
                                              color: Colors.white,
                                              size: 18,
                                            ),
                                            SizedBox(width: 6),
                                            Text(
                                              'Share',
                                              style: TextStyle(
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
                                label: const Text(
                                  'Add Receipt',
                                  style: TextStyle(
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
                                label: const Text(
                                  'Add Item',
                                  style: TextStyle(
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
                                  'Unassigned items: ${_formatAmount(session, session.unassignedTotal)} — tap names below each item.',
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
                            const Text(
                              'Table is open! Add a pub round or scan a receipt whenever you are ready.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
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
                                                  '${item.receiptLabel} • Paid by ${item.paidBy.isNotEmpty ? item.paidBy : session.hostName}',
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
                                              'All',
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
                                                  'Error updating item: $e',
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
                                                        'Error updating item: $e',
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
                                          'Service Charge / Tip',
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
                                        _buildTipChip(session, '0%', 0.0),
                                        _buildTipChip(session, '10%', 10.0),
                                        _buildTipChip(session, '12.5%', 12.5),
                                        ChoiceChip(
                                          label: Text(
                                            session.useCustomTipAmount
                                                ? _formatAmount(
                                                    session,
                                                    session.customTipAmount,
                                                  )
                                                : 'Custom ${_currencySymbol(session)}',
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
                                'Live Settlements',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                  color: _darkColor,
                                ),
                              ),
                              Text(
                                'Total: ${_formatAmount(session, session.grandTotal)}',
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
                              child: const Padding(
                                padding: EdgeInsets.all(16),
                                child: Text(
                                  'All square! Assign items above to see who owes whom.',
                                  style: TextStyle(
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
                                    '${transfer.from} owes ${transfer.to}',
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
                                        ? 'Settled • Tap for details'
                                        : 'Tap for breakdown, QR & share',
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
                                                'Error updating settlement: $e',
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
                                      'Paid vs. Share Breakdown',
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
                                              'Paid ${_formatAmount(session, paid)} • Share ${_formatAmount(session, share)}',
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
                                          'Show Payment QR, Summary & Share',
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
                                      ? 'Save to Saved Bills'
                                      : 'Update Saved Bill',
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
                  child: const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(color: Colors.white),
                        SizedBox(height: 16),
                        Text(
                          'Scanning receipt...',
                          style: TextStyle(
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