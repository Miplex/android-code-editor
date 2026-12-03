import 'package:flutter/foundation.dart';

enum BufferSource { original, add }

@immutable
class Piece {
  final BufferSource source;
  final int start;
  final int length;

  const Piece({
    required this.source,
    required this.start,
    required this.length,
  });

  Piece copyWith({
    BufferSource? source,
    int? start,
    int? length,
  }) {
    return Piece(
      source: source ?? this.source,
      start: start ?? this.start,
      length: length ?? this.length,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Piece && other.source == source && other.start == start && other.length == length;
  }

  @override
  int get hashCode => Object.hash(source, start, length);

  @override
  String toString() => 'Piece(source: $source, start: $start, length: $length)';
}
