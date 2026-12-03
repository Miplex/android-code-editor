import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:codelite_mobile/app/app.dart';

void main() {
  testWidgets('CodeLiteApp smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: CodeLiteApp(),
      ),
    );

    // Verify that workspace screen loads
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
