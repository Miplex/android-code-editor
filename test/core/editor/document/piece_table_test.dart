import 'package:flutter_test/flutter_test.dart';
import 'package:codelite_mobile/core/editor/document/document.dart';
import 'package:codelite_mobile/core/editor/document/piece_table/piece_table.dart';

void main() {
  group('PieceTable Tests', () {
    test('initial text and length', () {
      final pt = PieceTable(initialText: 'Hello World');
      expect(pt.length, 11);
      expect(pt.getText(), 'Hello World');
    });

    test('insert at start, middle, and end', () {
      final pt = PieceTable(initialText: 'World');
      pt.insert(0, 'Hello ');
      expect(pt.getText(), 'Hello World');

      pt.insert(6, 'Beautiful ');
      expect(pt.getText(), 'Hello Beautiful World');

      pt.insert(pt.length, '!');
      expect(pt.getText(), 'Hello Beautiful World!');
    });

    test('delete from start, middle, and end', () {
      final pt = PieceTable(initialText: 'Hello Beautiful World');
      pt.delete(0, 6); // Delete "Hello "
      expect(pt.getText(), 'Beautiful World');

      pt.delete(pt.length - 6, 6); // Delete " World"
      expect(pt.getText(), 'Beautiful');
    });

    test('replace text across multiple pieces', () {
      final pt = PieceTable(initialText: 'ABCDE');
      pt.insert(2, '123'); // AB123CDE
      expect(pt.getText(), 'AB123CDE');

      pt.replace(1, 5, 'XYZ'); // A + XYZ + DE -> AXYZDE
      expect(pt.getText(), 'AXYZDE');
    });

    test('Unicode and surrogate pairs preservation', () {
      final text = 'Hello 🌍 Привет 你好 مرحبا 👨‍👩‍👧‍👦';
      final pt = PieceTable(initialText: text);
      expect(pt.getText(), text);

      pt.insert(6, 'Test ');
      expect(pt.getText(), 'Hello Test 🌍 Привет 你好 مرحبا 👨‍👩‍👧‍👦');
    });
  });
}
