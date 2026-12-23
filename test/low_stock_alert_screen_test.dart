import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/ui/screens/low_stock_alert_screen.dart';

void main() {
  testWidgets('saving the threshold updates the current app value', (
    tester,
  ) async {
    final previousThreshold = lowStockThreshold;
    addTearDown(() => lowStockThreshold = previousThreshold);

    await tester.pumpWidget(const MaterialApp(home: LowStockAlertScreen()));
    await tester.enterText(find.byType(TextField), '12');
    await tester.tap(find.text('Save Threshold'));
    await tester.pump();

    expect(lowStockThreshold, 12);
  });
}
