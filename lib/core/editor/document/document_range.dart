import 'package:flutter/foundation.dart';
import 'document_position.dart';

@immutable
class DocumentRange {
  final DocumentPosition start;
  final DocumentPosition end;

  const DocumentRange({required this.start, required this.end});

  bool get isSingleLine => start.line == end.line;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DocumentRange && other.start == start && other.end == end;
  }

  @override
  int get hashCode => Object.hash(start, end);

  @override
  String toString() => 'DocumentRange(start: $start, end: $end)';
}
