import 'piece.dart';
import 'piece_table_buffer.dart';
import '../exceptions/document_exceptions.dart';

class PieceTable {
  final PieceTableBuffer _buffer;
  final List<Piece> _pieces;
  int _length = 0;

  PieceTable({required String initialText})
      : _buffer = PieceTableBuffer(originalBuffer: initialText),
        _pieces = [] {
    if (initialText.isNotEmpty) {
      _pieces.add(Piece(
        source: BufferSource.original,
        start: 0,
        length: initialText.length,
      ));
      _length = initialText.length;
    }
  }

  int get length => _length;
  List<Piece> get pieces => List.unmodifiable(_pieces);

  String getText() {
    if (_pieces.isEmpty) return '';
    final sb = StringBuffer();
    for (final piece in _pieces) {
      sb.write(_buffer.getSlice(piece.source, piece.start, piece.length));
    }
    return sb.toString();
  }

  String getTextRange(int start, int length) {
    if (start < 0 || length < 0 || start + length > _length) {
      throw DocumentInvalidRangeException('Invalid text range: start=$start, length=$length, totalLength=$_length');
    }
    if (length == 0) return '';

    final sb = StringBuffer();
    int currentOffset = 0;
    int remainingLength = length;
    int targetStart = start;

    for (final piece in _pieces) {
      final pieceEnd = currentOffset + piece.length;
      if (pieceEnd > targetStart) {
        final localStart = targetStart - currentOffset;
        final takeLength = (piece.length - localStart) < remainingLength
            ? (piece.length - localStart)
            : remainingLength;

        sb.write(_buffer.getSlice(
          piece.source,
          piece.start + localStart,
          takeLength,
        ));

        remainingLength -= takeLength;
        targetStart += takeLength;

        if (remainingLength <= 0) break;
      }
      currentOffset = pieceEnd;
    }

    return sb.toString();
  }

  void insert(int offset, String text) {
    if (offset < 0 || offset > _length) {
      throw DocumentBoundsException('Insert offset out of bounds: offset=$offset, length=$_length');
    }
    if (text.isEmpty) return;

    final addStart = _buffer.appendToAddBuffer(text);
    final newPiece = Piece(
      source: BufferSource.add,
      start: addStart,
      length: text.length,
    );

    if (_pieces.isEmpty) {
      _pieces.add(newPiece);
      _length += text.length;
      return;
    }

    if (offset == 0) {
      _pieces.insert(0, newPiece);
      _length += text.length;
      _normalizePieces();
      return;
    }

    if (offset == _length) {
      _pieces.add(newPiece);
      _length += text.length;
      _normalizePieces();
      return;
    }

    // Find piece containing or preceding offset
    int currentOffset = 0;
    for (int i = 0; i < _pieces.length; i++) {
      final piece = _pieces[i];
      final pieceEnd = currentOffset + piece.length;

      if (offset == pieceEnd) {
        // Insert after this piece
        _pieces.insert(i + 1, newPiece);
        _length += text.length;
        _normalizePieces();
        return;
      }

      if (offset > currentOffset && offset < pieceEnd) {
        // Split piece
        final splitPos = offset - currentOffset;
        final leftPiece = piece.copyWith(length: splitPos);
        final rightPiece = piece.copyWith(
          start: piece.start + splitPos,
          length: piece.length - splitPos,
        );

        _pieces[i] = leftPiece;
        _pieces.insert(i + 1, newPiece);
        _pieces.insert(i + 2, rightPiece);
        _length += text.length;
        _normalizePieces();
        return;
      }

      currentOffset = pieceEnd;
    }

    _pieces.add(newPiece);
    _length += text.length;
    _normalizePieces();
  }

  void delete(int start, int length) {
    if (start < 0 || length < 0 || start + length > _length) {
      throw DocumentInvalidRangeException('Delete range out of bounds: start=$start, length=$length, totalLength=$_length');
    }
    if (length == 0) return;

    final end = start + length;
    int currentOffset = 0;
    int? deleteStartIndex;
    int? deleteEndIndex;
    int? startLocalOffset;
    int? endLocalOffset;

    for (int i = 0; i < _pieces.length; i++) {
      final piece = _pieces[i];
      final pieceEnd = currentOffset + piece.length;

      if (deleteStartIndex == null && start >= currentOffset && start < pieceEnd) {
        deleteStartIndex = i;
        startLocalOffset = start - currentOffset;
      }

      if (deleteEndIndex == null && end > currentOffset && end <= pieceEnd) {
        deleteEndIndex = i;
        endLocalOffset = end - currentOffset;
        break;
      }

      currentOffset = pieceEnd;
    }

    deleteStartIndex ??= 0;
    deleteEndIndex ??= _pieces.length - 1;
    startLocalOffset ??= 0;
    endLocalOffset ??= _pieces[deleteEndIndex].length;

    final newPieces = <Piece>[];

    // Keep prefix of start piece if any
    if (startLocalOffset > 0) {
      final startPiece = _pieces[deleteStartIndex];
      newPieces.add(startPiece.copyWith(length: startLocalOffset));
    }

    // Keep suffix of end piece if any
    final endPiece = _pieces[deleteEndIndex];
    if (endLocalOffset < endPiece.length) {
      newPieces.add(endPiece.copyWith(
        start: endPiece.start + endLocalOffset,
        length: endPiece.length - endLocalOffset,
      ));
    }

    // Replace old range with new pieces
    _pieces.removeRange(deleteStartIndex, deleteEndIndex + 1);
    _pieces.insertAll(deleteStartIndex, newPieces);
    _length -= length;
    _normalizePieces();
  }

  void replace(int start, int length, String replacement) {
    delete(start, length);
    insert(start, replacement);
  }

  void clear() {
    _pieces.clear();
    _length = 0;
  }

  /// Normalizes / coalesces adjacent pieces from add buffer to prevent unbounded fragmentation
  void _normalizePieces() {
    if (_pieces.length <= 1) return;

    final normalized = <Piece>[_pieces.first];
    for (int i = 1; i < _pieces.length; i++) {
      final prev = normalized.last;
      final curr = _pieces[i];

      // If both are from add buffer and contiguous, merge them
      if (prev.source == BufferSource.add &&
          curr.source == BufferSource.add &&
          prev.start + prev.length == curr.start) {
        normalized[normalized.length - 1] = prev.copyWith(
          length: prev.length + curr.length,
        );
      } else {
        normalized.add(curr);
      }
    }

    _pieces.clear();
    _pieces.addAll(normalized);
  }
}
