
import 'package:flutter/material.dart';
import 'package:graph_view/presentation/screens/demographics.dart';
import 'app_state.dart';

class EnterPasswordScreen extends StatefulWidget {
  final String email;

  const EnterPasswordScreen({super.key, required this.email});

  @override
  State<EnterPasswordScreen> createState() => _EnterPasswordScreenState();
}

class _EnterPasswordScreenState extends State<EnterPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passCtrl = TextEditingController();

  bool _obscure = true;
  bool _isLoading = false;
  String? _errorMessage;

  void _continue() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    final enteredPassword = _passCtrl.text.trim();
    final registeredEmail = AppState.instance.registeredEmail;
    final registeredPassword = AppState.instance.registeredPassword;

    // ✅ CASE 1: Signup email → strict password check
    if (widget.email == registeredEmail) {
      if (enteredPassword == registeredPassword) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const DemographicsPage()),
        );
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Incorrect password';
        });
      }
    } else {
      // ✅ CASE 2: Added email → allow ANY password
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DemographicsPage()),
      );
    }
  }

  @override
  void dispose() {
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Enter Password'),
        backgroundColor: const Color(0xFF7B61FF),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Sign in as', style: TextStyle(color: Colors.grey[700])),
                const SizedBox(height: 4),
                Text(
                  widget.email,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 30),

                TextFormField(
                  controller: _passCtrl,
                  obscureText: _obscure,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscure ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () => setState(() => _obscure = !_obscure),
                    ),
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) {
                      return 'Enter your password';
                    }
                    return null;
                  },
                ),

                if (_errorMessage != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    _errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ],

                const SizedBox(height: 30),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _continue,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7B61FF),
                        ),
                        child: _isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text('Continue'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}