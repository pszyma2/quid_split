import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../l10n/app_localizations.dart';
import '../models/live_bill_session.dart';
import '../models/quick_split_bill.dart';
import '../services/live_bill_service.dart';
import '../services/quick_split_service.dart';
import '../services/receipt_parser_service.dart';
import '../services/region_service.dart';
import 'live_bill_screen.dart';
import 'saved_bills_screen.dart';
import 'quick_split/quick_split_dialogs.dart';
import 'quick_split/quick_split_sections.dart';
import 'quick_split/quick_split_settlement_dialog.dart';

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

  QuickSplitPaymentProfile get _paymentProfile => QuickSplitPaymentProfile(
        myName: _myName,
        sortCode: _mySortCode,
        accountNumber: _myAccountNumber,
        blikPhone: _myBlikPhone,
        plAccountNumber: _myPlAccountNumber,
        iban: _myIban,
        ibanName: _myIbanName,
        paymentLink: _myPaymentLink,
      );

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

    _livePaidSub =
        _quickSplitService.watchLivePaidPeople(code).listen((livePaid) {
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
      builder: (dialogContext) => BillTitleDialog(
        titleText: l10n.quickSplitStartLiveTitle,
        confirmLabel: l10n.quickSplitGoLive,
        initialTitle: _currentBillTitle ?? _defaultBillTitle(l10n, locale),
        primaryColor: _primaryColor,
      ),
    );

    if (enteredTitle == null || enteredTitle.isEmpty || !mounted) return;

    setState(() => _isStartingLive = true);
    try {
      final String hostName = _myName.isNotEmpty && _myName != 'Me'
          ? _myName
          : l10n.quickSplitDefaultHost;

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
              assignedTo: item.assignedTo.where((p) => p != 'You').toList(),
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

  Future<void> _handleJoinLive() async {
    final String initialName =
        (_activeLiveMyName != null && _activeLiveMyName!.isNotEmpty)
            ? _activeLiveMyName!
            : (_myName.isNotEmpty && _myName != 'Me' ? _myName : '');

    final QuickSplitJoinResult? result = await showQuickSplitJoinLiveDialog(
      context: context,
      liveBillService: _liveBillService,
      initialName: initialName,
      primaryColor: _primaryColor,
      darkColor: _darkColor,
    );

    if (result == null || !mounted) return;

    await _persistActiveLiveSession(result.sessionCode, result.myName);
    if (!mounted) return;
    setState(() {
      _activeLiveCode = result.sessionCode;
      _activeLiveTitle = result.sessionTitle;
      _activeLiveMyName = result.myName;
    });

    await _openLiveSession(
      result.sessionCode,
      nameOverride: result.myName,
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
        builder: (dialogContext) => BillTitleDialog(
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
          SnackBar(content: Text(l10n.quickSplitSavedSuccess(enteredTitle))),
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
      builder: (dialogContext) => BillTitleDialog(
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

  void _openAddOrEditItemDialog({BillItem? existingItem}) {
    showQuickSplitAddOrEditItemDialog(
      context: context,
      existingItem: existingItem,
      currencySymbol: _regionService.currencySymbol,
      currencyIcon: _currencyIcon,
      primaryColor: _primaryColor,
      onDelete: existingItem == null
          ? null
          : () {
              setState(() {
                _items.remove(existingItem);
                _hasUnsavedChanges = true;
              });
            },
      onSave: (name, price) {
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
      },
    );
  }

  void _openCustomTipDialog() {
    showQuickSplitCustomTipDialog(
      context: context,
      currentCustomTip: _customTipAmount,
      currencySymbol: _regionService.currencySymbol,
      currencyIcon: _currencyIcon,
      primaryColor: _primaryColor,
      onApply: (val) {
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
      },
    );
  }

  void _openPersonSettlementDialog(String person) {
    showQuickSplitPersonSettlementDialog(
      context: context,
      person: person,
      amount: _personGrandTotal(person),
      proportionalTip: _personProportionalTip(person),
      items: _items,
      currentBillTitle: _currentBillTitle,
      paymentProfile: _paymentProfile,
      regionService: _regionService,
      primaryColor: _primaryColor,
      darkColor: _darkColor,
      bgColor: _bgColor,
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
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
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
                  child: QuickSplitActiveLiveBanner(
                    activeLiveTitle: _activeLiveTitle,
                    activeLiveCode: _activeLiveCode!,
                    showRenameButton: savedMatchesActiveLive,
                    primaryColor: _primaryColor,
                    darkColor: _darkColor,
                    onOpenLive: () => _openLiveSession(
                      _activeLiveCode!,
                      nameOverride: _activeLiveMyName,
                    ),
                    onRename: _renameCurrentSavedBill,
                  ),
                ),
              if (_currentBillId != null && !savedMatchesActiveLive)
                SliverToBoxAdapter(
                  child: QuickSplitSavedBillBanner(
                    currentBillTitle: _currentBillTitle,
                    hasUnsavedChanges: _hasUnsavedChanges,
                    liveSessionCode: _liveSessionCode,
                    primaryColor: _primaryColor,
                    darkColor: _darkColor,
                    onOpenLiveCode: (code) => _openLiveSession(code),
                    onRename: _renameCurrentSavedBill,
                  ),
                ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => showQuickSplitScanSourceSheet(
                            context: context,
                            primaryColor: _primaryColor,
                            darkColor: _darkColor,
                            onSourceSelected: _scanReceipt,
                          ),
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
                          onPressed: () => _openAddOrEditItemDialog(),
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
                          onPressed: _handleJoinLive,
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
                                onPressed: () => showQuickSplitAddPersonDialog(
                                  context: context,
                                  existingPeople: _people,
                                  primaryColor: _primaryColor,
                                  onPersonAdded: (name) {
                                    setState(() {
                                      _people.add(name);
                                      _hasUnsavedChanges = true;
                                    });
                                  },
                                ),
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
                        return QuickSplitBillItemCard(
                          item: item,
                          people: _people,
                          formattedPrice: _formatMoney(item.price),
                          primaryColor: _primaryColor,
                          darkColor: _darkColor,
                          bgColor: _bgColor,
                          onEdit: () =>
                              _openAddOrEditItemDialog(existingItem: item),
                          onToggleAll: (selected) {
                            setState(() {
                              if (selected) {
                                item.assignedTo.addAll(_people);
                              } else {
                                item.assignedTo.clear();
                              }
                              _hasUnsavedChanges = true;
                            });
                          },
                          onTogglePerson: (person, selected) {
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
                      },
                      childCount: _items.length,
                    ),
                  ),
                ),
              if (_items.isNotEmpty)
                SliverToBoxAdapter(
                  child: QuickSplitSummarySection(
                    people: _people,
                    paidPeople: _paidPeople,
                    tipPercent: _tipPercent,
                    useCustomTipAmount: _useCustomTipAmount,
                    customTipAmount: _customTipAmount,
                    totalTip: _totalTip,
                    grandTotal: _grandTotal,
                    currencySymbol: _regionService.currencySymbol,
                    formatMoney: _formatMoney,
                    personGrandTotal: _personGrandTotal,
                    currentBillId: _currentBillId,
                    hasUnsavedChanges: _hasUnsavedChanges,
                    isSaving: _isSaving,
                    primaryColor: _primaryColor,
                    darkColor: _darkColor,
                    onSelectTipPercent: (percent) {
                      setState(() {
                        _useCustomTipAmount = false;
                        _tipPercent = percent;
                        _hasUnsavedChanges = true;
                      });
                    },
                    onTapCustomTip: _openCustomTipDialog,
                    onTapPerson: _openPersonSettlementDialog,
                    onTogglePersonPaid: _togglePersonPaid,
                    onSaveOrUpdate: _handleSaveOrUpdateBill,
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