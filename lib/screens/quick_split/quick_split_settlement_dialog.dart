import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../../l10n/app_localizations.dart';
import '../../models/quick_split_bill.dart';
import '../../services/region_service.dart';

class QuickSplitPaymentProfile {
  final String myName;
  final String sortCode;
  final String accountNumber;
  final String blikPhone;
  final String plAccountNumber;
  final String iban;
  final String ibanName;
  final String paymentLink;

  const QuickSplitPaymentProfile({
    required this.myName,
    required this.sortCode,
    required this.accountNumber,
    required this.blikPhone,
    required this.plAccountNumber,
    required this.iban,
    required this.ibanName,
    required this.paymentLink,
  });
}

String _formatBlikPhone(String phone) {
  final clean = phone.replaceAll(RegExp(r'[^0-9]'), '');
  if (clean.length != 9) return phone;
  return '${clean.substring(0, 3)} ${clean.substring(3, 6)} ${clean.substring(6, 9)}';
}

String _buildEpcQrPayload({
  required QuickSplitPaymentProfile profile,
  required String? currentBillTitle,
  required double amount,
}) {
  final cleanIban = profile.iban.replaceAll(RegExp(r'\s+'), '').toUpperCase();
  final holder =
      profile.ibanName.trim().isNotEmpty ? profile.ibanName.trim() : profile.myName;
  final amountLine = amount > 0 ? 'EUR${amount.toStringAsFixed(2)}' : '';
  final String ref =
      currentBillTitle != null && currentBillTitle.isNotEmpty
          ? 'QuidSplit $currentBillTitle'
          : 'QuidSplit';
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

String _buildShareBreakdownForPerson({
  required String person,
  required double grandTotal,
  required double tip,
  required List<BillItem> items,
  required String? currentBillTitle,
  required QuickSplitPaymentProfile profile,
  required RegionService regionService,
  required AppLocalizations l10n,
}) {
  final StringBuffer sb = StringBuffer();

  final String heading =
      currentBillTitle != null && currentBillTitle.isNotEmpty
          ? l10n.quickSplitShareHeadingNamed(currentBillTitle, person)
          : l10n.quickSplitShareHeadingDefault(person);

  sb.writeln(heading);
  for (final item in items) {
    if (item.assignedTo.contains(person)) {
      final double share = item.price / item.assignedTo.length;
      final String splitNote = item.assignedTo.length > 1
          ? l10n.quickSplitSplitWays(item.assignedTo.length)
          : '';
      sb.writeln('- ${item.name}$splitNote: ${regionService.formatAmount(share)}');
    }
  }
  if (tip > 0) {
    sb.writeln(l10n.quickSplitShareTipLine(regionService.formatAmount(tip)));
  }
  sb.writeln(
    l10n.quickSplitTotalToPay(
      profile.myName,
      regionService.formatAmount(grandTotal),
    ),
  );

  if (profile.paymentLink.isNotEmpty) {
    sb.writeln('\n${l10n.groupSharePayOnline(profile.paymentLink)}');
  }

  if (regionService.region == AppRegion.pl) {
    if (profile.blikPhone.isNotEmpty) {
      sb.writeln(l10n.groupShareBlik(_formatBlikPhone(profile.blikPhone)));
    }
    if (profile.plAccountNumber.isNotEmpty) {
      sb.writeln(l10n.groupShareNrb(profile.plAccountNumber));
    }
  } else if (regionService.region == AppRegion.eu) {
    if (profile.iban.isNotEmpty) {
      if (profile.ibanName.isNotEmpty) {
        sb.writeln(l10n.groupShareRecipient(profile.ibanName));
      }
      sb.writeln(l10n.groupShareIban(profile.iban));
    }
  } else if (profile.sortCode.isNotEmpty || profile.accountNumber.isNotEmpty) {
    final cleanSort = profile.sortCode.replaceAll(RegExp(r'[^0-9]'), '');
    final displaySort = cleanSort.length >= 6
        ? '${cleanSort.substring(0, 2)}-${cleanSort.substring(2, 4)}-${cleanSort.substring(4, 6)}'
        : profile.sortCode;
    if (displaySort.isNotEmpty) {
      sb.writeln(l10n.groupShareSortCode(displaySort));
    }
    if (profile.accountNumber.isNotEmpty) {
      sb.writeln(l10n.groupShareAccount(profile.accountNumber));
    }
  }

  return sb.toString().trim();
}

Widget _buildRegionPaymentDetailsBox({
  required BuildContext context,
  required AppLocalizations l10n,
  required double amount,
  required String? currentBillTitle,
  required QuickSplitPaymentProfile profile,
  required RegionService regionService,
  required Color primaryColor,
  required Color darkColor,
  required Color bgColor,
}) {
  final AppRegion region = regionService.region;

  if (region == AppRegion.pl) {
    final bool hasBlik = profile.blikPhone.isNotEmpty;
    final bool hasPlAcc = profile.plAccountNumber.isNotEmpty;
    if (!hasBlik && !hasPlAcc) return const SizedBox.shrink();

    return Column(
      children: [
        if (hasBlik) ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: primaryColor.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: primaryColor.withValues(alpha: 0.35)),
            ),
            child: Column(
              children: [
                Text(
                  l10n.transferBlikPhoneTitle,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: primaryColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatBlikPhone(profile.blikPhone),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: darkColor,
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
                          ClipboardData(text: profile.blikPhone),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(l10n.transferBlikCopied)),
                        );
                      },
                      icon: const Icon(Icons.copy, size: 15),
                      label: Text(l10n.transferCopyPhone),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: darkColor,
                        side: BorderSide(color: darkColor),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                      ),
                    ),
                    if (amount > 0)
                      OutlinedButton.icon(
                        onPressed: () {
                          final formatted =
                              amount.toStringAsFixed(2).replaceAll('.', ',');
                          Clipboard.setData(ClipboardData(text: formatted));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.transferAmountCopied)),
                          );
                        },
                        icon: const Icon(Icons.copy, size: 15),
                        label: Text(l10n.transferCopyAmount),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: darkColor,
                          side: BorderSide(color: darkColor),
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
          if (hasBlik) const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Text(
              l10n.groupShareNrb(profile.plAccountNumber),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: darkColor,
              ),
            ),
          ),
        ],
      ],
    );
  }

  if (region == AppRegion.eu) {
    if (profile.iban.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          if (profile.paymentLink.isEmpty) ...[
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
                    profile: profile,
                    currentBillTitle: currentBillTitle,
                    amount: amount,
                  ),
                  eyeStyle: QrEyeStyle(
                    eyeShape: QrEyeShape.square,
                    color: darkColor,
                  ),
                  dataModuleStyle: QrDataModuleStyle(
                    dataModuleShape: QrDataModuleShape.square,
                    color: darkColor,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
          if (profile.ibanName.isNotEmpty)
            Text(
              profile.ibanName,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: darkColor,
              ),
            ),
          Text(
            l10n.groupShareIban(profile.iban),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: darkColor,
            ),
          ),
        ],
      ),
    );
  }

  final bool hasUkBank =
      profile.sortCode.isNotEmpty || profile.accountNumber.isNotEmpty;
  if (!hasUkBank) return const SizedBox.shrink();

  final String cleanSortCode =
      profile.sortCode.replaceAll(RegExp(r'[^0-9]'), '');
  final String displaySortCode = cleanSortCode.length >= 6
      ? '${cleanSortCode.substring(0, 2)}-${cleanSortCode.substring(2, 4)}-${cleanSortCode.substring(4, 6)}'
      : profile.sortCode;

  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Column(
      children: [
        if (displaySortCode.isNotEmpty)
          Text(
            l10n.groupShareSortCode(displaySortCode),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: darkColor,
            ),
          ),
        if (profile.accountNumber.isNotEmpty)
          Text(
            l10n.groupShareAccount(profile.accountNumber),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: darkColor,
            ),
          ),
      ],
    ),
  );
}

void showQuickSplitPersonSettlementDialog({
  required BuildContext context,
  required String person,
  required double amount,
  required double proportionalTip,
  required List<BillItem> items,
  required String? currentBillTitle,
  required QuickSplitPaymentProfile paymentProfile,
  required RegionService regionService,
  required Color primaryColor,
  required Color darkColor,
  required Color bgColor,
}) {
  final l10n = AppLocalizations.of(context)!;
  final String formattedAmount = regionService.formatAmount(amount);
  final String shareMessage = _buildShareBreakdownForPerson(
    person: person,
    grandTotal: amount,
    tip: proportionalTip,
    items: items,
    currentBillTitle: currentBillTitle,
    profile: paymentProfile,
    regionService: regionService,
    l10n: l10n,
  );

  showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(
        l10n.quickSplitPersonShareTitle(person),
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.w900, color: darkColor),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              formattedAmount,
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w900,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...items
                      .where((i) => i.assignedTo.contains(person))
                      .map((item) {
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
                              style: const TextStyle(fontSize: 13),
                            ),
                          ),
                          Text(
                            regionService.formatAmount(share),
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: share < 0 ? primaryColor : darkColor,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  if (proportionalTip > 0) ...[
                    const Divider(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.liveServiceChargeTip,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF64748B),
                          ),
                        ),
                        Text(
                          regionService.formatAmount(proportionalTip),
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            if (paymentProfile.paymentLink.isNotEmpty) ...[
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
                    data: paymentProfile.paymentLink,
                    eyeStyle: QrEyeStyle(
                      eyeShape: QrEyeShape.square,
                      color: darkColor,
                    ),
                    dataModuleStyle: QrDataModuleStyle(
                      dataModuleShape: QrDataModuleShape.square,
                      color: darkColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
            _buildRegionPaymentDetailsBox(
              context: context,
              l10n: l10n,
              amount: amount,
              currentBillTitle: currentBillTitle,
              profile: paymentProfile,
              regionService: regionService,
              primaryColor: primaryColor,
              darkColor: darkColor,
              bgColor: bgColor,
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.share, color: Colors.white, size: 18),
                label: Text(
                  l10n.quickSplitShareBreakdownWhatsapp,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  SharePlus.instance.share(
                    ShareParams(text: shareMessage),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  side: BorderSide(color: darkColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: Icon(Icons.copy, color: darkColor, size: 18),
                label: Text(
                  l10n.liveCopyText,
                  style: TextStyle(
                    color: darkColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: shareMessage));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.quickSplitBreakdownCopied)),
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
          child: Text(
            l10n.commonClose,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    ),
  );
}