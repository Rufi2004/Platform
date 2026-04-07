class TreeNode {
  final String title;
  final List<TreeNode> children;

  TreeNode({
    required this.title,
    required this.children,
  });

  factory TreeNode.fromJson(Map<String, dynamic> json) {
    return TreeNode(
      title: json['title'],
      children: (json['children'] ?? [])
          .map<TreeNode>((e) => TreeNode.fromJson(e))
          .toList(),
    );
  }
}