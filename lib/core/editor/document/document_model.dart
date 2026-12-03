import 'interfaces/text_document.dart';
import 'piece_table/piece_table.dart';
import 'document_line_index.dart';
import 'document_position.dart';

class DocumentModel implements TextDocument {
  final PieceTable _pieceTable;
  final DocumentLineIndex _lineIndex;
  int _revision = 0;

  DocumentModel({String initialText = ''})
      : _pieceTable = PieceTable(initialText: initialText),
        _lineIndex = DocumentLineIndex() {
    _lineIndex.update(initialText);
  }

  @override
  int get length => _pieceTable.length;

  @override
  int get lineCount => _lineIndex.lineCount;

  @override
  int get revision => _revision;

  @override
  String getText() => _pieceTable.getText();

  @override
  String getTextRange(int start, int length) => _pieceTable.getTextRange(start, length);

  @override
  void insert(int offset, String text) {
    if (text.isEmpty) return;
    _pieceTable.insert(offset, text);
    _lineIndex.update(_pieceTable.getText());
    _revision++;
  }

  @override
  void delete(int start, int length) {
    if (length == 0) return;
    _pieceTable.delete(start, length);
    _lineIndex.update(_pieceTable.getText());
    _revision++;
  }

  @override
  void replace(int start, int length, String replacement) {
    if (length == 0 && replacement.isEmpty) return;
    _pieceTable.replace(start, length, replacement);
    _lineIndex.update(_pieceTable.getText());
    _revision++;
  }

  @override
  int getLineStartOffset(int lineIndex) => _lineIndex.getLineStartOffset(lineIndex);

  @override
  int getLineEndOffset(int lineIndex) => _lineIndex.getLineEndOffset(lineIndex, getText());

  @override
  int getLineIndexAtOffset(int offset) => _lineIndex.getLineIndexAtOffset(offset, length);

  @override
  DocumentPosition getPositionAtOffset(int offset) => _lineIndex.getPositionAtOffset(offset, getText());

  @override
  int getOffsetAtPosition(int line, int column) => _lineIndex.getOffsetAtPosition(line, column, getText());
}
