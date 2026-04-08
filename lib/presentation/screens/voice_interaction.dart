import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:web_socket_channel/web_socket_channel.dart';

import 'login_screen.dart';

class VoiceInteractionPage extends StatefulWidget {
  const VoiceInteractionPage({super.key});

  @override
  State<VoiceInteractionPage> createState() => _VoiceInteractionPageState();
}

class _VoiceInteractionPageState extends State<VoiceInteractionPage> {
  final stt.SpeechToText _speech = stt.SpeechToText();

  WebSocketChannel? channel;

  bool _isListening = false;
  bool _isConnected = false;

  String _response = "Waiting for response...";
  String _status = "Connecting...";
  String _lastSent = "";

  final List<String> sentences = [
    "Sentence 1",
    "Sentence 2",
    "Sentence 3",
    "Sentence 4",
  ];

  @override
  void initState() {
    super.initState();
    _connectWebSocket();
  }

  // 🌐 CONNECT WEBSOCKET
  void _connectWebSocket() {
    try {
      channel = WebSocketChannel.connect(
        Uri.parse('wss://ws.postman-echo.com/raw'),
      );

      setState(() {
        _status = "Connected";
        _isConnected = true;
      });

      channel!.stream.listen(
        (message) {
          if (!mounted) return;

          setState(() {
            _response = message.toString();
          });
        },
        onError: (error) {
          setState(() {
            _status = "Error";
            _isConnected = false;
            _response = "Connection Error";
          });
        },
        onDone: () {
          setState(() {
            _status = "Disconnected";
            _isConnected = false;
          });
        },
      );
    } catch (e) {
      setState(() {
        _status = "Failed";
        _isConnected = false;
      });
    }
  }

  // 🎤 SPEECH
  void _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize();

      if (!mounted) return;

      if (available) {
        setState(() => _isListening = true);

        _speech.listen(
          onResult: (result) {
            String newText = result.recognizedWords;

            // 🔥 SEND TO WEBSOCKET
            if (_isConnected && newText.isNotEmpty && newText != _lastSent) {
              _lastSent = newText;
              channel?.sink.add(newText);
            }
          },
        );
      }
    } else {
      setState(() => _isListening = false);
      await _speech.stop();
    }
  }

  // 🔘 NAVIGATION
  void _goToLogin() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  
  // 🔄 RECONNECT
  void _reconnect() {
    channel?.sink.close();

    setState(() {
      _status = "Reconnecting...";
      _response = "Waiting for response...";
    });

    Future.delayed(const Duration(seconds: 1), _connectWebSocket);
  }

  void _showSnack(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  void dispose() {
    channel?.sink.close();
    _speech.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Voice Assistant"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _goToLogin,
        ),
        
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // 🔥 STATUS
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Status: $_status"),
                const SizedBox(width: 8),
                Icon(
                  _isConnected ? Icons.circle : Icons.circle,
                  size: 10,
                  color: _isConnected ? Colors.green : Colors.red,
                ),
              ],
            ),

            const SizedBox(height: 30),

            // 🎤 MIC BUTTON
            GestureDetector(
              onTap: _listen,
              child: CircleAvatar(
                radius: 45,
                backgroundColor: _isListening ? Colors.red : Colors.blue,
                child: const Icon(Icons.mic, color: Colors.white, size: 40),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              _isListening ? "Listening..." : "Tap to speak",
              style: const TextStyle(fontSize: 14),
            ),

            const SizedBox(height: 30),

            // 🌐 RESPONSE BOX ONLY
            Container(
              width: double.infinity,
              height: 100,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(_response, style: const TextStyle(fontSize: 16)),
            ),

            const SizedBox(height: 20),

            // 🔥 SENTENCE BUTTONS
            Column(
              children: List.generate(sentences.length, (index) {
                return Card(
                  child: ListTile(
                    title: Text(sentences[index]),
                    leading: CircleAvatar(child: Text("${index + 1}")),
                    onTap: () => _showSnack(sentences[index]),
                  ),
                );
              }),
            ),

            const SizedBox(height: 10),

            // 🔄 RECONNECT
            TextButton(onPressed: _reconnect, child: const Text("Reconnect")),
          ],
        ),
      ),
    );
  }
}