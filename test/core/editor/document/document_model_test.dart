import 'package:flutter_test/flutter_test.dart';
import 'package:codelite_mobile/core/editor/document/document.dart';

void main() {
  group('DocumentModel Tests', () {
    test('revision tracking on mutation', () {
      final doc = DocumentModel(initialText: 'Line 1\nLine 2');
      expect(doc.revision, 0);

      doc.insert(6, ' updated');
      expect(doc.revision, 1);
      expect(doc.getText(), 'Line 1 updated\nLine 2');

      doc.delete(0, 7);
      expect(doc.revision, 2);
      expect(doc.getText(), 'updated\nLine 2');
    });

    test('bounds exception on invalid offset', () {
      final doc = DocumentModel(initialText: 'Test');
      expect(() => doc.insert(10, 'abc'), throwsA(isA<DocumentBoundsException>()));
      expect(() => doc.delete(0, 10), throwsA(isA<DocumentInvalidRangeException>()));
    });
  });
}
