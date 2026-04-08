import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../widgets/common_widgets.dart';
import 'profile.dart';

class OptPage extends StatefulWidget {
  final void Function(Locale) onLocaleChange;
  final bool isEnglish;

  const OptPage({
    super.key,
    required this.onLocaleChange,
    this.isEnglish = true,
  });

  @override
  State<OptPage> createState() => _OptPageState();
}

class _OptPageState extends State<OptPage> {
  late bool _isEnglish;
  final _mobileController = TextEditingController();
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
              LanguageToggle(
                isEnglish: _isEnglish,
                onSelectEnglish: () => _switchLanguage(true),
                onSelectTamil: () => _switchLanguage(false),
              ),

              const SizedBox(height: 36),
              const Center(child: LogoWidget()),
              const SizedBox(height: 40),

              Text(
                l.mobileNumber,
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold),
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
                        border: Border.all(
                            color: Colors.black, width: 1.5),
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
                    onPressed: () {},
                  ),
                ],
              ),

              const SizedBox(height: 36),

              Text(
                l.otp,
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Row(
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

              const SizedBox(height: 24),

              Center(
                child: SubmitButton(
                  label: l.submit,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProfilePage(
                          onLocaleChange: widget.onLocaleChange,
                          isEnglish: widget.isEnglish,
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