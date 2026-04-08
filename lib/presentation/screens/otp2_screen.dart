import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../widgets/common_widgets.dart';
import 'dashboard.dart';

class OtpScreen extends StatefulWidget {
  final void Function(Locale) onLocaleChange;
  final bool isEnglish;

  const OtpScreen({
    super.key,
    required this.onLocaleChange,
    required this.isEnglish,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  late bool _isEnglish;
  final _mobileController = TextEditingController();

  // 4 separate OTP digit controllers
  final List<TextEditingController> _otpControllers =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _otpFocus = List.generate(4, (_) => FocusNode());

  @override
  void initState() {
    super.initState();
    _isEnglish = widget.isEnglish;
  }

  void _switchLanguage(bool toEnglish) {
    setState(() => _isEnglish = toEnglish);
    widget.onLocaleChange(
      toEnglish ? const Locale('en') : const Locale('ta'),
    );
  }

  @override
  void dispose() {
    _mobileController.dispose();
    for (final c in _otpControllers) {
      c.dispose();
    }
    for (final f in _otpFocus) {
      f.dispose();
    }
    super.dispose();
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

              const SizedBox(height: 36),

              // Logo
              const Center(child: LogoWidget()),

              const SizedBox(height: 40),

              // Mobile number row
              Text(
                l.mobileNumber,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFF00),
                        border:
                            Border.all(color: Colors.black, width: 1.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextField(
                        controller: _mobileController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                        style: const TextStyle(
                            fontSize: 16, color: Colors.black),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SubmitButton(
                    label: l.submit,
                    onPressed: () {
                      // Trigger OTP send logic here
                    },
                  ),
                ],
              ),

              const SizedBox(height: 36),

              // OTP section
              Text(
                l.otp,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: List.generate(4, (i) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: SizedBox(
                      width: 52,
                      height: 56,
                      child: TextField(
                        controller: _otpControllers[i],
                        focusNode: _otpFocus[i],
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        maxLength: 1,
                        style: const TextStyle(fontSize: 20),
                        decoration: InputDecoration(
                          counterText: '',
                          filled: true,
                          fillColor: const Color(0xFFFFFF00),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                                color: Colors.black, width: 1.5),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                                color: Colors.black, width: 1.5),
                          ),
                        ),
                        onChanged: (val) {
                          if (val.isNotEmpty && i < 3) {
                            FocusScope.of(context)
                                .requestFocus(_otpFocus[i + 1]);
                          }
                        },
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 36),
              
              // Submit button for OTP verification
              Center(
                child: AppButton(
                  label: l.submit,
                  onPressed: () {
                    // Verify OTP and navigate to cart page
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DashboardPage(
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