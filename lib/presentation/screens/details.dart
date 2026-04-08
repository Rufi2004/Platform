import 'package:flutter/material.dart';
import '../../data/models/tree_node_model.dart';

class DetailsPage extends StatelessWidget {
  final TreeNode node;

  const DetailsPage({super.key, required this.node});

  /// 🧠 DESCRIPTION MAP (CLEAN & SCALABLE)
  static const Map<String, String> descriptions = {
    "Exercise":
        "Regular exercise improves physical fitness, boosts mental health, and helps prevent chronic diseases.",

    "Meditation":
        "Meditation helps reduce stress, improve focus, and promotes emotional well-being.",

    "Healthy Diet":
        "A balanced diet provides essential nutrients needed for growth, energy, and overall health.",

    "Sleep":
        "Good sleep is essential for body recovery, brain function, and emotional balance.",
  };

  /// 📄 GET DESCRIPTION
  String getDescription(String title) {
    return descriptions[title] ??
        "This topic is important for improving your overall lifestyle and well-being. Explore more to gain deeper knowledge.";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(node.title),

        /// 🔙 BACK BUTTON → TREE SCREEN
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // 👈 goes back to TreeScreen
          },
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🧠 TITLE
            Text(
              node.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            /// 📄 DESCRIPTION
            Text(
              getDescription(node.title),
              style: const TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}