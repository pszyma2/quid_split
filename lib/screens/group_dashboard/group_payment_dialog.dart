import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../l10n/app_localizations.dart';
import '../../services/region_service.dart';

String formatGroupAmount(double amount, String currencyCode) {
  return RegionService.instance.formatAmount(
    amount,
    currencyCodeOverride: currencyCode,
  );
}

String groupCurrencySymbol(String currencyCode) {
  switch (currencyCode.toUpperCase()) {
    case 'PLN':
      return 'zł';
    case 'EUR':
      return '€';
    case 'GBP':
    default:
      return '£';
  }
}

String formatGroupBlikPhone(String phone) {
  final clean = phone.replaceAll(RegExp(r'[^0-9]'), '');
  if (clean.length != 9) return phone;
  return '${clean.substring(0, 3)} ${clean.substring(3, 6)} ${clean.substring(6, 9)}';
}

String formatGroupNrb(String nrb) {
  final clean = nrb.replaceAll(RegExp(r'[^0-9]'), '');
  if (clean.length != 26) return nrb;
  return '${clean.substring(0, 2)} ${clean.substring(2, 6)} ${clean.substring(6, 10)} ${clean.substring(10, 14)} ${clean.substring(14, 18)} ${clean.substring(18, 22)} ${clean.substring(22, 26)}';
}

String buildGroupQrLink(String baseLink, double amount, String currencyCode) {
  final cleanLink = baseLink.endsWith('/')
      ? baseLink.substring(0, baseLink.length - 1)
      : baseLink;
  final lower = cleanLink.toLowerCase();
  final formattedAmount = amount.toStringAsFixed(2);
  final upperCurrency = currencyCode.toUpperCase();

  if (lower.contains('monzo.me') && upperCurrency == 'GBP') {
    return '$cleanLink/$formattedAmount';
  }
  if (lower.contains('paypal.me')) {
    return '$cleanLink/$formattedAmount$upperCurrency';
  }
  return cleanLink;
}

String buildGroupEpcQrPayload({
  required String iban,
  required String holderName,
  required double amount,
}) {
  final cleanIban = iban.replaceAll(RegExp(r'\s+'), '').toUpperCase();
  return [
    'BCD',
    '002',
    '1',
    'SCT',
    '',
    holderName,
    cleanIban,
    'EUR${amount.toStringAsFixed(2)}',
    '',
    '',
    'QuidSplit Group Settlement',
  ].join('\n');
}

Future<void> showGroupPaymentDetailsDialog({
  required BuildContext context,
  required FirebaseFirestore firestore,
  required String creditorId,
  required String creditorName,
  required double amount,
  required String currencyCode,
  required Color primaryColor,
}) async {
  final l10n = AppLocalizations.of(context)!;
  try {
    final doc = await firestore.collection('users').doc(creditorId).get();

    if (!context.mounted) return;

    if (!doc.exists) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.groupUserNoAccount)),
      );
      return;
    }

    final data = doc.data() as Map<String, dynamic>;
    final String realName =
        (data['displayName'] ?? data['name'] ?? creditorName).toString();
    final String sortCode = (data['sortCode'] ?? '').toString().trim();
    final String accountNumber =
        (data['accountNumber'] ?? '').toString().trim();
    final String blikPhone = (data['blikPhone'] ?? '').toString().trim();
    final String plAccountNumber =
        (data['plAccountNumber'] ?? '').toString().trim();
    final String iban = (data['iban'] ?? '').toString().trim();
    final String ibanName = (data['ibanName'] ?? '').toString().trim();
    final String paymentLink = (data['paymentLink'] ?? '').toString().trim();

    final bool hasUk = sortCode.isNotEmpty || accountNumber.isNotEmpty;
    final bool hasBlik = blikPhone.isNotEmpty;
    final bool hasPlAcc = plAccountNumber.isNotEmpty;
    final bool hasIban = iban.isNotEmpty;
    final bool isEur = currencyCode.toUpperCase() == 'EUR';

    if (!hasUk && !hasBlik && !hasPlAcc && !hasIban && paymentLink.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.groupNoBankDetails(realName))),
      );
      return;
    }

    final String cleanSortCode = sortCode.replaceAll(RegExp(r'[^0-9]'), '');
    final String displaySortCode = cleanSortCode.length >= 6
        ? '${cleanSortCode.substring(0, 2)}-${cleanSortCode.substring(2, 4)}-${cleanSortCode.substring(4, 6)}'
        : sortCode;
    final String cleanPlAccountNumber =
        plAccountNumber.replaceAll(RegExp(r'[^0-9]'), '');
    final String resolvedPaymentLink = paymentLink.isNotEmpty
        ? buildGroupQrLink(paymentLink, amount, currencyCode)
        : '';

    final String formattedMoney = formatGroupAmount(amount, currencyCode);

    final StringBuffer shareBuf = StringBuffer();
    shareBuf.writeln(l10n.groupShareSettlementHeader(formattedMoney, realName));
    if (resolvedPaymentLink.isNotEmpty) {
      shareBuf.writeln(l10n.groupSharePayOnline(resolvedPaymentLink));
    }
    if (hasBlik) {
      shareBuf.writeln(l10n.groupShareBlik(formatGroupBlikPhone(blikPhone)));
    }
    if (hasPlAcc) {
      shareBuf.writeln(l10n.groupShareNrb(formatGroupNrb(plAccountNumber)));
    }
    if (hasIban) {
      if (ibanName.isNotEmpty) {
        shareBuf.writeln(l10n.groupShareRecipient(ibanName));
      }
      shareBuf.writeln(l10n.groupShareIban(iban));
    }
    if (hasUk) {
      if (displaySortCode.isNotEmpty) {
        shareBuf.writeln(l10n.groupShareSortCode(displaySortCode));
      }
      if (accountNumber.isNotEmpty) {
        shareBuf.writeln(l10n.groupShareAccount(accountNumber));
      }
    }
    final String shareMessage = shareBuf.toString().trim();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          l10n.groupPayUser(realName),
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontWeight: FontWeight.w900,
            color: Color(0xFF0F172A),
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                formattedMoney,
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF10B981),
                ),
              ),
              const SizedBox(height: 16),
              if (resolvedPaymentLink.isNotEmpty) ...[
                SizedBox(
                  width: 180,
                  height: 180,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: QrImageView(
                      data: resolvedPaymentLink,
                      eyeStyle: const QrEyeStyle(
                        eyeShape: QrEyeShape.square,
                        color: Color(0xFF0F172A),
                      ),
                      dataModuleStyle: const QrDataModuleStyle(
                        dataModuleShape: QrDataModuleShape.square,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              if (hasBlik) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: primaryColor.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: primaryColor.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        l10n.groupBlikHeading,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: primaryColor,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        formatGroupBlikPhone(blikPhone),
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.2,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        alignment: WrapAlignment.center,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () {
                              Clipboard.setData(ClipboardData(text: blikPhone));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(l10n.groupBlikPhoneCopied),
                                ),
                              );
                            },
                            icon: const Icon(Icons.copy, size: 15),
                            label: Text(l10n.transferCopyPhone),
                          ),
                          OutlinedButton.icon(
                            onPressed: () {
                              final cleanAmt = amount
                                  .toStringAsFixed(2)
                                  .replaceAll('.', ',');
                              Clipboard.setData(ClipboardData(text: cleanAmt));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(l10n.transferAmountCopied),
                                ),
                              );
                            },
                            icon: const Icon(Icons.copy, size: 15),
                            label: Text(l10n.transferCopyAmount),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
              if (hasPlAcc) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.bankSummaryNrb,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF64748B),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              formatGroupNrb(plAccountNumber),
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w900,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.copy,
                          size: 20,
                          color: Color(0xFF64748B),
                        ),
                        onPressed: () {
                          Clipboard.setData(
                            ClipboardData(
                              text: cleanPlAccountNumber.isNotEmpty
                                  ? cleanPlAccountNumber
                                  : plAccountNumber,
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.groupNrbCopied)),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
              if (hasIban) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    children: [
                      if (paymentLink.isEmpty && isEur) ...[
                        Text(
                          l10n.groupSepaEpcQrCode,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: 170,
                          height: 170,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: QrImageView(
                              data: buildGroupEpcQrPayload(
                                iban: iban,
                                holderName:
                                    ibanName.isNotEmpty ? ibanName : realName,
                                amount: amount,
                              ),
                              eyeStyle: const QrEyeStyle(
                                eyeShape: QrEyeShape.square,
                                color: Color(0xFF0F172A),
                              ),
                              dataModuleStyle: const QrDataModuleStyle(
                                dataModuleShape: QrDataModuleShape.square,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.bankSummaryIban,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  iban,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w900,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.copy,
                              size: 20,
                              color: Color(0xFF64748B),
                            ),
                            onPressed: () {
                              Clipboard.setData(ClipboardData(text: iban));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(l10n.groupIbanCopied)),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
              if (hasUk)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.bankSummarySortCode,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                displaySortCode,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.5,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                            ],
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.copy,
                              size: 20,
                              color: Color(0xFF64748B),
                            ),
                            tooltip: l10n.groupCopySortCode,
                            onPressed: () {
                              Clipboard.setData(
                                ClipboardData(text: cleanSortCode),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(l10n.groupSortCodeCopied),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                      const Divider(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.bankSummaryAccountNumber,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                accountNumber,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.5,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                            ],
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.copy,
                              size: 20,
                              color: Color(0xFF64748B),
                            ),
                            tooltip: l10n.groupCopyAccountNumber,
                            onPressed: () {
                              Clipboard.setData(
                                ClipboardData(text: accountNumber),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(l10n.groupAccountNumberCopied),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: const BorderSide(color: Color(0xFF0F172A)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(
                    Icons.share,
                    color: Color(0xFF0F172A),
                    size: 20,
                  ),
                  label: Text(
                    l10n.groupCopyForWhatsapp,
                    style: const TextStyle(
                      color: Color(0xFF0F172A),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: shareMessage));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.groupPaymentMessageCopied)),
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
  } catch (e) {
    debugPrint('Payment details error: $e');
  }
}