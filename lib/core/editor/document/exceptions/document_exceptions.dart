class DocumentException implements Exception {
  final String message;
  const DocumentException(this.message);

  @override
  String toString() => 'DocumentException: $message';
}

class DocumentBoundsException extends DocumentException {
  const DocumentBoundsException(super.message);
}

class DocumentInvalidRangeException extends DocumentException {
  const DocumentInvalidRangeException(super.message);
}
