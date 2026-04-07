import 'package:flutter/material.dart';
import 'package:graph_view/presentation/screens/home_screen.dart';
import 'package:graph_view/presentation/screens/login_screen.dart';


class LockScreen extends StatelessWidget {
  final void Function(Locale) onLocaleChange;

  const LockScreen({super.key, required this.onLocaleChange});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock, size: 80, color: Colors.orange),
              const SizedBox(height: 20),

              const Text(
                "Choose Login Method",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              /// 🔘 LOGIN 1 BUTTON
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.blueAccent,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LoginScreen(onLocaleChange: onLocaleChange),
                    ),
                  );
                },
                child: const Text(
                  "Login 1",
                  style: TextStyle(fontSize: 16),
                ),
              ),

              const SizedBox(height: 20),

              /// 🔘 LOGIN 2 BUTTON
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.green,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HomeScreen(onLocaleChange: onLocaleChange),
                    ),
                  );
                },
                child: const Text(
                  "Login 2",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}