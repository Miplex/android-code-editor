import 'package:flutter/foundation.dart';

@immutable
class FileNode {
  final String path;
  final String name;
  final bool isDirectory;
  final List<FileNode>? children;
  final bool isExpanded;

  const FileNode({
    required this.path,
    required this.name,
    required this.isDirectory,
    this.children,
    this.isExpanded = false,
  });

  FileNode copyWith({
    String? path,
    String? name,
    bool? isDirectory,
    List<FileNode>? children,
    bool? isExpanded,
  }) {
    return FileNode(
      path: path ?? this.path,
      name: name ?? this.name,
      isDirectory: isDirectory ?? this.isDirectory,
      children: children ?? this.children,
      isExpanded: isExpanded ?? this.isExpanded,
    );
  }
}
