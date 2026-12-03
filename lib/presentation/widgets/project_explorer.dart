import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/explorer_controller.dart';
import '../../application/editor_tabs_controller.dart';
import '../../domain/models/file_node.dart';

class ProjectExplorer extends ConsumerWidget {
  const ProjectExplorer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nodes = ref.watch(explorerProvider);
    const workspaceName = 'codelite_mobile';

    return Container(
      width: 260,
      color: Theme.of(context).cardColor.withValues(alpha: 0.5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                const Icon(Icons.folder_open, size: 16),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    workspaceName.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.note_add_outlined, size: 16),
                  onPressed: () => _showCreateDialog(context, ref, '/workspace', isFolder: false),
                  tooltip: 'New File',
                  constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                  padding: EdgeInsets.zero,
                ),
                IconButton(
                  icon: const Icon(Icons.create_new_folder_outlined, size: 16),
                  onPressed: () => _showCreateDialog(context, ref, '/workspace', isFolder: true),
                  tooltip: 'New Folder',
                  constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              itemCount: nodes.length,
              itemBuilder: (context, index) {
                return _FileNodeItem(node: nodes[index], depth: 0);
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showCreateDialog(BuildContext context, WidgetRef ref, String parentPath, {required bool isFolder}) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isFolder ? 'Create New Folder' : 'Create New File'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(hintText: isFolder ? 'Folder name' : 'file_name.dart'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final name = controller.text.trim();
              if (name.isNotEmpty) {
                if (isFolder) {
                  ref.read(explorerProvider.notifier).createFolder(parentPath, name);
                } else {
                  ref.read(explorerProvider.notifier).createFile(parentPath, name);
                }
              }
              Navigator.pop(context);
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }
}

class _FileNodeItem extends ConsumerWidget {
  final FileNode node;
  final int depth;

  const _FileNodeItem({required this.node, required this.depth});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeTab = ref.watch(editorTabsProvider).activeTab;
    final isSelected = activeTab?.path == node.path;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () {
            if (node.isDirectory) {
              ref.read(explorerProvider.notifier).toggleNode(node.path);
            } else {
              final ext = node.name.split('.').last;
              ref.read(editorTabsProvider.notifier).openTab(
                node.path,
                node.name,
                ext,
                content: '// Content of ${node.name}\n// CodeLite Mobile Project File',
              );
            }
          },
          child: Container(
            padding: EdgeInsets.only(left: 12.0 + (depth * 16.0), right: 8.0, top: 4.0, bottom: 4.0),
            color: isSelected ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.15) : Colors.transparent,
            child: Row(
              children: [
                Icon(
                  node.isDirectory
                      ? (node.isExpanded ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_right)
                      : _getFileIcon(node.name),
                  size: 16,
                  color: node.isDirectory ? Colors.grey : _getFileColor(node.name),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    node.name,
                    style: TextStyle(
                      fontSize: 13,
                      color: isSelected ? Theme.of(context).colorScheme.primary : null,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (!node.isDirectory)
                  IconButton(
                    icon: const Icon(Icons.close, size: 12),
                    constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      ref.read(explorerProvider.notifier).deleteNode(node.path);
                    },
                    tooltip: 'Delete',
                  ),
              ],
            ),
          ),
        ),
        if (node.isDirectory && node.isExpanded && node.children != null)
          ...node.children!.map((child) => _FileNodeItem(node: child, depth: depth + 1)),
      ],
    );
  }

  IconData _getFileIcon(String fileName) {
    if (fileName.endsWith('.dart')) {
      return Icons.code;
    }
    if (fileName.endsWith('.yaml') || fileName.endsWith('.yml')) {
      return Icons.settings;
    }
    if (fileName.endsWith('.md')) {
      return Icons.description;
    }
    if (fileName.endsWith('.json')) {
      return Icons.data_object;
    }
    return Icons.insert_drive_file_outlined;
  }

  Color _getFileColor(String fileName) {
    if (fileName.endsWith('.dart')) {
      return Colors.blue;
    }
    if (fileName.endsWith('.yaml') || fileName.endsWith('.yml')) {
      return Colors.orange;
    }
    if (fileName.endsWith('.md')) {
      return Colors.green;
    }
    return Colors.grey;
  }
}
