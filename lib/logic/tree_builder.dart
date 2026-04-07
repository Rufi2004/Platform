import '../data/models/tree_node_model.dart';
import '../data/local/tree_data.dart';

class TreeBuilder {
  static TreeNode buildTree() {
    return TreeNode.fromJson(treeData);
  }
}