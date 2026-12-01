import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../l10n/app_localizations.dart';
import '../models/live_bill_session.dart';
import '../models/quick_split_bill.dart';
import '../services/live_bill_service.dart';
import '../services/quick_split_service.dart';
import '../services/receipt_parser_service.dart';
import '../services/region_service.dart';
import 'live_bill_screen.dart';
import 'saved_bills_screen.dart';
import '../widgets/support_banner.dart';

typedef StringSetSub = StreamSubscription<Set<String>>;

class QuickSplitScreen extends StatefulWidget {
  final SavedQuickBill? initialBill;

  const QuickSplitScreen({
    super.key,
    this.initialBill,
  });

  @override
  State<QuickSplitScreen> createState() => _QuickSplitScreenState();
}

class _QuickSplitScreenState extends State<QuickSplitScreen> {
  final Color _primaryColor = const Color(0xFF10B981);
  final Color _darkColor = const Color(0xFF0F172A);
  final Color _bgColor = const Color(0xFFF8FAFC);

  final ImagePicker _imagePicker = ImagePicker();
  final ReceiptParserService _parserService = ReceiptParserService();
  final QuickSplitService _quickSplitService = QuickSplitService();
  final LiveBillService _liveBillService = LiveBillService();
  final RegionService _regionService = RegionService.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final List<String> _people = [];
  final Set<String> _paidPeople = <String>{};
  final List<BillItem> _items = [];

  bool _isScanning = false;
  bool _isSaving = false;
  bool _isStartingLive = false;
  bool _hasUnsavedChanges = false;

  String? _currentBillId;
  String? _currentBillTitle;
  String? _liveSessionCode;
  String? _activeLiveCode;
  String? _activeLiveTitle;
  String? _activeLiveMyName;
  StringSetSub? _livePaidSub;

  double _tipPercent = 0.0;
  bool _useCustomTipAmount = false;
  double _customTipAmount = 0.0;

  String _myName = 'Me';
  String _mySortCode = '';
  String _myAccountNumber = '';
  String _myBlikPhone = '';
  String _myPlAccountNumber = '';
  String _myIban = '';
  String _myIbanName = '';
  String _myPaymentLink = '';

  @override
  void initState() {
    super.initState();
    _regionService.addListener(_onRegionChanged);
    if (widget.initialBill != null) {
      _applySavedBill(widget.initialBill!);
    }
    _loadCurrentUserPaymentDetails();
  }

  @override
  void dispose() {
    _regionService.removeListener(_onRegionChanged);
    _livePaidSub?.cancel();
    _parserService.dispose();
    super.dispose();
  }

  void _onRegionChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  String _formatMoney(double amount) {
    return _regionService.formatAmount(amount);
  }

  IconData get _currencyIcon {
    switch (_regionService.region) {
      case AppRegion.pl:
        return Icons.payments_outlined;
      case AppRegion.eu:
        return Icons.euro;
      case AppRegion.uk:
        return Icons.currency_pound;
    }
  }

  String _formatBlikPhone(String phone) {
    final clean = phone.replaceAll(RegExp(r'[^0-9]'), '');
    if (clean.length != 9) return phone;
    return '${clean.substring(0, 3)} ${clean.substring(3, 6)} ${clean.substring(6, 9)}';
  }

  String _buildEpcQrPayload(double amount) {
    final cleanIban = _myIban.replaceAll(RegExp(r'\s+'), '').toUpperCase();
    final holder = _myIbanName.trim().isNotEmpty ? _myIbanName.trim() : _myName;
    final amountLine = amount > 0 ? 'EUR${amount.toStringAsFixed(2)}' : '';
    final String ref =
        _currentBillTitle != null && _currentBillTitle!.isNotEmpty
            ? 'QuidSplit $_currentBillTitle'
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

  Future<void> _persistActiveLiveSession(String code, String myName) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || uid.isEmpty) return;
    try {
      await _firestore.collection('users').doc(uid).set(
        {
          'activeLiveSessionCode': code.trim().toUpperCase(),
          'activeLiveMyName': myName.trim(),
        },
        SetOptions(merge: true),
      );
    } catch (e) {
      debugPrint('Error persisting active live session: $e');
    }
  }

  Future<void> _clearPersistedLiveSession() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || uid.isEmpty) return;
    try {
      await _firestore.collection('users').doc(uid).update({
        'activeLiveSessionCode': FieldValue.delete(),
        'activeLiveMyName': FieldValue.delete(),
      });
    } catch (e) {
      debugPrint('Error clearing persisted live session: $e');
    }
  }

  Future<void> _refreshActiveLiveSession(String code) async {
    try {
      final LiveBillSession? session =
          await _liveBillService.watchSession(code).first;
      if (!mounted) return;
      if (session == null || session.isClosed) {
        if (_activeLiveCode == code) {
          setState(() {
            _activeLiveCode = null;
            _activeLiveTitle = null;
            _activeLiveMyName = null;
          });
          await _clearPersistedLiveSession();
        }
      } else {
        setState(() {
          _activeLiveCode = session.code;
          _activeLiveTitle = session.title;
        });
      }
    } catch (e) {
      debugPrint('Error checking live session status: $e');
    }
  }

  void _subscribeToLivePaidPeople(String? code) {
    _livePaidSub?.cancel();
    _livePaidSub = null;
    if (code == null || code.isEmpty) return;

    _livePaidSub = _quickSplitService.watchLivePaidPeople(code).listen((livePaid) {
      if (!mounted) return;
      setState(() {
        _paidPeople
          ..clear()
          ..addAll(livePaid.where((p) => p != 'You'));
      });
    });
  }

  void _applySavedBill(SavedQuickBill bill) {
    _currentBillId = bill.id;
    _currentBillTitle = bill.title;
    _liveSessionCode = bill.liveSessionCode;
    _people
      ..clear()
      ..addAll(bill.people.where((p) => p != 'You'));
    _paidPeople
      ..clear()
      ..addAll(bill.paidPeople.where((p) => p != 'You'));
    _items
      ..clear()
      ..addAll(
        bill.items.map((item) {
          final copied = item.copy();
          copied.assignedTo.remove('You');
          return copied;
        }),
      );
    _tipPercent = bill.tipPercent;
    _useCustomTipAmount = bill.useCustomTipAmount;
    _customTipAmount = bill.customTipAmount;
    _hasUnsavedChanges = false;
    _subscribeToLivePaidPeople(_liveSessionCode);
  }

  void _resetToNewBill() {
    _livePaidSub?.cancel();
    _livePaidSub = null;
    setState(() {
      _currentBillId = null;
      _currentBillTitle = null;
      _liveSessionCode = null;
      _people.clear();
      if (_myName.isNotEmpty && _myName != 'Me') {
        _people.add(_myName);
      }
      _paidPeople.clear();
      _items.clear();
      _tipPercent = 0.0;
      _useCustomTipAmount = false;
      _customTipAmount = 0.0;
      _hasUnsavedChanges = false;
    });
  }

  String _defaultBillTitle(AppLocalizations l10n, String locale) {
    final now = DateTime.now();
    final formattedDate = DateFormat('dd MMM yyyy', locale).format(now);
    return l10n.quickSplitDefaultBillTitle(formattedDate);
  }

  Future<void> _loadCurrentUserPaymentDetails() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || uid.isEmpty) return;

    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (!doc.exists || !mounted) return;

      final data = doc.data() as Map<String, dynamic>;
      final loadedName =
          (data['displayName'] ?? data['name'] ?? 'Me').toString().trim();
      final String savedLiveCode =
          (data['activeLiveSessionCode'] ?? '').toString().trim().toUpperCase();
      final String savedLiveName =
          (data['activeLiveMyName'] ?? '').toString().trim();

      setState(() {
        _myName = loadedName.isNotEmpty ? loadedName : 'Me';
        _mySortCode = (data['sortCode'] ?? '').toString().trim();
        _myAccountNumber = (data['accountNumber'] ?? '').toString().trim();
        _myBlikPhone = (data['blikPhone'] ?? '').toString().trim();
        _myPlAccountNumber = (data['plAccountNumber'] ?? '').toString().trim();
        _myIban = (data['iban'] ?? '').toString().trim();
        _myIbanName = (data['ibanName'] ?? '').toString().trim();
        _myPaymentLink = (data['paymentLink'] ?? '').toString().trim();

        if (_currentBillId == null &&
            _people.isEmpty &&
            _myName.isNotEmpty &&
            _myName != 'Me') {
          _people.add(_myName);
        }
      });

      if (savedLiveCode.isNotEmpty) {
        final LiveBillSession? activeSession =
            await _liveBillService.watchSession(savedLiveCode).first;
        if (!mounted) return;

        if (activeSession != null && !activeSession.isClosed) {
          final String resolvedLiveName = savedLiveName.isNotEmpty
              ? savedLiveName
              : (_myName.isNotEmpty && _myName != 'Me'
                  ? _myName
                  : activeSession.hostName);

          setState(() {
            _activeLiveCode = activeSession.code;
            _activeLiveTitle = activeSession.title;
            _activeLiveMyName = resolvedLiveName;
          });
        } else {
          await _clearPersistedLiveSession();
        }
      }
    } catch (e) {
      debugPrint('Error loading user payment details: $e');
    }
  }

  double get _itemsSubtotal {
    return _items.fold(0.0, (acc, item) => acc + item.price);
  }

  double get _totalTip {
    if (_useCustomTipAmount) {
      return _customTipAmount;
    }
    if (_itemsSubtotal <= 0) {
      return 0.0;
    }
    return _itemsSubtotal * (_tipPercent / 100.0);
  }

  double get _grandTotal => _itemsSubtotal + _totalTip;

  bool get _hasUnassignedItems {
    return _items.any((item) => item.assignedTo.isEmpty);
  }

  double get _unassignedTotal {
    return _items
        .where((item) => item.assignedTo.isEmpty)
        .fold(0.0, (acc, item) => acc + item.price);
  }

  double _personItemsSubtotal(String person) {
    double total = 0.0;
    for (final item in _items) {
      if (item.assignedTo.contains(person) && item.assignedTo.isNotEmpty) {
        total += item.price / item.assignedTo.length;
      }
    }
    return total;
  }

  double _personProportionalTip(String person) {
    final double assignedSubtotal = _items
        .where((item) => item.assignedTo.isNotEmpty)
        .fold(0.0, (acc, item) => acc + item.price);

    final double personSubtotal = _personItemsSubtotal(person);
    if (assignedSubtotal <= 0 || _totalTip <= 0 || personSubtotal <= 0) {
      return 0.0;
    }
    final double shareRatio = personSubtotal / assignedSubtotal;
    return _totalTip * shareRatio;
  }

  double _personGrandTotal(String person) {
    return _personItemsSubtotal(person) + _personProportionalTip(person);
  }

  SavedQuickBill _buildCurrentBillModel({
    required String id,
    required String title,
  }) {
    final now = DateTime.now();
    return SavedQuickBill(
      id: id,
      title: title,
      people: List<String>.from(_people),
      paidPeople: Set<String>.from(_paidPeople),
      items: _items.map((item) => item.copy()).toList(),
      tipPercent: _tipPercent,
      useCustomTipAmount: _useCustomTipAmount,
      customTipAmount: _customTipAmount,
      liveSessionCode: _liveSessionCode,
      createdAt: now,
      updatedAt: now,
    );
  }

  Future<void> _openLiveSession(
    String code, {
    String? nameOverride,
  }) async {
    if (code.isEmpty || !mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final String participantName =
        (nameOverride != null && nameOverride.isNotEmpty)
            ? nameOverride
            : (_myName.isNotEmpty && _myName != 'Me'
                ? _myName
                : l10n.quickSplitDefaultHost);

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LiveBillScreen(
          sessionCode: code,
          myName: participantName,
        ),
      ),
    );

    if (mounted) {
      await _refreshActiveLiveSession(code);
    }
  }

  Future<void> _handleGoLive() async {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;

    final String? enteredTitle = await showDialog<String>(
      context: context,
      builder: (dialogContext) => _BillTitleDialog(
        titleText: l10n.quickSplitStartLiveTitle,
        confirmLabel: l10n.quickSplitGoLive,
        initialTitle: _currentBillTitle ?? _defaultBillTitle(l10n, locale),
        primaryColor: _primaryColor,
      ),
    );

    if (enteredTitle == null || enteredTitle.isEmpty || !mounted) return;

    setState(() => _isStartingLive = true);
    try {
      final String hostName =
          _myName.isNotEmpty && _myName != 'Me' ? _myName : l10n.quickSplitDefaultHost;

      final List<String> cleanPeople =
          _people.where((p) => p.isNotEmpty && p != 'You').toList();
      if (!cleanPeople.contains(hostName)) {
        cleanPeople.insert(0, hostName);
      }

      final List<LiveBillItem> liveItems = _items
          .map(
            (item) => LiveBillItem(
              id: item.id,
              name: item.name,
              price: item.price,
              assignedTo: item.assignedTo
                  .where((p) => p != 'You')
                  .toList(),
              receiptLabel: l10n.quickSplitReceiptOne,
              paidBy: hostName,
            ),
          )
          .toList();

      final String code = await _liveBillService.createSession(
        title: enteredTitle,
        hostName: hostName,
        hostSortCode: _mySortCode,
        hostAccountNumber: _myAccountNumber,
        hostBlikPhone: _myBlikPhone,
        hostPlAccountNumber: _myPlAccountNumber,
        hostIban: _myIban,
        hostIbanName: _myIbanName,
        hostPaymentLink: _myPaymentLink,
        people: cleanPeople,
        items: liveItems,
        tipPercent: _tipPercent,
        useCustomTipAmount: _useCustomTipAmount,
        customTipAmount: _customTipAmount,
      );

      await _persistActiveLiveSession(code, hostName);

      if (!mounted) return;
      setState(() {
        _activeLiveCode = code;
        _activeLiveTitle = enteredTitle;
        _activeLiveMyName = hostName;
      });

      await _openLiveSession(code, nameOverride: hostName);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.quickSplitErrorStartingLive(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isStartingLive = false);
    }
  }

  Future<void> _showJoinLiveDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final TextEditingController codeController = TextEditingController();
    final TextEditingController nameController = TextEditingController(
      text: (_activeLiveMyName != null && _activeLiveMyName!.isNotEmpty)
          ? _activeLiveMyName!
          : (_myName.isNotEmpty && _myName != 'Me' ? _myName : ''),
    );
    bool isJoining = false;

    await showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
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
                    side: BorderSide(color: _primaryColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: Icon(Icons.qr_code_scanner, color: _primaryColor, size: 18),
                  label: Text(
                    l10n.quickSplitScanQr,
                    style: TextStyle(
                      color: _darkColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: isJoining
                      ? null
                      : () async {
                          final String? scannedCode =
                              await Navigator.push<String>(
                            this.context,
                            MaterialPageRoute(
                              builder: (context) => const _LiveQrScannerPage(),
                            ),
                          );
                          if (scannedCode != null && scannedCode.isNotEmpty) {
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
              style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
              onPressed: isJoining
                  ? null
                  : () async {
                      final code = codeController.text.trim().toUpperCase();
                      final name = nameController.text.trim();
                      if (code.length < 4 || name.isEmpty) {
                        ScaffoldMessenger.of(this.context).showSnackBar(
                          SnackBar(
                            content: Text(l10n.quickSplitEnterCodeAndName),
                          ),
                        );
                        return;
                      }

                      setDialogState(() => isJoining = true);
                      try {
                        final session = await _liveBillService.joinSession(
                          code: code,
                          personName: name,
                        );
                        await _persistActiveLiveSession(session.code, name);
                        if (!mounted || !dialogContext.mounted) return;
                        setState(() {
                          _activeLiveCode = session.code;
                          _activeLiveTitle = session.title;
                          _activeLiveMyName = name;
                        });
                        Navigator.pop(dialogContext);
                        await _openLiveSession(
                          session.code,
                          nameOverride: name,
                        );
                      } catch (e) {
                        setDialogState(() => isJoining = false);
                        if (mounted) {
                          ScaffoldMessenger.of(this.context).showSnackBar(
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

  Future<void> _openSavedBills() async {
    final SavedQuickBill? selectedBill = await Navigator.push<SavedQuickBill>(
      context,
      MaterialPageRoute(
        builder: (context) => SavedBillsScreen(
          activeBillId: _currentBillId,
          onBillDeleted: (deletedId) {
            if (deletedId == _currentBillId && mounted) {
              _resetToNewBill();
            }
          },
        ),
      ),
    );

    if (selectedBill != null && mounted) {
      setState(() {
        _applySavedBill(selectedBill);
      });
    }
  }

  Future<void> _handleSaveOrUpdateBill() async {
    if (_items.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;

    if (_currentBillId == null) {
      final String? enteredTitle = await showDialog<String>(
        context: context,
        builder: (dialogContext) => _BillTitleDialog(
          titleText: l10n.quickSplitSaveBill,
          confirmLabel: l10n.commonSave,
          initialTitle: _currentBillTitle ?? _defaultBillTitle(l10n, locale),
          primaryColor: _primaryColor,
        ),
      );

      if (enteredTitle == null || enteredTitle.isEmpty) return;

      setState(() => _isSaving = true);
      try {
        final billModel = _buildCurrentBillModel(
          id: '',
          title: enteredTitle,
        );
        final newId = await _quickSplitService.saveNewBill(billModel);
        if (!mounted) return;
        setState(() {
          _currentBillId = newId;
          _currentBillTitle = enteredTitle;
          _hasUnsavedChanges = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.quickSplitSavedSuccess(enteredTitle)),
          ),
        );
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.quickSplitErrorSavingBill(e.toString()))),
          );
        }
      } finally {
        if (mounted) setState(() => _isSaving = false);
      }
    } else {
      setState(() => _isSaving = true);
      try {
        final billModel = _buildCurrentBillModel(
          id: _currentBillId!,
          title: _currentBillTitle ?? _defaultBillTitle(l10n, locale),
        );
        await _quickSplitService.updateBill(billModel);
        if (!mounted) return;
        setState(() => _hasUnsavedChanges = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.quickSplitUpdatedSuccess)),
        );
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.quickSplitErrorUpdatingBill(e.toString()))),
          );
        }
      } finally {
        if (mounted) setState(() => _isSaving = false);
      }
    }
  }

  Future<void> _renameCurrentSavedBill() async {
    if (_currentBillId == null) return;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;

    final String? newTitle = await showDialog<String>(
      context: context,
      builder: (dialogContext) => _BillTitleDialog(
        titleText: l10n.quickSplitRenameSavedBill,
        confirmLabel: l10n.commonSave,
        initialTitle: _currentBillTitle ?? _defaultBillTitle(l10n, locale),
        primaryColor: _primaryColor,
      ),
    );

    if (newTitle == null || newTitle.isEmpty || newTitle == _currentBillTitle) {
      return;
    }

    try {
      await _quickSplitService.renameBill(_currentBillId!, newTitle);
      if (mounted) {
        setState(() => _currentBillTitle = newTitle);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.quickSplitRenamedSuccess(newTitle))),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.quickSplitErrorRenamingBill(e.toString()))),
        );
      }
    }
  }

  Future<void> _togglePersonPaid(String person, bool isPaid) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      if (isPaid) {
        _paidPeople.add(person);
      } else {
        _paidPeople.remove(person);
      }
    });

    if (_currentBillId != null) {
      try {
        await _quickSplitService.updatePaidPeople(
          _currentBillId!,
          _paidPeople,
          liveSessionCode: _liveSessionCode,
        );
      } catch (e) {
        if (mounted) {
          setState(() {
            if (isPaid) {
              _paidPeople.remove(person);
            } else {
              _paidPeople.add(person);
            }
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.quickSplitErrorUpdatingPayment(e.toString())),
            ),
          );
        }
      }
    }
  }

  void _confirmClearOrNewBill() {
    final l10n = AppLocalizations.of(context)!;
    final bool isSaved = _currentBillId != null;
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          isSaved
              ? l10n.quickSplitStartNewBillTitle
              : l10n.quickSplitClearBillTitle,
        ),
        content: Text(
          isSaved
              ? l10n.quickSplitStartNewBillContent(_currentBillTitle ?? '')
              : l10n.quickSplitClearBillContent,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.commonCancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
            onPressed: () {
              Navigator.pop(dialogContext);
              _resetToNewBill();
            },
            child: Text(
              isSaved
                  ? l10n.quickSplitNewBillButton
                  : l10n.quickSplitClearButton,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _scanReceipt(ImageSource source) async {
    final l10n = AppLocalizations.of(context)!;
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
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.liveScanNoItemsError)),
        );
        return;
      }

      bool replaceExisting = false;
      if (_items.isNotEmpty) {
        setState(() => _isScanning = false);
        final String? choice = await showDialog<String>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text(l10n.quickSplitNewReceiptScanned),
            content: Text(
              l10n.quickSplitFoundItemsPrompt(result.items.length),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, 'cancel'),
                child: Text(l10n.commonCancel),
              ),
              OutlinedButton(
                onPressed: () => Navigator.pop(dialogContext, 'add'),
                child: Text(l10n.quickSplitAddToCurrent),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryColor,
                ),
                onPressed: () => Navigator.pop(dialogContext, 'replace'),
                child: Text(
                  l10n.quickSplitReplaceBill,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        );

        if (!mounted || choice == null || choice == 'cancel') return;
        replaceExisting = choice == 'replace';
      }

      setState(() {
        if (replaceExisting) {
          _currentBillId = null;
          _currentBillTitle = null;
          _liveSessionCode = null;
          _livePaidSub?.cancel();
          _livePaidSub = null;
          _paidPeople.clear();
          _items.clear();
          _tipPercent = 0.0;
          _useCustomTipAmount = false;
          _customTipAmount = 0.0;
        }

        final int now = DateTime.now().millisecondsSinceEpoch;
        for (int i = 0; i < result.items.length; i++) {
          final parsed = result.items[i];
          _items.add(
            BillItem(
              id: '${now}_$i',
              name: parsed.name,
              price: parsed.price,
            ),
          );
        }

        if (result.detectedServiceCharge != null &&
            result.detectedServiceCharge! > 0) {
          _useCustomTipAmount = true;
          _customTipAmount = result.detectedServiceCharge!;
          _tipPercent = 0.0;
        }
        _hasUnsavedChanges = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.quickSplitScannedItemsSuccess(result.items.length),
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.liveErrorScanningReceipt(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isScanning = false);
    }
  }

  void _showScanSourceSheet() {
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
                  backgroundColor: _primaryColor.withValues(alpha: 0.12),
                  child: Icon(Icons.camera_alt, color: _primaryColor),
                ),
                title: Text(
                  l10n.liveTakePhoto,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(l10n.quickSplitTakePhotoSubtitle),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _scanReceipt(ImageSource.camera);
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
                  _scanReceipt(ImageSource.gallery);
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

  void _showAddPersonDialog() {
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
            if (name.isNotEmpty && !_people.contains(name)) {
              setState(() {
                _people.add(name);
                _hasUnsavedChanges = true;
              });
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
            style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
            onPressed: () {
              final name = controller.text.trim();
              if (name.isEmpty) return;
              if (_people.contains(name)) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.quickSplitAlreadyAtTable(name))),
                );
                return;
              }
              setState(() {
                _people.add(name);
                _hasUnsavedChanges = true;
              });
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

  void _removePerson(String name) {
    setState(() {
      _people.remove(name);
      _paidPeople.remove(name);
      for (final item in _items) {
        item.assignedTo.remove(name);
      }
      _hasUnsavedChanges = true;
    });
  }

  void _showAddOrEditItemDialog({BillItem? existingItem}) {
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
                labelText: l10n.livePriceDiscountHint(_regionService.currencySymbol),
                prefixIcon: Icon(_currencyIcon),
              ),
            ),
          ],
        ),
        actions: [
          if (existingItem != null)
            TextButton.icon(
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              onPressed: () {
                setState(() {
                  _items.remove(existingItem);
                  _hasUnsavedChanges = true;
                });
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
            style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
            onPressed: () {
              final name = nameController.text.trim();
              final price = double.tryParse(
                priceController.text.trim().replaceAll(',', '.'),
              );
              if (name.isEmpty || price == null || price == 0) return;

              setState(() {
                if (existingItem != null) {
                  existingItem.name = name;
                  existingItem.price = price;
                } else {
                  _items.add(
                    BillItem(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      name: name,
                      price: price,
                    ),
                  );
                }
                _hasUnsavedChanges = true;
              });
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

  void _showCustomTipDialog() {
    final l10n = AppLocalizations.of(context)!;
    final TextEditingController controller = TextEditingController(
      text: _customTipAmount > 0 ? _customTipAmount.toStringAsFixed(2) : '',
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
            labelText: l10n.transferAmountLabel(_regionService.currencySymbol),
            prefixIcon: Icon(_currencyIcon),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.commonCancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
            onPressed: () {
              final val = double.tryParse(
                controller.text.trim().replaceAll(',', '.'),
              );
              setState(() {
                if (val != null && val > 0) {
                  _useCustomTipAmount = true;
                  _customTipAmount = val;
                  _tipPercent = 0.0;
                } else {
                  _useCustomTipAmount = false;
                  _customTipAmount = 0.0;
                }
                _hasUnsavedChanges = true;
              });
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

  String _buildShareBreakdownForPerson(String person, AppLocalizations l10n) {
    final double grandTotal = _personGrandTotal(person);
    final double tip = _personProportionalTip(person);
    final StringBuffer sb = StringBuffer();

    final String heading =
        _currentBillTitle != null && _currentBillTitle!.isNotEmpty
            ? l10n.quickSplitShareHeadingNamed(_currentBillTitle!, person)
            : l10n.quickSplitShareHeadingDefault(person);

    sb.writeln(heading);
    for (final item in _items) {
      if (item.assignedTo.contains(person)) {
        final double share = item.price / item.assignedTo.length;
        final String splitNote = item.assignedTo.length > 1
            ? l10n.quickSplitSplitWays(item.assignedTo.length)
            : '';
        sb.writeln('- ${item.name}$splitNote: ${_formatMoney(share)}');
      }
    }
    if (tip > 0) {
      sb.writeln(l10n.quickSplitShareTipLine(_formatMoney(tip)));
    }
    sb.writeln(l10n.quickSplitTotalToPay(_myName, _formatMoney(grandTotal)));

    if (_myPaymentLink.isNotEmpty) {
      sb.writeln('\n${l10n.groupSharePayOnline(_myPaymentLink)}');
    }

    if (_regionService.region == AppRegion.pl) {
      if (_myBlikPhone.isNotEmpty) {
        sb.writeln(l10n.groupShareBlik(_formatBlikPhone(_myBlikPhone)));
      }
      if (_myPlAccountNumber.isNotEmpty) {
        sb.writeln(l10n.groupShareNrb(_myPlAccountNumber));
      }
    } else if (_regionService.region == AppRegion.eu) {
      if (_myIban.isNotEmpty) {
        if (_myIbanName.isNotEmpty) {
          sb.writeln(l10n.groupShareRecipient(_myIbanName));
        }
        sb.writeln(l10n.groupShareIban(_myIban));
      }
    } else if (_mySortCode.isNotEmpty || _myAccountNumber.isNotEmpty) {
      final cleanSort = _mySortCode.replaceAll(RegExp(r'[^0-9]'), '');
      final displaySort = cleanSort.length >= 6
          ? '${cleanSort.substring(0, 2)}-${cleanSort.substring(2, 4)}-${cleanSort.substring(4, 6)}'
          : _mySortCode;
      if (displaySort.isNotEmpty) sb.writeln(l10n.groupShareSortCode(displaySort));
      if (_myAccountNumber.isNotEmpty) {
        sb.writeln(l10n.groupShareAccount(_myAccountNumber));
      }
    }

    return sb.toString().trim();
  }

  Widget _buildRegionPaymentDetailsBox(
    AppLocalizations l10n,
    double amount,
  ) {
    final AppRegion region = _regionService.region;

    if (region == AppRegion.pl) {
      final bool hasBlik = _myBlikPhone.isNotEmpty;
      final bool hasPlAcc = _myPlAccountNumber.isNotEmpty;
      if (!hasBlik && !hasPlAcc) return const SizedBox.shrink();

      return Column(
        children: [
          if (hasBlik) ...[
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
                    _formatBlikPhone(_myBlikPhone),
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
                          Clipboard.setData(ClipboardData(text: _myBlikPhone));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.transferBlikCopied)),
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
                      if (amount > 0)
                        OutlinedButton.icon(
                          onPressed: () {
                            final formatted = amount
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
            if (hasBlik) const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _bgColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                l10n.groupShareNrb(_myPlAccountNumber),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: _darkColor,
                ),
              ),
            ),
          ],
        ],
      );
    }

    if (region == AppRegion.eu) {
      if (_myIban.isEmpty) return const SizedBox.shrink();

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: _bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          children: [
            if (_myPaymentLink.isEmpty) ...[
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
                    data: _buildEpcQrPayload(amount),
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
            if (_myIbanName.isNotEmpty)
              Text(
                _myIbanName,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: _darkColor,
                ),
              ),
            Text(
              l10n.groupShareIban(_myIban),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: _darkColor,
              ),
            ),
          ],
        ),
      );
    }

    final bool hasUkBank =
        _mySortCode.isNotEmpty || _myAccountNumber.isNotEmpty;
    if (!hasUkBank) return const SizedBox.shrink();

    final String cleanSortCode = _mySortCode.replaceAll(RegExp(r'[^0-9]'), '');
    final String displaySortCode = cleanSortCode.length >= 6
        ? '${cleanSortCode.substring(0, 2)}-${cleanSortCode.substring(2, 4)}-${cleanSortCode.substring(4, 6)}'
        : _mySortCode;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _bgColor,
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
                color: _darkColor,
              ),
            ),
          if (_myAccountNumber.isNotEmpty)
            Text(
              l10n.groupShareAccount(_myAccountNumber),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: _darkColor,
              ),
            ),
        ],
      ),
    );
  }

  void _showPersonSettlementDialog(String person) {
    final l10n = AppLocalizations.of(context)!;
    final double amount = _personGrandTotal(person);
    final String formattedAmount = _formatMoney(amount);
    final String shareMessage = _buildShareBreakdownForPerson(person, l10n);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          l10n.quickSplitPersonShareTitle(person),
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.w900, color: _darkColor),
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
                    ..._items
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
                              _formatMoney(share),
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: share < 0 ? _primaryColor : _darkColor,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    if (_personProportionalTip(person) > 0) ...[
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
                            _formatMoney(_personProportionalTip(person)),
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
              if (_myPaymentLink.isNotEmpty) ...[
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
                      data: _myPaymentLink,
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
                const SizedBox(height: 12),
              ],
              _buildRegionPaymentDetailsBox(l10n, amount),
              const SizedBox(height: 14),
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

  Widget _buildTipChip(String label, double percent) {
    final bool isSelected = !_useCustomTipAmount && _tipPercent == percent;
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
      onSelected: (_) {
        setState(() {
          _useCustomTipAmount = false;
          _tipPercent = percent;
          _hasUnsavedChanges = true;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool hasActiveLive =
        _activeLiveCode != null && _activeLiveCode!.isNotEmpty;
    final bool savedMatchesActiveLive = _currentBillId != null &&
        hasActiveLive &&
        _liveSessionCode == _activeLiveCode;

    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        title: Text(
          l10n.homeQuickSplitTitle,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFFF59E0B),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 10, 12, 10),
            child: TextButton.icon(
              onPressed: _openSavedBills,
              style: TextButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.18),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon: const Icon(Icons.receipt_long_outlined, size: 18),
              label: Text(
                l10n.quickSplitSavedButton,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ),
          if (_items.isNotEmpty || _currentBillId != null)
            IconButton(
              icon: Icon(
                _currentBillId != null
                    ? Icons.note_add_outlined
                    : Icons.delete_sweep_outlined,
              ),
              tooltip: _currentBillId != null
                  ? l10n.quickSplitStartNewBillTooltip
                  : l10n.quickSplitClearBillTooltip,
              onPressed: _confirmClearOrNewBill,
            ),
        ],
      ),
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              if (hasActiveLive)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => _openLiveSession(
                        _activeLiveCode!,
                        nameOverride: _activeLiveMyName,
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: _primaryColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: _primaryColor.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.sensors,
                              color: _primaryColor,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _activeLiveTitle ??
                                        l10n.liveTableSplitTitle,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: _darkColor,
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
                              onPressed: () => _openLiveSession(
                                _activeLiveCode!,
                                nameOverride: _activeLiveMyName,
                              ),
                              style: TextButton.styleFrom(
                                backgroundColor: _primaryColor,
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
                                _activeLiveCode!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            if (savedMatchesActiveLive)
                              IconButton(
                                icon: Icon(
                                  Icons.edit_outlined,
                                  size: 20,
                                  color: _darkColor,
                                ),
                                tooltip: l10n.quickSplitRenameSavedBill,
                                onPressed: _renameCurrentSavedBill,
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              if (_currentBillId != null && !savedMatchesActiveLive)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: _primaryColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: _primaryColor.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.bookmark_added_outlined,
                            color: _primaryColor,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _currentBillTitle ??
                                      l10n.quickSplitSavedBillFallback,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: _darkColor,
                                  ),
                                ),
                                Text(
                                  _hasUnsavedChanges
                                      ? l10n.quickSplitUnsavedEdits
                                      : (_liveSessionCode != null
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
                          if (_liveSessionCode != null &&
                              _liveSessionCode!.isNotEmpty)
                            TextButton.icon(
                              onPressed: () =>
                                  _openLiveSession(_liveSessionCode!),
                              style: TextButton.styleFrom(
                                backgroundColor: _primaryColor,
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
                                _liveSessionCode!,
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
                              color: _darkColor,
                            ),
                            tooltip: l10n.quickSplitRenameSavedBill,
                            onPressed: _renameCurrentSavedBill,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _showScanSourceSheet,
                          icon: const Icon(
                            Icons.document_scanner_outlined,
                            color: Colors.white,
                          ),
                          label: Text(
                            l10n.quickSplitScanReceipt,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _primaryColor,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _showAddOrEditItemDialog(),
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
                            padding: const EdgeInsets.symmetric(vertical: 14),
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
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _isStartingLive ? null : _handleGoLive,
                          icon: _isStartingLive
                              ? SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    color: _primaryColor,
                                    strokeWidth: 2,
                                  ),
                                )
                              : Icon(
                                  Icons.sensors,
                                  color: _primaryColor,
                                  size: 18,
                                ),
                          label: Text(
                            l10n.quickSplitGoLive,
                            style: TextStyle(
                              color: _darkColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            side: BorderSide(color: _primaryColor),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _showJoinLiveDialog,
                          icon: Icon(
                            Icons.qr_code_2,
                            color: _darkColor,
                            size: 18,
                          ),
                          label: Text(
                            l10n.quickSplitJoinLive,
                            style: TextStyle(
                              color: _darkColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            side: BorderSide(color: _darkColor),
                            padding: const EdgeInsets.symmetric(vertical: 12),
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
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Card(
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
                                l10n.quickSplitPeopleAtTable,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: _darkColor,
                                ),
                              ),
                              TextButton.icon(
                                onPressed: _showAddPersonDialog,
                                icon: Icon(
                                  Icons.person_add,
                                  size: 18,
                                  color: _primaryColor,
                                ),
                                label: Text(
                                  l10n.commonAdd,
                                  style: TextStyle(
                                    color: _primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: _people.map((person) {
                              return Chip(
                                label: Text(
                                  person,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                backgroundColor: _bgColor,
                                deleteIcon: const Icon(Icons.close, size: 16),
                                onDeleted: () => _removePerson(person),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              if (_hasUnassignedItems)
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
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  l10n.liveUnassignedWarning(
                                    _formatMoney(_unassignedTotal),
                                  ),
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.amber.shade900,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  l10n.quickSplitUnassignedTip,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.red,
                                    height: 1.3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              if (_items.isEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 40,
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.receipt_long_outlined,
                          size: 64,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          l10n.quickSplitEmptyHint,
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
                        final BillItem item = _items[index];
                        final bool allSelected = _people.isNotEmpty &&
                            item.assignedTo.length == _people.length;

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
                                  onTap: () => _showAddOrEditItemDialog(
                                    existingItem: item,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          item.name,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: _darkColor,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        _formatMoney(item.price),
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w900,
                                          color: item.price < 0
                                              ? _primaryColor
                                              : _darkColor,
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
                                          color: allSelected
                                              ? Colors.white
                                              : _darkColor,
                                        ),
                                      ),
                                      selected: allSelected,
                                      selectedColor: _darkColor,
                                      checkmarkColor: Colors.white,
                                      backgroundColor: _bgColor,
                                      onSelected: (selected) {
                                        setState(() {
                                          if (selected) {
                                            item.assignedTo.addAll(_people);
                                          } else {
                                            item.assignedTo.clear();
                                          }
                                          _hasUnsavedChanges = true;
                                        });
                                      },
                                    ),
                                    ..._people.map((person) {
                                      final bool isAssigned =
                                          item.assignedTo.contains(person);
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
                                        onSelected: (selected) {
                                          setState(() {
                                            if (selected) {
                                              item.assignedTo.add(person);
                                            } else {
                                              item.assignedTo.remove(person);
                                            }
                                            _hasUnsavedChanges = true;
                                          });
                                        },
                                      );
                                    }),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      childCount: _items.length,
                    ),
                  ),
                ),
              if (_items.isNotEmpty)
                SliverToBoxAdapter(
                  child: Padding(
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
                                      _formatMoney(_totalTip),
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
                                    _buildTipChip('0%', 0.0),
                                    _buildTipChip('10%', 10.0),
                                    _buildTipChip('12.5%', 12.5),
                                    ChoiceChip(
                                      label: Text(
                                        _useCustomTipAmount
                                            ? _formatMoney(_customTipAmount)
                                            : l10n.liveCustomCurrency(
                                                _regionService.currencySymbol,
                                              ),
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: _useCustomTipAmount
                                              ? Colors.white
                                              : _darkColor,
                                        ),
                                      ),
                                      selected: _useCustomTipAmount,
                                      selectedColor: _primaryColor,
                                      backgroundColor: Colors.white,
                                      onSelected: (_) => _showCustomTipDialog(),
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
                                color: _darkColor,
                              ),
                            ),
                            Text(
                              l10n.liveTotalLabel(_formatMoney(_grandTotal)),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: _primaryColor,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ..._people.map((person) {
                          final double total = _personGrandTotal(person);
                          final bool canMarkPaid = total > 0.005;
                          final bool isPaid =
                              canMarkPaid && _paidPeople.contains(person);

                          return Card(
                            margin: const EdgeInsets.only(bottom: 8),
                            elevation: 0,
                            color: isPaid ? Colors.grey.shade50 : Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                              side: BorderSide(
                                color: isPaid
                                    ? Colors.grey.shade300
                                    : Colors.grey.shade200,
                              ),
                            ),
                            child: ListTile(
                              onTap: total > 0
                                  ? () => _showPersonSettlementDialog(person)
                                  : null,
                              leading: CircleAvatar(
                                backgroundColor: isPaid
                                    ? Colors.grey.shade200
                                    : _primaryColor.withValues(alpha: 0.12),
                                child: Icon(
                                  isPaid
                                      ? Icons.check_circle
                                      : Icons.qr_code_2,
                                  color: isPaid ? Colors.grey : _primaryColor,
                                ),
                              ),
                              title: Text(
                                person,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  decoration: isPaid
                                      ? TextDecoration.lineThrough
                                      : null,
                                  color: isPaid
                                      ? Colors.grey.shade600
                                      : _darkColor,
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
                                    _formatMoney(total),
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w900,
                                      decoration: isPaid
                                          ? TextDecoration.lineThrough
                                          : null,
                                      color: isPaid
                                          ? Colors.grey.shade500
                                          : (total > 0
                                              ? _primaryColor
                                              : Colors.grey),
                                    ),
                                  ),
                                  if (canMarkPaid)
                                    Checkbox(
                                      value: isPaid,
                                      activeColor: _primaryColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      onChanged: (bool? newValue) {
                                        if (newValue != null) {
                                          _togglePersonPaid(person, newValue);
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
                            onPressed: _isSaving ? null : _handleSaveOrUpdateBill,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _currentBillId == null ||
                                      _hasUnsavedChanges
                                  ? _primaryColor
                                  : _darkColor,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            icon: _isSaving
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Icon(
                                    _currentBillId == null
                                        ? Icons.bookmark_add_outlined
                                        : Icons.save_outlined,
                                    color: Colors.white,
                                  ),
                            label: Text(
                              _currentBillId == null
                                  ? l10n.quickSplitSaveBill
                                  : (_hasUnsavedChanges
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
  }
}

class _LiveQrScannerPage extends StatefulWidget {
  const _LiveQrScannerPage();

  @override
  State<_LiveQrScannerPage> createState() => _LiveQrScannerPageState();
}

class _LiveQrScannerPageState extends State<_LiveQrScannerPage> {
  final MobileScannerController _controller = MobileScannerController();
  bool _handled = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_handled) return;
    for (final barcode in capture.barcodes) {
      final raw = barcode.rawValue;
      if (raw == null || raw.isEmpty) continue;
      final cleaned = raw.trim().toUpperCase();
      final code = cleaned.startsWith('QUIDSPLIT_LIVE:')
          ? cleaned.replaceFirst('QUIDSPLIT_LIVE:', '').trim()
          : RegExp(r'\b[A-Z0-9]{6}\b').firstMatch(cleaned)?.group(0);

      if (code != null && code.length == 6) {
        _handled = true;
        Navigator.pop(context, code);
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          l10n.quickSplitScanTableQrTitle,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF0F172A),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _onDetect,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                l10n.quickSplitScanTableQrHint,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BillTitleDialog extends StatefulWidget {
  final String titleText;
  final String confirmLabel;
  final String initialTitle;
  final Color primaryColor;

  const _BillTitleDialog({
    required this.titleText,
    required this.confirmLabel,
    required this.initialTitle,
    required this.primaryColor,
  });

  @override
  State<_BillTitleDialog> createState() => _BillTitleDialogState();
}

class _BillTitleDialogState extends State<_BillTitleDialog> {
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