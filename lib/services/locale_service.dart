import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLanguageOption {
  final String code;
  final String nativeName;
  final String flag;

  const AppLanguageOption({
    required this.code,
    required this.nativeName,
    required this.flag,
  });
}

class LocaleService extends ChangeNotifier {
  static final LocaleService instance = LocaleService._internal();

  LocaleService._internal();

  static const String _prefKey = 'app_language_code';

  static const List<AppLanguageOption> supportedLanguages = [
    AppLanguageOption(code: 'en', nativeName: 'English', flag: '🇬🇧'),
    AppLanguageOption(code: 'pl', nativeName: 'Polski', flag: '🇵🇱'),
    AppLanguageOption(code: 'de', nativeName: 'Deutsch', flag: '🇩🇪'),
    AppLanguageOption(code: 'fr', nativeName: 'Français', flag: '🇫🇷'),
    AppLanguageOption(code: 'es', nativeName: 'Español', flag: '🇪🇸'),
    AppLanguageOption(code: 'it', nativeName: 'Italiano', flag: '🇮🇹'),
    AppLanguageOption(code: 'pt', nativeName: 'Português', flag: '🇵🇹'),
    AppLanguageOption(code: 'nl', nativeName: 'Nederlands', flag: '🇳🇱'),
  ];

  String? _languageCode;

  String? get languageCode => _languageCode;
  Locale? get locale => _languageCode == null ? null : Locale(_languageCode!);

  AppLanguageOption get currentOption {
    final String effectiveCode =
        _languageCode ?? _resolveSystemLanguageCode();
    return supportedLanguages.firstWhere(
      (opt) => opt.code == effectiveCode,
      orElse: () => supportedLanguages.first,
    );
  }

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final String? saved = prefs.getString(_prefKey);
    if (saved != null &&
        supportedLanguages.any((opt) => opt.code == saved)) {
      _languageCode = saved;
    } else {
      _languageCode = null;
    }
    notifyListeners();
  }

  Future<void> setLanguage(String? code) async {
    final String? normalized =
        (code == null || !supportedLanguages.any((opt) => opt.code == code))
            ? null
            : code;
    if (_languageCode == normalized) return;
    _languageCode = normalized;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    if (normalized == null) {
      await prefs.remove(_prefKey);
    } else {
      await prefs.setString(_prefKey, normalized);
    }
  }

  String _resolveSystemLanguageCode() {
    final String sysCode =
        WidgetsBinding.instance.platformDispatcher.locale.languageCode
            .toLowerCase();
    if (supportedLanguages.any((opt) => opt.code == sysCode)) {
      return sysCode;
    }
    return 'en';
  }
}