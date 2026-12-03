import 'piece.dart';

class PieceTableBuffer {
  final String originalBuffer;
  final StringBuffer addBuffer;

  PieceTableBuffer({
    required this.originalBuffer,
    String initialAddBuffer = '',
  }) : addBuffer = StringBuffer(initialAddBuffer);

  String getAddBufferString() => addBuffer.toString();

  int appendToAddBuffer(String text) {
    final startOffset = addBuffer.length;
    addBuffer.write(text);
    return startOffset;
  }

  String getSlice(BufferSource source, int start, int length) {
    if (length == 0) return '';
    switch (source) {
      case BufferSource.original:
        if (start < 0 || start + length > originalBuffer.length) {
          throw RangeError('Original buffer slice out of range: start=$start, length=$length, bufLen=${originalBuffer.length}');
        }
        return originalBuffer.substring(start, start + length);
      case BufferSource.add:
        final addStr = addBuffer.toString();
        if (start < 0 || start + length > addStr.length) {
          throw RangeError('Add buffer slice out of range: start=$start, length=$length, bufLen=${addStr.length}');
        }
        return addStr.substring(start, start + length);
    }
  }
}
