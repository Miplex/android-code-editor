import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/models/file_node.dart';

class ExplorerNotifier extends StateNotifier<List<FileNode>> {
  ExplorerNotifier() : super(_initialSampleTree);

  static final List<FileNode> _initialSampleTree = [
    const FileNode(
      path: '/workspace/lib',
      name: 'lib',
      isDirectory: true,
      isExpanded: true,
      children: [
        FileNode(
            path: '/workspace/lib/main.dart',
            name: 'main.dart',
            isDirectory: false),
        FileNode(
            path: '/workspace/lib/app.dart',
            name: 'app.dart',
            isDirectory: false),
      ],
    ),
    const FileNode(
      path: '/workspace/test',
      name: 'test',
      isDirectory: true,
      isExpanded: false,
      children: [
        FileNode(
            path: '/workspace/test/widget_test.dart',
            name: 'widget_test.dart',
            isDirectory: false),
      ],
    ),
    const FileNode(
        path: '/workspace/pubspec.yaml',
        name: 'pubspec.yaml',
        isDirectory: false),
    const FileNode(
        path: '/workspace/README.md', name: 'README.md', isDirectory: false),
  ];

  void toggleNode(String path) {
    state = _toggleNodeRecursive(state, path);
  }

  List<FileNode> _toggleNodeRecursive(List<FileNode> nodes, String targetPath) {
    return nodes.map((node) {
      if (node.path == targetPath) {
        return node.copyWith(isExpanded: !node.isExpanded);
      }
      if (node.children != null) {
        return node.copyWith(
            children: _toggleNodeRecursive(node.children!, targetPath));
      }
      return node;
    }).toList();
  }

  void createFile(String parentPath, String fileName) {
    final newNode = FileNode(
      path: '$parentPath/$fileName',
      name: fileName,
      isDirectory: false,
    );
    state = _addNodeRecursive(state, parentPath, newNode);
  }

  void createFolder(String parentPath, String folderName) {
    final newNode = FileNode(
      path: '$parentPath/$folderName',
      name: folderName,
      isDirectory: true,
      isExpanded: true,
      children: [],
    );
    state = _addNodeRecursive(state, parentPath, newNode);
  }

  List<FileNode> _addNodeRecursive(
      List<FileNode> nodes, String parentPath, FileNode newNode) {
    return nodes.map((node) {
      if (node.path == parentPath && node.isDirectory) {
        final List<FileNode> updatedChildren = [
          ...(node.children ?? []),
          newNode
        ];
        return node.copyWith(children: updatedChildren, isExpanded: true);
      }
      if (node.children != null) {
        return node.copyWith(
            children: _addNodeRecursive(node.children!, parentPath, newNode));
      }
      return node;
    }).toList();
  }

  void deleteNode(String path) {
    state = _deleteNodeRecursive(state, path);
  }

  List<FileNode> _deleteNodeRecursive(List<FileNode> nodes, String targetPath) {
    final filtered = <FileNode>[];
    for (final node in nodes) {
      if (node.path == targetPath) {
        continue;
      }
      if (node.children != null) {
        filtered.add(node.copyWith(
            children: _deleteNodeRecursive(node.children!, targetPath)));
      } else {
        filtered.add(node);
      }
    }
    return filtered;
  }
}

final explorerProvider =
    StateNotifierProvider<ExplorerNotifier, List<FileNode>>((ref) {
  return ExplorerNotifier();
});
