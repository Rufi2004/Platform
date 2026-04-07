import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'splash_screen.dart'; // 👈 ADD THIS

class VoiceToTextScreen extends StatefulWidget {
  final VoidCallback onBack;

  const VoiceToTextScreen({super.key, required this.onBack});

  @override
  State<VoiceToTextScreen> createState() => _VoiceToTextScreenState();
}

class _VoiceToTextScreenState extends State<VoiceToTextScreen> {
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _isListening = false;
  String _transcribedText = 'Tap the mic and start speaking...';

  final List<String> _savedSentences = [
    'This is my first sentence',
    'This is my second sentence',
    'This is my third sentence',
    'This is my fourth sentence',
    'This is my fifth sentence',
  ];

  Future<void> _toggleListening() async {
    if (!_isListening) {
      bool available = await _speech.initialize();
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(
          onResult: (result) {
            setState(() {
              _transcribedText = result.recognizedWords;
            });
          },
        );
      }
    } else {
      _speech.stop();

      if (_transcribedText.isNotEmpty &&
          _transcribedText != 'Tap the mic and start speaking...') {
        setState(() => _savedSentences.insert(0, _transcribedText));
      }

      setState(() => _isListening = false);
    }
  }

  void _navigateToSplash(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const SplashScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          /// 🔙 BACK + TITLE
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => _navigateToSplash(context),
              ),
              const Text(
                'Voice to Text',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// 🎤 MIC
          GestureDetector(
            onTap: _toggleListening,
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _isListening ? Colors.red : Colors.blue,
              ),
              child: const Icon(Icons.mic, color: Colors.white, size: 32),
            ),
          ),

          const SizedBox(height: 16),

          /// 📝 TEXT
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            constraints: const BoxConstraints(minHeight: 160),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(_transcribedText),
          ),

          const SizedBox(height: 20),

          /// 🔘 BUTTON → SPLASH
          ElevatedButton(
            onPressed: () => _navigateToSplash(context),
            child: const Text('Go to Home Page'),
          ),

          const SizedBox(height: 20),

          /// 📋 LIST
          Expanded(
            child: ListView.builder(
              itemCount: _savedSentences.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(_savedSentences[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}