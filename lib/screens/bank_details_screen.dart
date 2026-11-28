import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../l10n/app_localizations.dart';
import '../services/region_service.dart';

class BankDetailsScreen extends StatefulWidget {
  const BankDetailsScreen({super.key});

  @override
  State<BankDetailsScreen> createState() => _BankDetailsScreenState();
}

class _BankDetailsScreenState extends State<BankDetailsScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final TextEditingController _sortCodeController = TextEditingController();
  final TextEditingController _accountNumberController = TextEditingController();
  final TextEditingController _blikPhoneController = TextEditingController();
  final TextEditingController _plAccountNumberController = TextEditingController();
  final TextEditingController _ibanController = TextEditingController();
  final TextEditingController _ibanNameController = TextEditingController();
  final TextEditingController _paymentLinkController = TextEditingController();

  String _selectedProvider = 'Revolut';

  bool _isLoading = true;
  bool _isSaving = false;
  bool _isEditing = false;

  String _savedSortCode = '';
  String _savedAccountNumber = '';
  String _savedBlikPhone = '';
  String _savedPlAccountNumber = '';
  String _savedIban = '';
  String _savedIbanName = '';
  String _savedPaymentLink = '';
  String _savedProvider = '';

  AppRegion get _currentRegion => RegionService.instance.region;

  List<String> get _providers {
    if (_currentRegion == AppRegion.uk) {
      return ['Revolut', 'Starling', 'Monzo', 'PayPal'];
    }
    return ['Revolut', 'PayPal'];
  }

  bool get _hasSavedDetailsForCurrentRegion {
    if (_savedPaymentLink.isNotEmpty) return true;
    switch (_currentRegion) {
      case AppRegion.uk:
        return _savedSortCode.isNotEmpty && _savedAccountNumber.isNotEmpty;
      case AppRegion.pl:
        return _savedBlikPhone.isNotEmpty || _savedPlAccountNumber.isNotEmpty;
      case AppRegion.eu:
        return _savedIban.isNotEmpty;
    }
  }

  @override
  void initState() {
    super.initState();
    _loadBankDetails();
  }

  String _detectProvider(String link) {
    final lower = link.toLowerCase();
    if (lower.contains('starling')) return 'Starling';
    if (lower.contains('monzo')) return 'Monzo';
    if (lower.contains('paypal')) return 'PayPal';
    return 'Revolut';
  }

  String _getHintForProvider(String provider) {
    switch (provider) {
      case 'Starling':
        return 'https://settleup.starlingbank.com/yourname';
      case 'Monzo':
        return 'https://monzo.me/yourname';
      case 'PayPal':
        return 'https://paypal.me/yourname';
      case 'Revolut':
      default:
        return 'https://revolut.me/yourname';
    }
  }

  Future<void> _loadBankDetails() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    try {
      final doc = await _firestore.collection('users').doc(user.uid).get();
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        final sc = (data['sortCode'] ?? '').toString().trim();
        final ac = (data['accountNumber'] ?? '').toString().trim();
        final blik = (data['blikPhone'] ?? '').toString().trim();
        final plAcc = (data['plAccountNumber'] ?? '').toString().trim();
        final iban = (data['iban'] ?? '').toString().trim();
        final ibanName = (data['ibanName'] ?? '').toString().trim();
        final link = (data['paymentLink'] ?? '').toString().trim();
        final provider = (data['paymentProvider'] ?? '').toString().trim();

        setState(() {
          _savedSortCode = sc;
          _savedAccountNumber = ac;
          _savedBlikPhone = blik;
          _savedPlAccountNumber = plAcc;
          _savedIban = iban;
          _savedIbanName = ibanName;
          _savedPaymentLink = link;
          _savedProvider = provider.isNotEmpty
              ? provider
              : (link.isNotEmpty ? _detectProvider(link) : '');
        });
      }
    } catch (e) {
      debugPrint('Error loading bank details: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _startEditing() {
    setState(() {
      _sortCodeController.text = _savedSortCode;
      _accountNumberController.text = _savedAccountNumber;
      _blikPhoneController.text = _savedBlikPhone;
      _plAccountNumberController.text = _savedPlAccountNumber;
      _ibanController.text = _savedIban;
      _ibanNameController.text = _savedIbanName;
      _paymentLinkController.text = _savedPaymentLink;
      if (_providers.contains(_savedProvider)) {
        _selectedProvider = _savedProvider;
      } else {
        _selectedProvider = 'Revolut';
      }
      _isEditing = true;
    });
  }

  Future<void> _saveDetails() async {
    final l10n = AppLocalizations.of(context)!;
    String paymentLink = _paymentLinkController.text.trim();
    final bool hasLinkInput = paymentLink.isNotEmpty;

    if (hasLinkInput) {
      if (!paymentLink.startsWith('http://') && !paymentLink.startsWith('https://')) {
        paymentLink = 'https://$paymentLink';
      }
      final uri = Uri.tryParse(paymentLink);
      if (uri == null || !uri.hasAuthority || !uri.host.contains('.')) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.bankInvalidProviderLink(_selectedProvider))),
        );
        return;
      }
    }

    final Map<String, dynamic> updateData = {};

    if (_currentRegion == AppRegion.uk) {
      final sortCode = _sortCodeController.text.trim();
      final accountNumber = _accountNumberController.text.trim();
      final bool hasUkInput = sortCode.isNotEmpty || accountNumber.isNotEmpty;

      if (!hasUkInput && !hasLinkInput) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.bankEnterUkOrLink)),
        );
        return;
      }

      if (hasUkInput) {
        if (sortCode.length != 6) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.bankSortCodeLengthError)),
          );
          return;
        }
        if (accountNumber.length != 8) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.bankAccountNumberLengthError)),
          );
          return;
        }
        updateData['sortCode'] = sortCode;
        updateData['accountNumber'] = accountNumber;
      } else {
        updateData['sortCode'] = FieldValue.delete();
        updateData['accountNumber'] = FieldValue.delete();
      }
    } else if (_currentRegion == AppRegion.pl) {
      final blikPhone = _blikPhoneController.text.trim().replaceAll(RegExp(r'[^0-9]'), '');
      final plAccount = _plAccountNumberController.text.trim().replaceAll(RegExp(r'[^0-9]'), '');
      final bool hasPlInput = blikPhone.isNotEmpty || plAccount.isNotEmpty;

      if (!hasPlInput && !hasLinkInput) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.bankEnterPlOrLink)),
        );
        return;
      }

      if (blikPhone.isNotEmpty && blikPhone.length != 9) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.bankBlikLengthError)),
        );
        return;
      }

      if (plAccount.isNotEmpty && plAccount.length != 26) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.bankNrbLengthError)),
        );
        return;
      }

      if (blikPhone.isNotEmpty) {
        updateData['blikPhone'] = blikPhone;
      } else {
        updateData['blikPhone'] = FieldValue.delete();
      }

      if (plAccount.isNotEmpty) {
        updateData['plAccountNumber'] = plAccount;
      } else {
        updateData['plAccountNumber'] = FieldValue.delete();
      }
    } else if (_currentRegion == AppRegion.eu) {
      final iban = _ibanController.text.trim().replaceAll(RegExp(r'\s+'), '').toUpperCase();
      final ibanName = _ibanNameController.text.trim();
      final bool hasEuInput = iban.isNotEmpty;

      if (!hasEuInput && !hasLinkInput) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.bankEnterEuOrLink)),
        );
        return;
      }

      if (hasEuInput) {
        if (iban.length < 15 || iban.length > 34 || !RegExp(r'^[A-Z]{2}[0-9A-Z]+$').hasMatch(iban)) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.bankIbanInvalidError)),
          );
          return;
        }
        updateData['iban'] = iban;
        if (ibanName.isNotEmpty) {
          updateData['ibanName'] = ibanName;
        } else {
          updateData['ibanName'] = FieldValue.delete();
        }
      } else {
        updateData['iban'] = FieldValue.delete();
        updateData['ibanName'] = FieldValue.delete();
      }
    }

    if (hasLinkInput) {
      updateData['paymentLink'] = paymentLink;
      updateData['paymentProvider'] = _selectedProvider;
    } else {
      updateData['paymentLink'] = FieldValue.delete();
      updateData['paymentProvider'] = FieldValue.delete();
    }

    setState(() => _isSaving = true);
    final user = FirebaseAuth.instance.currentUser;

    try {
      await _firestore.collection('users').doc(user!.uid).set(
        updateData,
        SetOptions(merge: true),
      );

      setState(() {
        if (_currentRegion == AppRegion.uk) {
          _savedSortCode = updateData['sortCode'] is String ? updateData['sortCode'] as String : '';
          _savedAccountNumber = updateData['accountNumber'] is String ? updateData['accountNumber'] as String : '';
        } else if (_currentRegion == AppRegion.pl) {
          _savedBlikPhone = updateData['blikPhone'] is String ? updateData['blikPhone'] as String : '';
          _savedPlAccountNumber = updateData['plAccountNumber'] is String ? updateData['plAccountNumber'] as String : '';
        } else if (_currentRegion == AppRegion.eu) {
          _savedIban = updateData['iban'] is String ? updateData['iban'] as String : '';
          _savedIbanName = updateData['ibanName'] is String ? updateData['ibanName'] as String : '';
        }
        _savedPaymentLink = hasLinkInput ? paymentLink : '';
        _savedProvider = hasLinkInput ? _selectedProvider : '';
        _isEditing = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.bankDetailsSaved),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.bankErrorSaving(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _confirmDeleteDetails() {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.bankRemoveDialogTitle),
        content: Text(l10n.bankRemoveDialogContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.commonCancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.pop(dialogContext);
              setState(() => _isLoading = true);
              final user = FirebaseAuth.instance.currentUser;
              try {
                final Map<String, dynamic> deleteMap = {
                  'paymentLink': FieldValue.delete(),
                  'paymentProvider': FieldValue.delete(),
                };
                if (_currentRegion == AppRegion.uk) {
                  deleteMap['sortCode'] = FieldValue.delete();
                  deleteMap['accountNumber'] = FieldValue.delete();
                } else if (_currentRegion == AppRegion.pl) {
                  deleteMap['blikPhone'] = FieldValue.delete();
                  deleteMap['plAccountNumber'] = FieldValue.delete();
                } else if (_currentRegion == AppRegion.eu) {
                  deleteMap['iban'] = FieldValue.delete();
                  deleteMap['ibanName'] = FieldValue.delete();
                }

                await _firestore.collection('users').doc(user!.uid).update(deleteMap);
                setState(() {
                  _isEditing = false;
                  if (_currentRegion == AppRegion.uk) {
                    _savedSortCode = '';
                    _savedAccountNumber = '';
                  } else if (_currentRegion == AppRegion.pl) {
                    _savedBlikPhone = '';
                    _savedPlAccountNumber = '';
                  } else if (_currentRegion == AppRegion.eu) {
                    _savedIban = '';
                    _savedIbanName = '';
                  }
                  _savedPaymentLink = '';
                  _savedProvider = '';
                });
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.bankDetailsRemoved)),
                  );
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.commonError(e.toString()))),
                  );
                }
              } finally {
                if (mounted) setState(() => _isLoading = false);
              }
            },
            child: Text(
              l10n.commonRemove,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  String _maskAccountNumber(String acc) {
    if (acc.length < 4) return acc;
    return '**** **** ${acc.substring(acc.length - 4)}';
  }

  String _formatSortCode(String sc) {
    if (sc.length != 6) return sc;
    return '${sc.substring(0, 2)}-${sc.substring(2, 4)}-${sc.substring(4, 6)}';
  }

  String _formatBlikPhone(String phone) {
    if (phone.length != 9) return phone;
    return '${phone.substring(0, 3)} ${phone.substring(3, 6)} ${phone.substring(6, 9)}';
  }

  String _maskLongAccount(String acc) {
    if (acc.length <= 8) return acc;
    return '${acc.substring(0, 4)} **** **** ${acc.substring(acc.length - 4)}';
  }

  @override
  void dispose() {
    _sortCodeController.dispose();
    _accountNumberController.dispose();
    _blikPhoneController.dispose();
    _plAccountNumberController.dispose();
    _ibanController.dispose();
    _ibanNameController.dispose();
    _paymentLinkController.dispose();
    super.dispose();
  }

  Widget _buildSummaryCard(AppLocalizations l10n) {
    final List<Widget> rows = [];

    if (_currentRegion == AppRegion.uk &&
        _savedSortCode.isNotEmpty &&
        _savedAccountNumber.isNotEmpty) {
      rows.addAll([
        Text(
          l10n.bankSummarySortCode,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1),
        ),
        const SizedBox(height: 4),
        Text(
          _formatSortCode(_savedSortCode),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 12.0),
          child: Divider(),
        ),
        Text(
          l10n.bankSummaryAccountNumber,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1),
        ),
        const SizedBox(height: 4),
        Text(
          _maskAccountNumber(_savedAccountNumber),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
        ),
      ]);
    } else if (_currentRegion == AppRegion.pl) {
      if (_savedBlikPhone.isNotEmpty) {
        rows.addAll([
          Text(
            l10n.bankSummaryBlikPhone,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1),
          ),
          const SizedBox(height: 4),
          Text(
            _formatBlikPhone(_savedBlikPhone),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
          ),
        ]);
      }
      if (_savedPlAccountNumber.isNotEmpty) {
        if (rows.isNotEmpty) {
          rows.add(const Padding(
            padding: EdgeInsets.symmetric(vertical: 12.0),
            child: Divider(),
          ));
        }
        rows.addAll([
          Text(
            l10n.bankSummaryNrb,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1),
          ),
          const SizedBox(height: 4),
          Text(
            _maskLongAccount(_savedPlAccountNumber),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
          ),
        ]);
      }
    } else if (_currentRegion == AppRegion.eu && _savedIban.isNotEmpty) {
      if (_savedIbanName.isNotEmpty) {
        rows.addAll([
          Text(
            l10n.bankSummaryAccountHolder,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1),
          ),
          const SizedBox(height: 4),
          Text(
            _savedIbanName,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12.0),
            child: Divider(),
          ),
        ]);
      }
      rows.addAll([
        Text(
          l10n.bankSummaryIban,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1),
        ),
        const SizedBox(height: 4),
        Text(
          _maskLongAccount(_savedIban),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
        ),
      ]);
    }

    if (_savedPaymentLink.isNotEmpty) {
      if (rows.isNotEmpty) {
        rows.add(const Padding(
          padding: EdgeInsets.symmetric(vertical: 12.0),
          child: Divider(),
        ));
      }
      rows.addAll([
        Text(
          l10n.bankSummaryProviderLink(_savedProvider.toUpperCase()),
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1),
        ),
        const SizedBox(height: 4),
        Text(
          _savedPaymentLink,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF10B981)),
        ),
      ]);
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: rows,
      ),
    );
  }

  Widget _buildRegionBankFields(AppLocalizations l10n) {
    if (_currentRegion == AppRegion.pl) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.bankPlSectionTitle,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _blikPhoneController,
            keyboardType: TextInputType.phone,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            maxLength: 9,
            decoration: InputDecoration(
              labelText: l10n.bankBlikPhoneLabel,
              hintText: '600123456',
              counterText: '',
              prefixIcon: const Icon(Icons.phone_android_rounded),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _plAccountNumberController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            maxLength: 26,
            decoration: InputDecoration(
              labelText: l10n.bankNrbLabel,
              hintText: l10n.bankNrbHint,
              counterText: '',
              prefixIcon: const Icon(Icons.account_balance),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
        ],
      );
    }

    if (_currentRegion == AppRegion.eu) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.bankEuSectionTitle,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _ibanNameController,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              labelText: l10n.bankAccountHolderLabel,
              hintText: l10n.bankAccountHolderHint,
              prefixIcon: const Icon(Icons.person_outline),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _ibanController,
            textCapitalization: TextCapitalization.characters,
            autocorrect: false,
            decoration: InputDecoration(
              labelText: l10n.bankIbanLabel,
              hintText: 'DE89370400440532013000',
              prefixIcon: const Icon(Icons.account_balance),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.bankUkSectionTitle,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _sortCodeController,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          maxLength: 6,
          decoration: InputDecoration(
            labelText: l10n.bankSortCodeLabel,
            hintText: '123456',
            counterText: '',
            prefixIcon: const Icon(Icons.account_balance),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _accountNumberController,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          maxLength: 8,
          decoration: InputDecoration(
            labelText: l10n.bankAccountNumberLabel,
            hintText: '12345678',
            counterText: '',
            prefixIcon: const Icon(Icons.numbers),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool showSummary = _hasSavedDetailsForCurrentRegion && !_isEditing;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(
          l10n.bankTitle(_currentRegion.code),
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF10B981),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.3)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.shield_outlined, color: Color(0xFF10B981), size: 28),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.bankSafeTitle,
                                  style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F172A), fontSize: 16),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  l10n.bankSafeDescription,
                                  style: const TextStyle(color: Colors.black87, fontSize: 13, height: 1.4),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    if (showSummary) ...[
                      Text(
                        l10n.bankYourDetailsTitle(_currentRegion.flag, _currentRegion.code),
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                      ),
                      const SizedBox(height: 16),
                      _buildSummaryCard(l10n),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed: _startEditing,
                        icon: const Icon(Icons.edit_outlined, color: Colors.white),
                        label: Text(
                          l10n.bankEditButton,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF10B981),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: _confirmDeleteDetails,
                        icon: const Icon(Icons.delete_outline, color: Colors.red),
                        label: Text(
                          l10n.bankRemoveButton,
                          style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: const BorderSide(color: Colors.red),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ] else ...[
                      _buildRegionBankFields(l10n),
                      const SizedBox(height: 28),
                      Text(
                        l10n.bankInstantLinkTitle,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l10n.bankInstantLinkSubtitle,
                        style: const TextStyle(fontSize: 13, color: Colors.black54),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _providers.map((provider) {
                          final isSelected = _selectedProvider == provider;
                          return ChoiceChip(
                            label: Text(
                              provider,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: isSelected ? Colors.white : const Color(0xFF0F172A),
                              ),
                            ),
                            selected: isSelected,
                            selectedColor: const Color(0xFF10B981),
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: BorderSide(
                                color: isSelected ? const Color(0xFF10B981) : Colors.grey.shade300,
                              ),
                            ),
                            onSelected: (selected) {
                              if (selected) {
                                setState(() => _selectedProvider = provider);
                              }
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: _paymentLinkController,
                        keyboardType: TextInputType.url,
                        autocorrect: false,
                        decoration: InputDecoration(
                          labelText: l10n.bankProviderLinkLabel(_selectedProvider),
                          hintText: _getHintForProvider(_selectedProvider),
                          prefixIcon: const Icon(Icons.qr_code_2),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 28),
                      ElevatedButton(
                        onPressed: _isSaving ? null : _saveDetails,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF10B981),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: _isSaving
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                              )
                            : Text(
                                l10n.bankSaveButton,
                                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                      ),
                      if (_isEditing) ...[
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () => setState(() => _isEditing = false),
                          child: Text(l10n.commonCancel, style: const TextStyle(color: Colors.grey)),
                        ),
                      ],
                    ],
                  ],
                ),
              ),
            ),
    );
  }
}