import'package:flutter/material.dart';
import 'voice_to_text_screen.dart';
import '../widgets/home_card.dart';

class Home2Screen extends StatefulWidget {
  const Home2Screen({super.key});

  @override
  State<Home2Screen> createState() => _Home2ScreenState();
}

class _Home2ScreenState extends State<Home2Screen> {
  bool showVoiceScreen = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: showVoiceScreen ? const Color(0xFFF5F4FC) : Colors.white,
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: showVoiceScreen
              ? VoiceToTextScreen(
                  key: const ValueKey("voice"),
                  onBack: () {
                    setState(() => showVoiceScreen = false);
                  },
                )
              : _buildHome(),
        ),
      ),
    );
  }

  Widget _buildHome() {
    return Padding(
      key: const ValueKey("home"),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Top bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.menu, color: Colors.orange, size: 28),
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.green,
                ),
                child: const Center(
                  child: Text(
                    'Logo',
                    style: TextStyle(
                      fontSize: 9,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),

          // Cards
          Row(
            children: [
              Expanded(
                child: HomeCard(
                  icon: const Icon(
                    Icons.volume_up,
                    size: 48,
                    color: Colors.amber,
                  ),
                  title: 'Converse /\nஉரையாடு',
                  onTap: () {
                    setState(() => showVoiceScreen = true);
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: HomeCard(
                  icon: const Icon(Icons.person, size: 48),
                  title: 'Candidates',
                  onTap: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}