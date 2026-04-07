
import 'package:flutter/material.dart';
import 'enter_password_screen.dart';
import 'add_email_screen.dart';

class GoogleLoginScreen extends StatefulWidget {
  final String? email; // optional now

  const GoogleLoginScreen({super.key, this.email});

  @override
  State<GoogleLoginScreen> createState() => _GoogleLoginScreenState();
}

class _GoogleLoginScreenState extends State<GoogleLoginScreen> {
  final List<String> _accounts = [];

  @override
  void initState() {
    super.initState();

    // ✅ Add only if signup email exists
    if (widget.email != null && widget.email!.isNotEmpty) {
      _accounts.add(widget.email!);
    }
  }

  void _addAccount() async {
    final newEmail = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const AddEmailScreen()),
    );

    if (newEmail != null && newEmail.isNotEmpty) {
      setState(() {
        _accounts.add(newEmail);
      });
    }
  }

  void _selectAccount(String email) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EnterPasswordScreen(email: email)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in with Google')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Choose an account',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: ListView(
                children: [
                  // ✅ Show accounts only if available
                  ..._accounts.map(
                    (e) => ListTile(
                      leading: const Icon(Icons.account_circle, size: 40),
                      title: Text(e),
                      onTap: () => _selectAccount(e),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // ✅ Always show add account
                  ListTile(
                    leading: const Icon(
                      Icons.add_circle_outline,
                      size: 40,
                      color: Colors.blue,
                    ),
                    title: const Text(
                      'Add another account',
                      style: TextStyle(color: Colors.blue),
                    ),
                    onTap: _addAccount,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}