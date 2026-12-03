import 'package:flutter/foundation.dart';

@immutable
class DocumentPosition {
  final int line;
  final int column;

  const DocumentPosition({required this.line, required this.column});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DocumentPosition && other.line == line && other.column == column;
  }

  @override
  int get hashCode => Object.hash(line, column);

  @override
  String toString() => 'DocumentPosition(line: $line, column: $column)';
}
