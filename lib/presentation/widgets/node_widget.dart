import 'package:flutter/material.dart';

class NodeWidget extends StatelessWidget {
  final String title;

  const NodeWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blue),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(title, textAlign: TextAlign.center),
    );
  }
}