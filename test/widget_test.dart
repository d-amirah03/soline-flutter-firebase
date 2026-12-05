import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:soline_app/pages/home_page.dart';

void main() {
  testWidgets('HomePage displays Soliné brand and auth buttons', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: HomePage()),
    );

    expect(find.text('SOLINÉ'), findsOneWidget);
    expect(find.text('New User Account'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
