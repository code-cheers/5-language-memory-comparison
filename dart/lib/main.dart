class Node {
  Node? left;
  Node? right;

  Node({this.left, this.right});
}

Node bottomUpTree(int depth) {
  if (depth <= 0) {
    return Node();
  }
  return Node(left: bottomUpTree(depth - 1), right: bottomUpTree(depth - 1));
}

int itemCheck(Node? node) {
  if (node?.left == null) {
    return 1;
  }
  return 1 + itemCheck(node!.left) + itemCheck(node.right);
}

const int minDepth = 4;

void main(List<String> args) {
  int maxDepth = 5;
  if (args.isNotEmpty) {
    maxDepth = int.tryParse(args[0]) ?? 5;
  }

  if (minDepth + 2 > maxDepth) {
    maxDepth = minDepth + 2;
  }
  int stretchDepth = maxDepth + 1;

  int check = itemCheck(bottomUpTree(stretchDepth));
  print('stretch tree of depth $stretchDepth\t check: $check');

  Node longLivedTree = bottomUpTree(maxDepth);

  for (int depth = minDepth; depth <= maxDepth; depth += 2) {
    int iterations = 1 << (maxDepth - depth + minDepth);
    check = 0;

    for (int i = 1; i <= iterations; i++) {
      check += itemCheck(bottomUpTree(depth));
    }
    print('$iterations\t trees of depth $depth\t check: $check');
  }
  print(
    'long lived tree of depth $maxDepth\t check: ${itemCheck(longLivedTree)}',
  );
}
