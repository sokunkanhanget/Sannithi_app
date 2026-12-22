import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sannithi_app/ui/screens/welcome_screen.dart';

void main() {
  testWidgets('Get Started opens the home screen', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: WelcomeScreen()));

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('Home')),
      findsOneWidget,
    );
  });
}
