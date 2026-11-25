import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutStudioScreen extends StatelessWidget {
  const AboutStudioScreen({super.key});

  static const String _websiteUrl = 'https://pagstudio.app/';

  static const String _vintageOrganizerIosUrl =
      'https://apps.apple.com/gb/app/vintage-organizer/id6766122704';
  static const String _vintageOrganizerAndroidUrl =
      'https://play.google.com/store/apps/details?id=com.pagstudio.vintage_organizer';

  static const String _pantryMasterIosUrl =
      'https://apps.apple.com/gb/app/pantry-master/id6806557744';
  static const String _pantryMasterAndroidUrl =
      'https://play.google.com/store/apps/details?id=com.pagstudio.pantrymaster';

  bool get _isApplePlatform => !kIsWeb && Platform.isIOS;

  Future<void> _openExternalUrl(BuildContext context, String url) async {
    final Uri uri = Uri.parse(url);
    try {
      final bool launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open link')),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open link')),
        );
      }
    }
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

  Widget _buildStoreButton({
    required BuildContext context,
    required Color accentColor,
    required String url,
  }) {
    final bool isApple = _isApplePlatform;
    final String buttonLabel =
        isApple ? 'View on App Store' : 'Get it on Google Play';
    final IconData storeIcon =
        isApple ? Icons.apple_rounded : Icons.shop_rounded;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () => _openExternalUrl(context, url),
        icon: Icon(storeIcon, size: 20, color: Colors.white),
        label: Text(
          buttonLabel,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: accentColor,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget _buildAppCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String description,
    required String assetPath,
    required IconData fallbackIcon,
    required Color accentColor,
    required String iosUrl,
    required String androidUrl,
  }) {
    final String targetUrl = _isApplePlatform ? iosUrl : androidUrl;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _glowCardDecoration(accentColor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.3),
                    width: 1.2,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10.8),
                  child: Image.asset(
                    assetPath,
                    width: 52,
                    height: 52,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Icon(
                          fallbackIcon,
                          color: accentColor,
                          size: 28,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: accentColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: const TextStyle(
              fontSize: 13.5,
              height: 1.45,
              color: Color(0xFF475569),
            ),
          ),
          const SizedBox(height: 16),
          _buildStoreButton(
            context: context,
            accentColor: accentColor,
            url: targetUrl,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color navyAccent = Color(0xFF0F172A);
    const Color studioBlueAccent = Color(0xFF0284C7);
    const Color amberAccent = Color(0xFFD97706);
    const Color emeraldAccent = Color(0xFF10B981);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'About PaG Studio',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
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
                          width: 64,
                          height: 64,
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: studioBlueAccent.withValues(alpha: 0.28),
                              width: 1.5,
                            ),
                          ),
                          child: Image.asset(
                            'assets/images/icon_pag.png',
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                Icons.apps_rounded,
                                color: studioBlueAccent,
                                size: 32,
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'PaG Studio',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: navyAccent,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Independent Mobile & Web Studio · UK',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'PaG Studio builds practical, privacy-first apps designed to simplify everyday life. No clutter, no unnecessary sign-ups — just reliable tools crafted with care.',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: Color(0xFF334155),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () =>
                            _openExternalUrl(context, _websiteUrl),
                        icon: const Icon(
                          Icons.language_rounded,
                          size: 20,
                          color: Colors.white,
                        ),
                        label: const Text(
                          'Visit pagstudio.app',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 22, 97, 137),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            vertical: 13,
                            horizontal: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Our Other Apps',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              _buildAppCard(
                context: context,
                title: 'Vintage Organizer',
                subtitle: 'Classic Personal Organizer & Notes',
                description:
                    'A timeless digital organizer combining an address book, calendar, and a rich notebook with OCR scanning and shopping lists — built with classic craftsmanship.',
                assetPath: 'assets/images/icon_vintage.png',
                fallbackIcon: Icons.menu_book_rounded,
                accentColor: amberAccent,
                iosUrl: _vintageOrganizerIosUrl,
                androidUrl: _vintageOrganizerAndroidUrl,
              ),
              const SizedBox(height: 16),
              _buildAppCard(
                context: context,
                title: 'Pantry Master',
                subtitle: 'Smart Pantry, Shopping & Ingredient Scanner',
                description:
                    'Track household groceries, share real-time family shopping lists, and scan product barcodes or ingredient labels for instant health and safety insights.',
                assetPath: 'assets/images/icon_pantry.png',
                fallbackIcon: Icons.kitchen_rounded,
                accentColor: emeraldAccent,
                iosUrl: _pantryMasterIosUrl,
                androidUrl: _pantryMasterAndroidUrl,
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}