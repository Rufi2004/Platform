import 'package:flutter/material.dart';
import '../../data/models/tree_node_model.dart';
import 'node_widget.dart';

class TreeViewWidget extends StatelessWidget {
  final TreeNode node;

  const TreeViewWidget({super.key, required this.node});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        NodeWidget(title: node.title),

        if (node.children.isNotEmpty)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: node.children
                .map((child) => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TreeViewWidget(node: child), // 🔥 recursion
                    ))
                .toList(),
          ),
      ],
    );
  }
}