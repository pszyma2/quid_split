import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../l10n/app_localizations.dart';
import 'home_screen.dart';
import 'terms_screen.dart';

class AppLockScreen extends StatefulWidget {
  const AppLockScreen({super.key});

  @override
  State<AppLockScreen> createState() => _AppLockScreenState();
}

class _AppLockScreenState extends State<AppLockScreen> {
  final LocalAuthentication auth = LocalAuthentication();
  bool _isAuthenticating = false;
  bool _initialized = false;
  String _authStatus = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      final l10n = AppLocalizations.of(context)!;
      _authStatus = l10n.lockSecuredConnection;
      _authenticate();
    }
  }

  Future<void> _authenticate() async {
    final l10n = AppLocalizations.of(context)!;
    bool authenticated = false;
    try {
      setState(() {
        _isAuthenticating = true;
        _authStatus = l10n.lockAuthenticating;
      });

      authenticated = await auth.authenticate(
        localizedReason: l10n.lockLocalizedReason,
      );
    } catch (e) {
      debugPrint('Error authenticating: $e');
      if (mounted) {
        setState(() {
          _isAuthenticating = false;
          _authStatus = l10n.lockAuthError;
        });
      }
      return;
    }

    if (authenticated && mounted) {
      await _checkTermsAndNavigate();
    } else if (mounted) {
      setState(() {
        _isAuthenticating = false;
        _authStatus = l10n.lockAuthFailed;
      });
    }
  }

  Future<void> _checkTermsAndNavigate() async {
    bool hasAcceptedTerms = false;

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final doc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get()
            .timeout(const Duration(seconds: 5));
        final data = doc.data();
        hasAcceptedTerms = data?['termsAccepted'] == true;
      }
    } catch (e) {
      debugPrint('Error checking terms acceptance: $e');
    }

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            hasAcceptedTerms ? const HomeScreen() : const TermsScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_outline, size: 80, color: Color(0xFF10B981)),
            const SizedBox(height: 24),
            Text(
              l10n.lockTitle,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _authStatus,
              style: const TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 40),
            if (_isAuthenticating)
              const CircularProgressIndicator(color: Color(0xFF10B981))
            else
              ElevatedButton.icon(
                onPressed: _authenticate,
                icon: const Icon(Icons.fingerprint, color: Colors.white),
                label: Text(
                  l10n.lockUnlockButton,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}