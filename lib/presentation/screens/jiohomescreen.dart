import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'scrollable_screen.dart';
import 'demographics.dart'; // ✅ IMPORT TREE SCREEN

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}

/// 🏠 HOME SCREEN
class JioHomeScreen extends StatefulWidget {
  const JioHomeScreen({super.key});

  @override
  State<JioHomeScreen> createState() => _JioHomeScreenState();
}

class _JioHomeScreenState extends State<JioHomeScreen> {

  /// ✅ NAVIGATION FUNCTION (UPDATED)
  void _onNavTap(String name) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const DemographicsPage(), // 🚀 NAVIGATE HERE
      ),
    );
  }

  /// 🔝 TOP BAR
  Widget buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const CircleAvatar(
            backgroundColor: Colors.blueAccent,
            child: Text("P", style: TextStyle(color: Colors.white)),
          ),
          Row(
            children: [
              _iconBtn(Icons.grid_view, "Grid"),
              _iconBtn(Icons.search, "Search"),
              _iconBtn(Icons.qr_code_scanner, "Scanner"),
              Stack(
                children: [
                  _iconBtn(Icons.notifications, "Notifications"),
                  Positioned(
                    right: 6,
                    top: 6,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Text("6",
                          style: TextStyle(fontSize: 10, color: Colors.white)),
                    ),
                  )
                ],
              ),
              const SizedBox(width: 8),
              const CircleAvatar(
                radius: 14,
                backgroundColor: Colors.deepPurple,
                child: Text("MK",
                    style: TextStyle(fontSize: 10, color: Colors.white)),
              ),
            ],
          )
        ],
      ),
    );
  }

  /// 🎉 BANNER
  Widget buildBanner() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white.withAlpha((0.6 * 255).round()),
      ),
      child: const Row(
        children: [
          Icon(Icons.rocket_launch),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              "Welcome! Explore your platform features 🚀",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
    );
  }

  Widget _iconBtn(IconData icon, String name) {
    return IconButton(
      icon: Icon(icon, color: Colors.black87),
      onPressed: () => _onNavTap(name),
    );
  }

  final List<Color> pastelColors = [
    Color(0xFFE3F2FD),
    Color(0xFFE8F5E9),
    Color(0xFFFFF3E0),
    Color(0xFFF3E5F5),
    Color(0xFFE0F7FA),
    Color(0xFFFCE4EC),
    Color(0xFFEDE7F6),
    Color(0xFFFFEBEE),
  ];

  /// ✅ CARD
  Widget buildAnimatedCard(
      String title, String subtitle, IconData icon, Color color) {
    return _AnimatedCard(
      onTap: () => _onNavTap(title), // 🚀 CLICK → TREE SCREEN
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style: const TextStyle(
                          fontSize: 12, color: Colors.black54)),
                ],
              ),
            ),
            Icon(icon, size: 28)
          ],
        ),
      ),
    );
  }

  /// 🧩 GRID
  Widget buildGrid() {
    final items = [
      ["HOME", "Fiber & AirFiber", Icons.wifi],
      ["MOBILE", "True 5G speeds", Icons.sim_card],
      ["ENTERTAINMENT", "TV, music & games", Icons.movie],
      ["FINANCE", "One-stop finance", Icons.currency_rupee],
      ["NEWS", "Live updates", Icons.newspaper],
      ["SHOPPING", "Best deals", Icons.shopping_cart],
      ["MUTUAL FUNDS", "JioBlackRock", Icons.trending_up],
      ["OFFERS", "Exclusive offers", Icons.local_offer],
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        itemCount: items.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 2.2,
        ),
        itemBuilder: (context, index) {
          final item = items[index];
          return buildAnimatedCard(
            item[0] as String,
            item[1] as String,
            item[2] as IconData,
            pastelColors[index % pastelColors.length],
          );
        },
      ),
    );
  }

  /// 🌈 EXPLORE BUTTON
  Widget buildExploreButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding:
                const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            backgroundColor: const Color(0xFFA1C4FD),
            foregroundColor: Colors.black87,
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ExploreScreen(),
              ),
            );
          },
          child: const Text(
            "Explore",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              buildTopBar(),
              buildBanner(),
              buildGrid(),
              buildExploreButton(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

/// 💫 ANIMATED CARD
class _AnimatedCard extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;

  const _AnimatedCard({required this.child, required this.onTap});

  @override
  State<_AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<_AnimatedCard> {
  double scale = 1.0;

  void _onTapDown(_) => setState(() => scale = 0.95);
  void _onTapUp(_) => setState(() => scale = 1.0);
  void _onTapCancel() => setState(() => scale = 1.0);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 120),
        child: widget.child,
      ),
    );
  }
}