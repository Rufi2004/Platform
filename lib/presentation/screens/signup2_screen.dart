import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../../data/user_data.dart';
import '../../data/models/user_model.dart';
import '../widgets/common_widgets.dart';
import 'otp2_screen.dart';

class SignupScreen extends StatefulWidget {
  final void Function(Locale) onLocaleChange;
  final bool isEnglish;

  const SignupScreen({
    super.key,
    required this.onLocaleChange,
    required this.isEnglish,
  });

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  late bool _isEnglish;

  final _nameController = TextEditingController();
  final _dobController = TextEditingController();
  final _genderController = TextEditingController();

  String? _selectedState;
  String? _selectedDistrict;
  String? _selectedZone;

  // Sample data — replace with your real lists
  final List<String> _states = ['Tamil Nadu', 'Kerala', 'Karnataka'];
  final List<String> _districts = ['Chennai', 'Coimbatore', 'Madurai'];
  final List<String> _zones = ['North', 'South', 'East', 'West'];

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

  Future<void> _submit() async {
    final user = UserModel(
      name: _nameController.text.trim(),
      dob: _dobController.text.trim(),
      gender: _genderController.text.trim(),
      state: _selectedState ?? '',
      district: _selectedDistrict ?? '',
      zone: _selectedZone ?? '',
      mobile: '',
    );

    // Save JSON to local storage
    await UserData.saveUser(user);

    if (!mounted) return;

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isEnglish ? 'Registration successful!' : 'பதிவு வெற்றிகரமாக முடிந்தது!',
        ),
      ),
    );

    // Navigate to login screen after a short delay
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => OtpScreen(
          onLocaleChange: widget.onLocaleChange,
          isEnglish: widget.isEnglish,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _dobController.dispose();
    _genderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Language toggle
              LanguageToggle(
                isEnglish: _isEnglish,
                onSelectEnglish: () => _switchLanguage(true),
                onSelectTamil: () => _switchLanguage(false),
              ),

              const SizedBox(height: 28),

              // Logo + speaker icon row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const LogoWidget(),
                  const SizedBox(width: 16),
                  Icon(
                    Icons.volume_up,
                    size: 100,
                    color: Colors.amber[700],
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Name
              _FormRow(
                label: l.name,
                child: AppTextField(controller: _nameController),
              ),
              const SizedBox(height: 16),

              // D.O.B
              _FormRow(
                label: l.dob,
                child: AppTextField(
                  controller: _dobController,
                  hint: 'DD/MM/YYYY',
                ),
              ),
              const SizedBox(height: 16),

              // Gender
              _FormRow(
                label: l.gender,
                child: AppTextField(controller: _genderController),
              ),
              const SizedBox(height: 20),

              // Location — label above the dropdowns
              Text(
                l.location,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              AppDropdown(
                label: l.enterState,
                value: _selectedState,
                items: _states,
                onChanged: (v) => setState(() => _selectedState = v),
              ),
              const SizedBox(height: 10),
              AppDropdown(
                label: l.enterDistrict,
                value: _selectedDistrict,
                items: _districts,
                onChanged: (v) => setState(() => _selectedDistrict = v),
              ),
              const SizedBox(height: 10),
              AppDropdown(
                label: l.enterZone,
                value: _selectedZone,
                items: _zones,
                onChanged: (v) => setState(() => _selectedZone = v),
              ),

              const SizedBox(height: 32),

              Center(
                child: SubmitButton(
                  label: l.submit,
                  width: 160,
                  onPressed: _submit,
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

/// Helper widget — label on the left, field on the right.
class _FormRow extends StatelessWidget {
  final String label;
  final Widget child;

  const _FormRow({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 110,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(child: child),
      ],
    );
  }
}