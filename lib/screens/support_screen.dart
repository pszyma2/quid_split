import 'dart:async';
import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import '../l10n/app_localizations.dart';

class _TipOption {
  final String productId;
  final String title;
  final String subtitle;
  final String fallbackPrice;
  final IconData icon;
  final Color accentColor;

  const _TipOption({
    required this.productId,
    required this.title,
    required this.subtitle,
    required this.fallbackPrice,
    required this.icon,
    required this.accentColor,
  });
}

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  static const Set<String> _productIds = {
    'quidsplit_tip_coffee',
    'quidsplit_tip_pint',
    'quidsplit_tip_meal',
  };

  final InAppPurchase _iap = InAppPurchase.instance;
  late final StreamSubscription<List<PurchaseDetails>> _subscription;

  Map<String, ProductDetails> _storeProducts = {};
  bool _isStoreAvailable = false;
  bool _isLoadingProducts = true;
  String? _purchasingProductId;

  List<_TipOption> _buildTipOptions(AppLocalizations l10n) {
    return [
      _TipOption(
        productId: 'quidsplit_tip_coffee',
        title: l10n.supportTipCoffeeTitle,
        subtitle: l10n.supportTipCoffeeSubtitle,
        fallbackPrice: '£2.99',
        icon: Icons.coffee_rounded,
        accentColor: const Color(0xFF0284C7),
      ),
      _TipOption(
        productId: 'quidsplit_tip_pint',
        title: l10n.supportTipPintTitle,
        subtitle: l10n.supportTipPintSubtitle,
        fallbackPrice: '£4.99',
        icon: Icons.sports_bar_rounded,
        accentColor: const Color(0xFFD97706),
      ),
      _TipOption(
        productId: 'quidsplit_tip_meal',
        title: l10n.supportTipMealTitle,
        subtitle: l10n.supportTipMealSubtitle,
        fallbackPrice: '£14.99',
        icon: Icons.restaurant_rounded,
        accentColor: const Color(0xFF10B981),
      ),
    ];
  }

  @override
  void initState() {
    super.initState();
    _subscription = _iap.purchaseStream.listen(
      _onPurchaseUpdated,
      onDone: () => _subscription.cancel(),
      onError: (_) {
        if (mounted) {
          setState(() => _purchasingProductId = null);
        }
      },
    );
    _initStore();
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  Future<void> _initStore() async {
    try {
      final bool available = await _iap.isAvailable();
      if (!available) {
        if (mounted) {
          setState(() {
            _isStoreAvailable = false;
            _isLoadingProducts = false;
          });
        }
        return;
      }

      final ProductDetailsResponse response =
          await _iap.queryProductDetails(_productIds);

      final Map<String, ProductDetails> loaded = {};
      for (final ProductDetails product in response.productDetails) {
        loaded[product.id] = product;
      }

      if (mounted) {
        setState(() {
          _isStoreAvailable = true;
          _storeProducts = loaded;
          _isLoadingProducts = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _isStoreAvailable = false;
          _isLoadingProducts = false;
        });
      }
    }
  }

  Future<void> _onPurchaseUpdated(
    List<PurchaseDetails> purchaseDetailsList,
  ) async {
    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      if (purchaseDetails.status == PurchaseStatus.pending) {
        if (mounted) {
          setState(() => _purchasingProductId = purchaseDetails.productID);
        }
      } else {
        if (purchaseDetails.status == PurchaseStatus.error) {
          if (mounted) {
            final l10n = AppLocalizations.of(context)!;
            setState(() => _purchasingProductId = null);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.supportPurchaseError),
              ),
            );
          }
        } else if (purchaseDetails.status == PurchaseStatus.canceled) {
          if (mounted) {
            setState(() => _purchasingProductId = null);
          }
        } else if (purchaseDetails.status == PurchaseStatus.purchased ||
            purchaseDetails.status == PurchaseStatus.restored) {
          if (mounted) {
            setState(() => _purchasingProductId = null);
            _showThankYouDialog();
          }
        }

        if (purchaseDetails.pendingCompletePurchase) {
          await _iap.completePurchase(purchaseDetails);
        }
      }
    }
  }

  Future<void> _buyTip(_TipOption option) async {
    if (_purchasingProductId != null) {
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    final ProductDetails? product = _storeProducts[option.productId];
    if (!_isStoreAvailable || product == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.supportStoreNotReady),
        ),
      );
      return;
    }

    setState(() => _purchasingProductId = option.productId);

    final PurchaseParam purchaseParam = PurchaseParam(
      productDetails: product,
    );

    try {
      await _iap.buyConsumable(
        purchaseParam: purchaseParam,
        autoConsume: true,
      );
    } catch (_) {
      if (mounted) {
        setState(() => _purchasingProductId = null);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.supportCheckoutError),
          ),
        );
      }
    }
  }

  void _showThankYouDialog() {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(
              Icons.favorite_rounded,
              color: Color(0xFFEF4444),
              size: 26,
            ),
            const SizedBox(width: 10),
            Text(
              l10n.supportThankYouTitle,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Text(
          l10n.supportThankYouMessage,
          style: const TextStyle(fontSize: 14.5, height: 1.45),
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0F172A),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.supportYouAreWelcome),
          ),
        ],
      ),
    );
  }

  BoxDecoration _glowCardDecoration(Color accentColor) {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: accentColor.withValues(alpha: 0.35),
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: accentColor.withValues(alpha: 0.14),
          blurRadius: 14,
          offset: const Offset(0, 5),
        ),
      ],
    );
  }

  Widget _buildTipCard(_TipOption option) {
    final ProductDetails? storeProduct = _storeProducts[option.productId];
    final String displayPrice = storeProduct?.price ?? option.fallbackPrice;
    final bool isThisPurchasing = _purchasingProductId == option.productId;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: _glowCardDecoration(option.accentColor),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _purchasingProductId == null ? () => _buyTip(option) : null,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: option.accentColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    option.icon,
                    color: option.accentColor,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        option.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        option.subtitle,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: option.accentColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: isThisPurchasing
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          displayPrice,
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const Color navyAccent = Color(0xFF0F172A);
    const Color studioBlueAccent = Color(0xFF0284C7);
    final List<_TipOption> tipOptions = _buildTipOptions(l10n);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(
          l10n.supportTitle,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: navyAccent,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(22),
                decoration: _glowCardDecoration(studioBlueAccent),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: studioBlueAccent.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.volunteer_activism_rounded,
                            color: studioBlueAccent,
                            size: 26,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            l10n.supportNoAdsTitle,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: navyAccent,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      l10n.supportParagraph1,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: Color(0xFF334155),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      l10n.supportParagraph2,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: Color(0xFF334155),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                l10n.supportChooseTip,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              if (_isLoadingProducts)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                ...tipOptions.map(_buildTipCard),
              const SizedBox(height: 8),
              Text(
                l10n.supportDisclaimer,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.4,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}