import '../document_position.dart';

abstract interface class TextDocument {
  int get length;
  int get lineCount;
  int get revision;

  String getText();

  String getTextRange(int start, int length);

  void insert(int offset, String text);

  void delete(int start, int length);

  void replace(int start, int length, String replacement);

  int getLineStartOffset(int lineIndex);

  int getLineEndOffset(int lineIndex);

  int getLineIndexAtOffset(int offset);

  DocumentPosition getPositionAtOffset(int offset);

  int getOffsetAtPosition(int line, int column);
}
