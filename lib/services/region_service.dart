
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppRegion { uk, pl, eu }

extension AppRegionDetails on AppRegion {
  String get code {
    switch (this) {
      case AppRegion.uk:
        return 'UK';
      case AppRegion.pl:
        return 'PL';
      case AppRegion.eu:
        return 'EU';
    }
  }

  String get currencyCode {
    switch (this) {
      case AppRegion.uk:
        return 'GBP';
      case AppRegion.pl:
        return 'PLN';
      case AppRegion.eu:
        return 'EUR';
    }
  }

  String get currencySymbol {
    switch (this) {
      case AppRegion.uk:
        return '£';
      case AppRegion.pl:
        return 'zł';
      case AppRegion.eu:
        return '€';
    }
  }

  String get headerBadgeText {
    switch (this) {
      case AppRegion.uk:
        return '£';
      case AppRegion.pl:
        return 'PLN';
      case AppRegion.eu:
        return '€';
    }
  }

  String get displayName {
    switch (this) {
      case AppRegion.uk:
        return 'United Kingdom (GBP)';
      case AppRegion.pl:
        return 'Polska (PLN)';
      case AppRegion.eu:
        return 'Eurozone (EUR)';
    }
  }

  String get flag {
    switch (this) {
      case AppRegion.uk:
        return '🇬🇧';
      case AppRegion.pl:
        return '🇵🇱';
      case AppRegion.eu:
        return '🇪🇺';
    }
  }
}

class RegionService extends ChangeNotifier {
  static final RegionService instance = RegionService._internal();

  RegionService._internal();

  static const String _prefKey = 'app_region';

  static const Set<String> _eurozoneCountries = {
    'AT',
    'BE',
    'CY',
    'DE',
    'EE',
    'ES',
    'FI',
    'FR',
    'GR',
    'HR',
    'IE',
    'IT',
    'LT',
    'LU',
    'LV',
    'MT',
    'NL',
    'PT',
    'SI',
    'SK',
  };

  AppRegion _region = AppRegion.uk;

  AppRegion get region => _region;
  String get currencyCode => _region.currencyCode;
  String get currencySymbol => _region.currencySymbol;
  String get headerBadgeText => _region.headerBadgeText;
  String get appSuffix => _region.code;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final String? saved = prefs.getString(_prefKey);
    if (saved != null) {
      _region = _fromCode(saved);
    } else {
      _region = _detectDefaultRegion();
    }
    notifyListeners();
  }

  Future<void> setRegion(AppRegion newRegion) async {
    if (_region == newRegion) return;
    _region = newRegion;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, newRegion.code);
  }

  AppRegion _fromCode(String code) {
    switch (code.toUpperCase()) {
      case 'PL':
        return AppRegion.pl;
      case 'EU':
        return AppRegion.eu;
      case 'UK':
      default:
        return AppRegion.uk;
    }
  }

  AppRegion _detectDefaultRegion() {
    final String? countryCode =
        PlatformDispatcher.instance.locale.countryCode?.toUpperCase();
    if (countryCode == 'PL') {
      return AppRegion.pl;
    }
    if (countryCode != null && _eurozoneCountries.contains(countryCode)) {
      return AppRegion.eu;
    }
    return AppRegion.uk;
  }

  String formatAmount(double amount, {String? currencyCodeOverride}) {
    final String code =
        (currencyCodeOverride ?? _region.currencyCode).toUpperCase();
    final bool isZero = amount.abs() < 0.005;
    final bool isNegative = !isZero && amount < 0;
    final double absVal = isZero ? 0.0 : amount.abs();
    final String sign = isNegative ? '-' : '';

    if (code == 'PLN') {
      final String formatted = absVal.toStringAsFixed(2).replaceAll('.', ',');
      return '$sign$formatted zł';
    }
    if (code == 'EUR') {
      final String formatted = absVal.toStringAsFixed(2).replaceAll('.', ',');
      return '$sign$formatted €';
    }
    final String formatted = absVal.toStringAsFixed(2);
    return '$sign£$formatted';
  }
}