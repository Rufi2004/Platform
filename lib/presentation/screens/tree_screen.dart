// import 'package:flutter/material.dart';
// import 'package:graphview/GraphView.dart';
// import '../../logic/tree_builder.dart';
// import '../../data/models/tree_node_model.dart';
// import '../screens/voice_screen.dart';

// class TreeScreen extends StatefulWidget {
//   const TreeScreen({super.key});

//   @override
//   State<TreeScreen> createState() => _TreeScreenState();
// }

// class _TreeScreenState extends State<TreeScreen> {
//   Graph graph = Graph()..isTree = true;
//   final BuchheimWalkerConfiguration builder =
//       BuchheimWalkerConfiguration();

//   final Map<TreeNode, Node> nodeMap = {};
//   late final TreeNode root;

//   @override
//   void initState() {
//     super.initState();

//     root = TreeBuilder.buildTree();

//     builder
//       ..siblingSeparation = 7
//       ..levelSeparation = 11
//       ..subtreeSeparation = 7
//       ..orientation =
//           BuchheimWalkerConfiguration.ORIENTATION_LEFT_RIGHT;
//   }

//   @override
//   Widget build(BuildContext context) {
//     graph = Graph()..isTree = true;
//     _buildGraph(root);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Graph View"),
//       ),

//       body: Column(
//         children: [
//           const SizedBox(height: 20),

//           /// 🎤 CENTER MIC BUTTON
//           Center(
//             child: GestureDetector(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => const VoiceScreen(),
//                   ),
//                 );
//               },
//               child: Container(
//                 padding: const EdgeInsets.all(18),
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: const LinearGradient(
//                     colors: [
//                       Color(0xFFA1C4FD), // pastel blue
//                       Color(0xFFC2E9FB), // light sky
//                     ],
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.blue.withValues(alpha: 0.3),
//                       blurRadius: 12,
//                       spreadRadius: 2,
//                     )
//                   ],
//                 ),
//                 child: const Icon(
//                   Icons.mic,
//                   size: 40,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//           ),

//           const SizedBox(height: 20),

//           /// 🌳 GRAPH VIEW
//           Expanded(
//             child: InteractiveViewer(
//               constrained: false,
//               boundaryMargin: const EdgeInsets.all(100),
//               minScale: 0.2,
//               maxScale: 3,
//               child: GraphView(
//                 graph: graph,
//                 algorithm: BuchheimWalkerAlgorithm(
//                     builder, TreeEdgeRenderer(builder)),
//                 builder: (Node node) {
//                   final data = node.key?.value;

//                   if (data == null || data is! TreeNode) {
//                     return const SizedBox();
//                   }

//                   return _buildNode(data);
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// ✅ Build graph
//   void _buildGraph(TreeNode node) {
//     final currentNode = nodeMap[node] ?? Node.Id(node);
//     nodeMap[node] = currentNode;

//     graph.addNode(currentNode);

//     for (var child in node.children) {
//       final childNode = nodeMap[child] ?? Node.Id(child);
//       nodeMap[child] = childNode;

//       graph.addEdge(currentNode, childNode);

//       _buildGraph(child);
//     }
//   }

//   /// ✅ Node UI with branch color
//   Widget _buildNode(TreeNode node) {
//     final rootCategory = _getRootCategory(node);

//     Color bgColor;

//     switch (rootCategory.title) {
//       case "Body Health":
//         bgColor = Colors.green.shade50;
//         break;
//       case "Mental Health":
//         bgColor = Colors.purple.shade50;
//         break;
//       case "Diet":
//         bgColor = Colors.orange.shade50;
//         break;
//       case "Civic":
//         bgColor = Colors.blue.shade50;
//         break;
//       default:
//         bgColor = Colors.grey.shade50;
//     }

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       margin: const EdgeInsets.all(6),
//       constraints: const BoxConstraints(minWidth: 80),
//       decoration: BoxDecoration(
//         color: bgColor,
//         border: Border.all(color: Colors.black54, width: 1.2),
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: const [
//           BoxShadow(
//             blurRadius: 4,
//             color: Colors.black12,
//             offset: Offset(2, 2),
//           )
//         ],
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Flexible(
//             child: Text(
//               node.title,
//               style: const TextStyle(fontSize: 14),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// ✅ Find root category
//   TreeNode _getRootCategory(TreeNode target) {
//     for (var child in root.children) {
//       if (_containsNode(child, target)) {
//         return child;
//       }
//     }
//     return root;
//   }

//   bool _containsNode(TreeNode parent, TreeNode target) {
//     if (parent == target) return true;

//     for (var child in parent.children) {
//       if (_containsNode(child, target)) return true;
//     }

//     return false;
//   }
// }

import 'package:flutter/material.dart';
import 'package:graphview/GraphView.dart';
import '../../logic/tree_builder.dart';
import '../../data/models/tree_node_model.dart';
import 'voice_screen.dart';
import 'node_screen.dart'; // 👈 ADD THIS

class TreeScreen extends StatefulWidget {
  const TreeScreen({super.key});

  @override
  State<TreeScreen> createState() => _TreeScreenState();
}

class _TreeScreenState extends State<TreeScreen> {
  Graph graph = Graph()..isTree = true;
  final BuchheimWalkerConfiguration builder =
      BuchheimWalkerConfiguration();

  final Map<TreeNode, Node> nodeMap = {};
  late final TreeNode root;

  @override
  void initState() {
    super.initState();

    root = TreeBuilder.buildTree();

    builder
      ..siblingSeparation = 7
      ..levelSeparation = 11
      ..subtreeSeparation = 7
      ..orientation =
          BuchheimWalkerConfiguration.ORIENTATION_LEFT_RIGHT;
  }

  @override
  Widget build(BuildContext context) {
    graph = Graph()..isTree = true;
    _buildGraph(root);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Graph View"),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          /// 🎤 MIC BUTTON
          Center(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const VoiceScreen(),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFA1C4FD),
                      Color(0xFFC2E9FB),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withValues(alpha: 0.3),
                      blurRadius: 12,
                      spreadRadius: 2,
                    )
                  ],
                ),
                child: const Icon(
                  Icons.mic,
                  size: 40,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// 🌳 GRAPH
          Expanded(
            child: InteractiveViewer(
              constrained: false,
              boundaryMargin: const EdgeInsets.all(100),
              minScale: 0.2,
              maxScale: 3,
              child: GraphView(
                graph: graph,
                algorithm: BuchheimWalkerAlgorithm(
                    builder, TreeEdgeRenderer(builder)),
                builder: (Node node) {
                  final data = node.key?.value;

                  if (data == null || data is! TreeNode) {
                    return const SizedBox();
                  }

                  return _buildNode(data);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ✅ GRAPH BUILD
  void _buildGraph(TreeNode node) {
    final currentNode = nodeMap[node] ?? Node.Id(node);
    nodeMap[node] = currentNode;

    graph.addNode(currentNode);

    for (var child in node.children) {
      final childNode = nodeMap[child] ?? Node.Id(child);
      nodeMap[child] = childNode;

      graph.addEdge(currentNode, childNode);

      _buildGraph(child);
    }
  }

  /// ✅ NODE UI + CLICK
  Widget _buildNode(TreeNode node) {
    final rootCategory = _getRootCategory(node);

    Color bgColor;

    switch (rootCategory.title) {
      case "Body Health":
        bgColor = Colors.green.shade50;
        break;
      case "Mental Health":
        bgColor = Colors.purple.shade50;
        break;
      case "Diet":
        bgColor = Colors.orange.shade50;
        break;
      case "Civic":
        bgColor = Colors.blue.shade50;
        break;
      default:
        bgColor = Colors.grey.shade50;
    }

    final isLeaf = node.children.isEmpty; // ⭐ LEAF CHECK

    return GestureDetector(
      onTap: isLeaf
          ? () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NodeScreen(node: node),
                ),
              );
            }
          : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: bgColor,
          border: Border.all(
              color: isLeaf ? Colors.blue : Colors.black54, width: 1.5),
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [
            BoxShadow(
              blurRadius: 4,
              color: Colors.black12,
              offset: Offset(2, 2),
            )
          ],
        ),
        child: Text(
          node.title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isLeaf ? FontWeight.bold : FontWeight.normal,
            color: isLeaf ? Colors.blue : Colors.black,
          ),
        ),
      ),
    );
  }

  /// ✅ ROOT CATEGORY
  TreeNode _getRootCategory(TreeNode target) {
    for (var child in root.children) {
      if (_containsNode(child, target)) {
        return child;
      }
    }
    return root;
  }

  bool _containsNode(TreeNode parent, TreeNode target) {
    if (parent == target) return true;

    for (var child in parent.children) {
      if (_containsNode(child, target)) return true;
    }

    return false;
  }
}