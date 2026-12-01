import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../l10n/app_localizations.dart';
import '../services/region_service.dart';

class FriendTransferScreen extends StatefulWidget {
  final String? currentUserId;

  const FriendTransferScreen({
    super.key,
    this.currentUserId,
  });

  @override
  State<FriendTransferScreen> createState() => _FriendTransferScreenState();
}

class _FriendTransferScreenState extends State<FriendTransferScreen> {
  final TextEditingController _amountController = TextEditingController();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final Color _primaryColor = const Color(0xFF8B5CF6);

  bool _initialized = false;
  bool _isInitialLoading = true;
  bool _isLoading = false;
  bool _hasGeneratedResult = false;
  String? _errorMessage;
  String? _generatedQrPayload;
  String? _generatedAmountText;
  double? _generatedAmountValue;
  String? _generatedCurrencyCode;
  bool _isEpcQr = false;

  String _savedPaymentLink = '';
  String _savedProvider = '';
  String _savedBlikPhone = '';
  String _savedPlAccountNumber = '';
  String _savedIban = '';
  String _savedIbanName = '';
  String _savedDisplayName = '';

  String? get _resolvedUserId {
    final authUid = FirebaseAuth.instance.currentUser?.uid;
    if (authUid != null && authUid.isNotEmpty) return authUid;
    if (widget.currentUserId != null && widget.currentUserId != 'mock_user_id') {
      return widget.currentUserId;
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    RegionService.instance.addListener(_onRegionChanged);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      _loadUserTransferData();
    }
  }

  void _onRegionChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _loadUserTransferData() async {
    final l10n = AppLocalizations.of(context)!;
    final uid = _resolvedUserId;
    if (uid == null) {
      if (mounted) {
        setState(() {
          _errorMessage = l10n.transferSessionRestart;
          _isInitialLoading = false;
        });
      }
      return;
    }

    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        final data = doc.data() ?? {};
        final link = (data['paymentLink'] ?? '').toString().trim();
        final provider = (data['paymentProvider'] ?? '').toString().trim();
        final blik = (data['blikPhone'] ?? '').toString().trim();
        final plAcc = (data['plAccountNumber'] ?? '').toString().trim();
        final iban = (data['iban'] ?? '').toString().trim();
        final ibanName = (data['ibanName'] ?? '').toString().trim();
        final displayName = (data['displayName'] ?? '').toString().trim();

        if (mounted) {
          setState(() {
            _savedPaymentLink = link;
            _savedProvider = provider;
            _savedBlikPhone = blik;
            _savedPlAccountNumber = plAcc;
            _savedIban = iban;
            _savedIbanName = ibanName;
            _savedDisplayName = displayName;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = l10n.transferDbError(e.toString());
        });
      }
    } finally {
      if (mounted) {
        setState(() => _isInitialLoading = false);
      }
    }
  }

  String _formatBlikPhone(String phone) {
    final clean = phone.replaceAll(RegExp(r'[^0-9]'), '');
    if (clean.length != 9) return phone;
    return '${clean.substring(0, 3)} ${clean.substring(3, 6)} ${clean.substring(6, 9)}';
  }

  String _formatNrb(String nrb) {
    final clean = nrb.replaceAll(RegExp(r'[^0-9]'), '');
    if (clean.length != 26) return nrb;
    return '${clean.substring(0, 2)} ${clean.substring(2, 6)} ${clean.substring(6, 10)} ${clean.substring(10, 14)} ${clean.substring(14, 18)} ${clean.substring(18, 22)} ${clean.substring(22, 26)}';
  }

  String _buildQrLink(String baseLink, double amount, String currencyCode) {
    final cleanLink = baseLink.endsWith('/')
        ? baseLink.substring(0, baseLink.length - 1)
        : baseLink;
    final lower = cleanLink.toLowerCase();
    final formattedAmount = amount.toStringAsFixed(2);

    if (lower.contains('monzo.me')) {
      return '$cleanLink/$formattedAmount';
    }
    if (lower.contains('paypal.me')) {
      return '$cleanLink/$formattedAmount${currencyCode.toUpperCase()}';
    }
    return cleanLink;
  }

  String _buildEpcQrPayload(double amount) {
    final cleanIban = _savedIban.replaceAll(RegExp(r'\s+'), '').toUpperCase();
    final holder = _savedIbanName.isNotEmpty
        ? _savedIbanName
        : (_savedDisplayName.isNotEmpty ? _savedDisplayName : 'QuidSplit User');
    return [
      'BCD',
      '002',
      '1',
      'SCT',
      '',
      holder,
      cleanIban,
      'EUR${amount.toStringAsFixed(2)}',
      '',
      '',
      'QuidSplit Transfer',
    ].join('\n');
  }

  void _copyFormattedAmount(AppLocalizations l10n) {
    final cleanAmt = _generatedAmountValue != null
        ? _generatedAmountValue!.toStringAsFixed(2).replaceAll('.', ',')
        : (_generatedAmountText ?? '');
    Clipboard.setData(ClipboardData(text: cleanAmt));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.transferAmountCopied)),
    );
  }

  Future<void> _validateAndGenerate() async {
    final l10n = AppLocalizations.of(context)!;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _hasGeneratedResult = false;
      _generatedQrPayload = null;
      _generatedAmountText = null;
      _generatedAmountValue = null;
      _generatedCurrencyCode = null;
      _isEpcQr = false;
    });

    final uid = _resolvedUserId;
    if (uid == null) {
      setState(() {
        _errorMessage = l10n.transferSessionNotFound;
        _isLoading = false;
      });
      return;
    }

    final region = RegionService.instance.region;
    final currencyCode = RegionService.instance.currencyCode;
    final bool useEpcForEu = region == AppRegion.eu && _savedIban.isNotEmpty;
    final bool hasBlikForPl =
        region == AppRegion.pl && _savedBlikPhone.isNotEmpty;
    final bool hasNrbForPl =
        region == AppRegion.pl && _savedPlAccountNumber.isNotEmpty;

    if (_savedPaymentLink.isEmpty &&
        !useEpcForEu &&
        !hasBlikForPl &&
        !hasNrbForPl) {
      setState(() {
        _errorMessage = l10n.transferNoPaymentDetails;
        _isLoading = false;
      });
      return;
    }

    final amountText = _amountController.text.trim().replaceAll(',', '.');
    if (amountText.isEmpty) {
      setState(() {
        _errorMessage = l10n.transferEnterAmount;
        _isLoading = false;
      });
      return;
    }

    final amount = double.tryParse(amountText);
    if (amount == null || amount <= 0) {
      setState(() {
        _errorMessage = l10n.transferEnterValidAmount;
        _isLoading = false;
      });
      return;
    }

    try {
      final String? qrPayload;
      final String historyLink;
      final bool isEpc;
      final String providerLabel;

      if (useEpcForEu && _savedPaymentLink.isEmpty) {
        qrPayload = _buildEpcQrPayload(amount);
        historyLink = qrPayload;
        isEpc = true;
        providerLabel = 'SEPA EPC QR';
      } else if (_savedPaymentLink.isNotEmpty) {
        qrPayload = _buildQrLink(_savedPaymentLink, amount, currencyCode);
        historyLink = qrPayload;
        isEpc = false;
        providerLabel =
            _savedProvider.isNotEmpty ? _savedProvider : 'Payment Link';
      } else if (hasBlikForPl) {
        qrPayload = null;
        historyLink = _savedBlikPhone;
        isEpc = false;
        providerLabel = 'BLIK';
      } else {
        qrPayload = null;
        historyLink = _savedPlAccountNumber;
        isEpc = false;
        providerLabel = 'NRB';
      }

      await _firestore
          .collection('users')
          .doc(uid)
          .collection('friend_transfers')
          .add({
        'amount': amount,
        'currency': currencyCode,
        'provider': providerLabel,
        'link': historyLink,
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;
      setState(() {
        _hasGeneratedResult = true;
        _generatedQrPayload = qrPayload;
        _generatedAmountValue = amount;
        _generatedAmountText = RegionService.instance.formatAmount(
          amount,
          currencyCodeOverride: currencyCode,
        );
        _generatedCurrencyCode = currencyCode;
        _isEpcQr = isEpc;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = l10n.transferDbError(e.toString());
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    RegionService.instance.removeListener(_onRegionChanged);
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final region = RegionService.instance.region;
    final symbol = RegionService.instance.currencySymbol;
    final hasBlik = region == AppRegion.pl && _savedBlikPhone.isNotEmpty;
    final hasPlAcc =
        region == AppRegion.pl && _savedPlAccountNumber.isNotEmpty;

    String activeLabel = l10n.transferNoDetailsSet;
    if (_savedPaymentLink.isNotEmpty) {
      activeLabel = _savedProvider.isNotEmpty
          ? l10n.transferActiveLinkProvider(_savedProvider)
          : l10n.transferActivePaymentLink;
    } else if (region == AppRegion.eu && _savedIban.isNotEmpty) {
      activeLabel = l10n.transferActiveSepaIban;
    } else if (hasBlik) {
      activeLabel = l10n.transferActiveBlik(_formatBlikPhone(_savedBlikPhone));
    } else if (hasPlAcc) {
      activeLabel = l10n.bankNrbLabel;
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(
          l10n.transferTitle(region.code),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: _primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 10, 12, 10),
            child: TextButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TransferHistoryScreen(
                      userId: _resolvedUserId ?? '',
                    ),
                  ),
                );
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.18),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon: const Icon(Icons.history_rounded, size: 18),
              label: Text(
                l10n.transferHistoryButton,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
      body: _isInitialLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.transferHeading,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.transferSubheading,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF64748B),
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: _primaryColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _primaryColor.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              activeLabel,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            l10n.transferUnlimited,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: _primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    if (!_hasGeneratedResult) ...[
                      TextField(
                        controller: _amountController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: l10n.transferAmountLabel(symbol),
                          hintText: '25.00',
                          prefixText: '$symbol ',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(
                              color: _primaryColor,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      if (_errorMessage != null)
                        Container(
                          padding: const EdgeInsets.all(16),
                          margin: const EdgeInsets.only(bottom: 24),
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.red.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.error_outline,
                                color: Colors.red,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  _errorMessage!,
                                  style: const TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ElevatedButton(
                        onPressed: _isLoading ? null : _validateAndGenerate,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryColor,
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 4,
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                l10n.transferGenerateQrButton,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ] else ...[
                      Container(
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: _primaryColor.withValues(alpha: 0.15),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            if (_generatedQrPayload != null) ...[
                              Text(
                                _isEpcQr
                                    ? l10n.transferScanSepaQr
                                    : l10n.transferScanCamera,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                              const SizedBox(height: 8),
                            ],
                            Text(
                              _generatedAmountText ?? '',
                              style: const TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.w900,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            if (_generatedQrPayload != null) ...[
                              const SizedBox(height: 20),
                              QrImageView(
                                data: _generatedQrPayload!,
                                version: QrVersions.auto,
                                size: 240.0,
                                backgroundColor: Colors.white,
                                eyeStyle: const QrEyeStyle(
                                  eyeShape: QrEyeShape.square,
                                  color: Color(0xFF0F172A),
                                ),
                                dataModuleStyle: const QrDataModuleStyle(
                                  dataModuleShape: QrDataModuleShape.square,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                            ],
                            if (hasBlik) ...[
                              const SizedBox(height: 20),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF8FAFC),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: Colors.grey.shade300),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      l10n.transferBlikPhoneTitle,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF64748B),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _formatBlikPhone(_savedBlikPhone),
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w900,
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
                                            Clipboard.setData(
                                              ClipboardData(text: _savedBlikPhone),
                                            );
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  l10n.transferBlikCopied,
                                                ),
                                              ),
                                            );
                                          },
                                          icon: const Icon(Icons.copy, size: 15),
                                          label: Text(l10n.transferCopyPhone),
                                        ),
                                        OutlinedButton.icon(
                                          onPressed: () =>
                                              _copyFormattedAmount(l10n),
                                          icon: const Icon(Icons.copy, size: 15),
                                          label: Text(l10n.transferCopyAmount),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            if (hasPlAcc) ...[
                              const SizedBox(height: 14),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF8FAFC),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: Colors.grey.shade300),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      l10n.bankSummaryNrb,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF64748B),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      _formatNrb(_savedPlAccountNumber),
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w900,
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
                                            Clipboard.setData(
                                              ClipboardData(
                                                text: _savedPlAccountNumber,
                                              ),
                                            );
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  '${l10n.bankNrbLabel} ✓',
                                                ),
                                              ),
                                            );
                                          },
                                          icon: const Icon(Icons.copy, size: 15),
                                          label: Text(l10n.liveCopyText),
                                        ),
                                        if (!hasBlik)
                                          OutlinedButton.icon(
                                            onPressed: () =>
                                                _copyFormattedAmount(l10n),
                                            icon: const Icon(Icons.copy, size: 15),
                                            label: Text(l10n.transferCopyAmount),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            const SizedBox(height: 20),
                            Text(
                              l10n.transferZeroCommission,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Colors.green,
                              ),
                            ),
                            if (_generatedCurrencyCode != null) ...[
                              const SizedBox(height: 4),
                              Text(
                                l10n.transferCurrencyLabel(
                                  _generatedCurrencyCode!,
                                ),
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      OutlinedButton(
                        onPressed: () {
                          setState(() {
                            _hasGeneratedResult = false;
                            _generatedQrPayload = null;
                            _generatedAmountText = null;
                            _generatedAmountValue = null;
                            _generatedCurrencyCode = null;
                            _isEpcQr = false;
                            _amountController.clear();
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: BorderSide(color: _primaryColor, width: 2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          l10n.transferDoneReset,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: _primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
    );
  }
}

class TransferHistoryScreen extends StatelessWidget {
  final String userId;

  const TransferHistoryScreen({
    super.key,
    required this.userId,
  });

  static const Color _primaryColor = Color(0xFF8B5CF6);
  static const Color _darkColor = Color(0xFF0F172A);

  String _formatDate(dynamic raw, String locale) {
    final DateTime dt = raw is Timestamp ? raw.toDate() : DateTime.now();
    return DateFormat('dd MMM yyyy, HH:mm', locale).format(dt);
  }

  void _confirmDelete(BuildContext context, DocumentReference docRef) {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.transferDeleteDialogTitle),
        content: Text(l10n.transferDeleteDialogContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.commonCancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.pop(dialogContext);
              await docRef.delete();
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final String locale = Localizations.localeOf(context).languageCode;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: _primaryColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          l10n.transferHistoryTitle,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: userId.isEmpty
          ? Center(child: Text(l10n.transferHistoryLoginRequired))
          : StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .doc(userId)
                  .collection('friend_transfers')
                  .orderBy('createdAt', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text(l10n.transferHistoryLoadError));
                }
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: _primaryColor),
                  );
                }

                final docs = snapshot.data?.docs ?? [];
                if (docs.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.qr_code_2_rounded,
                          size: 64,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l10n.transferHistoryEmpty,
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final doc = docs[index];
                    final raw = doc.data();
                    final Map<String, dynamic> data =
                        raw is Map<String, dynamic> ? raw : {};
                    final double amount =
                        (data['amount'] as num?)?.toDouble() ?? 0.0;
                    final String currency =
                        (data['currency'] ?? RegionService.instance.currencyCode)
                            .toString();
                    final String provider =
                        (data['provider'] ?? '').toString().trim();
                    final String title = provider.isNotEmpty
                        ? l10n.historyProviderQrTransfer(provider)
                        : l10n.historyDirectQrTransfer;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      elevation: 0,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(color: Colors.grey.shade200),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        leading: CircleAvatar(
                          backgroundColor: _primaryColor.withValues(alpha: 0.12),
                          child: const Icon(
                            Icons.qr_code_2_rounded,
                            color: _primaryColor,
                          ),
                        ),
                        title: Text(
                          title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                            color: _darkColor,
                          ),
                        ),
                        subtitle: Text(
                          _formatDate(data['createdAt'], locale),
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF64748B),
                          ),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              RegionService.instance.formatAmount(
                                amount,
                                currencyCodeOverride: currency,
                              ),
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                color: _darkColor,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.redAccent,
                              ),
                              tooltip: l10n.transferDeleteTooltip,
                              onPressed: () =>
                                  _confirmDelete(context, doc.reference),
                            ),
                          ],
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