import 'package:flutter/material.dart';
import 'login_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final ScrollController _controller = ScrollController();

  final List<Map<String, dynamic>> cards = [
    {'title': 'Mountain', 'color': Colors.deepPurple, 'icon': Icons.terrain},
    {'title': 'Music', 'color': Colors.pink, 'icon': Icons.music_note},
    {'title': 'Tech', 'color': Colors.teal, 'icon': Icons.memory},
    {'title': 'Food', 'color': Colors.orange, 'icon': Icons.fastfood},
    {'title': 'Sports', 'color': Colors.blue, 'icon': Icons.sports},
    {'title': 'Fashion', 'color': Colors.redAccent, 'icon': Icons.checkroom},
    {'title': 'Ocean', 'color': Colors.cyan, 'icon': Icons.water},
    {'title': 'Startup', 'color': Colors.indigo, 'icon': Icons.rocket_launch},
  ];

  void scrollLeft() {
    _controller.animateTo(
      _controller.offset - 160,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void scrollRight() {
    _controller.animateTo(
      _controller.offset + 160,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Logout"),
          content: const Text("Are you sure you want to logout?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔝 Top Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    "Discover",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.logout),
                    onPressed: showLogoutDialog,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 🏷️ Title + Subtitle
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Featured Categories",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Use arrows to browse the cards",
                    style: TextStyle(fontSize: 13, color: Colors.black45),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 🎯 Cards Section
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios),
                    onPressed: scrollLeft,
                  ),

                  SizedBox(
                    height: 230,
                    width: 240,
                    child: ListView.builder(
                      controller: _controller,
                      scrollDirection: Axis.horizontal,
                      itemCount: cards.length,
                      itemBuilder: (context, index) {
                        final card = cards[index];

                        return Container(
                          width: 160,
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: card['color'],
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(card['icon'], size: 40, color: Colors.white),
                              const SizedBox(height: 10),
                              Text(
                                card['title'],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  IconButton(
                    icon: const Icon(Icons.arrow_forward_ios),
                    onPressed: scrollRight,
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