import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../widgets/common_widgets.dart';
import 'otp2_screen.dart';
import 'signup2_screen.dart';

class HomeScreen extends StatefulWidget {
  final void Function(Locale) onLocaleChange;

  const HomeScreen({super.key, required this.onLocaleChange});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isEnglish = true;

  void _switchLanguage(bool toEnglish) {
    setState(() => _isEnglish = toEnglish);
    widget.onLocaleChange(
      toEnglish ? const Locale('en') : const Locale('ta'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Language toggle
              LanguageToggle(
                isEnglish: _isEnglish,
                onSelectEnglish: () => _switchLanguage(true),
                onSelectTamil: () => _switchLanguage(false),
              ),

              const SizedBox(height: 40),

              // Logo centered
              const Center(child: LogoWidget()),

              const SizedBox(height: 48),

              // New user section
              Center(
                child: Text(
                  l.newUser,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: AppButton(
                  label: l.signUp,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SignupScreen(
                          onLocaleChange: widget.onLocaleChange,
                          isEnglish: _isEnglish,
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 40),

              // Existing user section
              Center(
                child: Text(
                  l.existingUser,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: AppButton(
                  label: l.login,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => OtpScreen(
                          onLocaleChange: widget.onLocaleChange,
                          isEnglish: _isEnglish,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}