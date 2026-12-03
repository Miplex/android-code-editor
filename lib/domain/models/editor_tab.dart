import 'package:flutter/foundation.dart';

@immutable
class EditorTab {
  final String id;
  final String path;
  final String title;
  final String language;
  final bool isDirty;
  final String contentPreview;

  const EditorTab({
    required this.id,
    required this.path,
    required this.title,
    required this.language,
    this.isDirty = false,
    this.contentPreview = '',
  });

  EditorTab copyWith({
    String? id,
    String? path,
    String? title,
    String? language,
    bool? isDirty,
    String? contentPreview,
  }) {
    return EditorTab(
      id: id ?? this.id,
      path: path ?? this.path,
      title: title ?? this.title,
      language: language ?? this.language,
      isDirty: isDirty ?? this.isDirty,
      contentPreview: contentPreview ?? this.contentPreview,
    );
  }
}
