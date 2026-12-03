import 'document_position.dart';
import 'exceptions/document_exceptions.dart';

class DocumentLineIndex {
  final List<int> _lineStartOffsets = [0];

  List<int> get lineStartOffsets => List.unmodifiable(_lineStartOffsets);
  int get lineCount => _lineStartOffsets.length;

  void update(String text) {
    _lineStartOffsets.clear();
    _lineStartOffsets.add(0);

    for (int i = 0; i < text.length; i++) {
      final codeUnit = text.codeUnitAt(i);
      if (codeUnit == 10) { // '\n'
        _lineStartOffsets.add(i + 1);
      } else if (codeUnit == 13) { // '\r'
        if (i + 1 < text.length && text.codeUnitAt(i + 1) == 10) {
          // CRLF: skip '\n' in next iteration or treat pair as single newline start
          i++;
        }
        _lineStartOffsets.add(i + 1);
      }
    }
  }

  int getLineStartOffset(int lineIndex) {
    _validateLineIndex(lineIndex);
    return _lineStartOffsets[lineIndex];
  }

  int getLineEndOffset(int lineIndex, String text) {
    _validateLineIndex(lineIndex);
    if (lineIndex == _lineStartOffsets.length - 1) {
      return text.length;
    }
    final nextLineStart = _lineStartOffsets[lineIndex + 1];
    // Exclude trailing newline characters (\n or \r\n)
    int endOffset = nextLineStart;
    if (endOffset > 0 && text.codeUnitAt(endOffset - 1) == 10) {
      endOffset--;
    }
    if (endOffset > 0 && text.codeUnitAt(endOffset - 1) == 13) {
      endOffset--;
    }
    return endOffset;
  }

  int getLineIndexAtOffset(int offset, int totalLength) {
    if (offset < 0 || offset > totalLength) {
      throw DocumentBoundsException('Offset out of bounds for line lookup: offset=$offset, totalLength=$totalLength');
    }

    int low = 0;
    int high = _lineStartOffsets.length - 1;

    while (low <= high) {
      final mid = (low + high) ~/ 2;
      final lineStart = _lineStartOffsets[mid];

      if (lineStart == offset) {
        return mid;
      } else if (lineStart < offset) {
        if (mid == _lineStartOffsets.length - 1 || _lineStartOffsets[mid + 1] > offset) {
          return mid;
        }
        low = mid + 1;
      } else {
        high = mid - 1;
      }
    }
    return 0;
  }

  DocumentPosition getPositionAtOffset(int offset, String text) {
    if (offset < 0 || offset > text.length) {
      throw DocumentBoundsException('Offset out of bounds for position: offset=$offset, textLength=${text.length}');
    }
    final lineIndex = getLineIndexAtOffset(offset, text.length);
    final lineStart = getLineStartOffset(lineIndex);
    final column = offset - lineStart;
    return DocumentPosition(line: lineIndex, column: column);
  }

  int getOffsetAtPosition(int line, int column, String text) {
    _validateLineIndex(line);
    final lineStart = getLineStartOffset(line);
    final lineEnd = getLineEndOffset(line, text);
    final lineLength = lineEnd - lineStart;

    if (column < 0 || column > lineLength + (line == lineCount - 1 ? 0 : 0)) {
      // Allow cursor up to line end
    }
    final targetOffset = lineStart + column;
    if (targetOffset > text.length) {
      return text.length;
    }
    return targetOffset;
  }

  void _validateLineIndex(int lineIndex) {
    if (lineIndex < 0 || lineIndex >= _lineStartOffsets.length) {
      throw DocumentBoundsException('Line index out of bounds: lineIndex=$lineIndex, lineCount=$lineCount');
    }
  }
}
