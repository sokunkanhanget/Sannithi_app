import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sannithi_app/ui/screens/products_screen.dart';

void main() {
  testWidgets('shows an empty state and an add-product action', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ProductsScreen(product: [])),
    );

    expect(find.text('No products yet'), findsOneWidget);
    expect(
      find.text('Add your first product to start tracking stock.'),
      findsOneWidget,
    );
    expect(find.widgetWithText(ElevatedButton, 'Add Product'), findsOneWidget);
  });
}
