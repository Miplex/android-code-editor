import 'package:flutter_test/flutter_test.dart';
import 'package:codelite_mobile/core/editor/document/document.dart';

void main() {
  group('DocumentModel Benchmarks', () {
    test('benchmark 1,000 and 10,000 lines insertion and lookup', () {
      final lines = List.generate(10000, (i) => 'Line number $i content text string').join('\n');

      final stopwatch = Stopwatch()..start();
      final doc = DocumentModel(initialText: lines);
      stopwatch.stop();
      // ignore: avoid_print
      print('Document initialization with 10,000 lines took: ${stopwatch.elapsedMilliseconds} ms');
      expect(doc.lineCount, 10000);

      stopwatch.reset();
      stopwatch.start();
      doc.insert(0, 'Header insertion\n');
      stopwatch.stop();
      // ignore: avoid_print
      print('Insertion at start of 10,000 lines took: ${stopwatch.elapsedMilliseconds} ms');

      stopwatch.reset();
      stopwatch.start();
      final pos = doc.getPositionAtOffset(doc.length ~/ 2);
      stopwatch.stop();
      // ignore: avoid_print
      print('Offset to position lookup in 10,000 lines took: ${stopwatch.elapsedMilliseconds} ms');
      expect(pos.line, greaterThan(0));
    });
  });
}
