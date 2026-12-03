import 'package:flutter_test/flutter_test.dart';
import 'package:codelite_mobile/core/editor/document/document.dart';

void main() {
  group('DocumentLineIndex Tests', () {
    test('line count and offsets for LF and CRLF', () {
      final doc = DocumentModel(initialText: 'Line 0\nLine 1\r\nLine 2');
      expect(doc.lineCount, 3);
      expect(doc.getLineStartOffset(0), 0);
      expect(doc.getLineStartOffset(1), 7);
      expect(doc.getLineStartOffset(2), 15);
    });

    test('position to offset and offset to position roundtrip', () {
      final doc = DocumentModel(initialText: 'Hello\nWorld\n!');
      final pos = doc.getPositionAtOffset(6); // Start of 'World' (line 1, col 0)
      expect(pos.line, 1);
      expect(pos.column, 0);

      final offset = doc.getOffsetAtPosition(1, 3); // line 1, col 3 ('r')
      expect(offset, 9);
    });
  });
}
