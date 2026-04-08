import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../widgets/common_widgets.dart';
import 'home2_screen.dart';
import 'demographics.dart'; // 👈 ADD THIS

class DashboardPage extends StatefulWidget {
  final void Function(Locale) onLocaleChange;
  final bool isEnglish;

  const DashboardPage({
    super.key,
    required this.onLocaleChange,
    this.isEnglish = true,
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late bool _isEnglish;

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

  /// 🔝 HEADER
  Widget buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Icon(Icons.menu, size: 28, color: Colors.orange),
          CircleAvatar(child: Text("G"))
        ],
      ),
    );
  }

  /// 🔊 TOP ACTIONS
  Widget buildTopActions(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          actionItem(Icons.volume_up, t.converse),
          actionItem(Icons.lightbulb, t.todayQuestion),
          actionItem(Icons.chat, t.candidatesResponse),
        ],
      ),
    );
  }

  Widget actionItem(IconData icon, String title) {
    return Column(
      children: [
        Icon(icon, size: 30, color: Colors.orange),
        const SizedBox(height: 6),
        Text(title, style: const TextStyle(fontSize: 12))
      ],
    );
  }

  /// 🎨 COLORS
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

  /// 🧩 GRID (UPDATED WITH NAVIGATION)
  Widget buildGrid(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    final items = [
      [t.home, t.homeSub, Icons.wifi],
      [t.mobile, t.mobileSub, Icons.sim_card],
      [t.entertainment, t.entSub, Icons.movie],
      [t.finance, t.financeSub, Icons.currency_rupee],
      [t.news, t.newsSub, Icons.newspaper],
      [t.shopping, t.shoppingSub, Icons.shopping_cart],
      [t.mutual, t.mutualSub, Icons.trending_up],
      [t.offers, t.offersSub, Icons.local_offer],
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

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const DemographicsPage(),
                ),
              );
            },
            child: buildCard(
              item[0] as String,
              item[1] as String,
              item[2] as IconData,
              pastelColors[index],
            ),
          );
        },
      ),
    );
  }

  Widget buildCard(
      String title, String subtitle, IconData icon, Color color) {
    return Container(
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
    );
  }

  /// 🔘 TOGGLE UI BUTTON
  Widget buildToggleButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          backgroundColor: Colors.orange,
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const Home2Screen(),
            ),
          );
        },
        child: const Text(
          "Toggle UI",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// 🌐 LANGUAGE TOGGLE
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: LanguageToggle(
                  isEnglish: _isEnglish,
                  onSelectEnglish: () => _switchLanguage(true),
                  onSelectTamil: () => _switchLanguage(false),
                ),
              ),

              buildHeader(),

              /// 📝 TITLE
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  t.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              buildTopActions(context),
              buildGrid(context),

              buildToggleButton(),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}