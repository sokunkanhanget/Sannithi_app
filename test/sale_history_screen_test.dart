import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/model/sale.dart';
import 'package:sannithi_app/model/sale_item.dart';
import 'package:sannithi_app/ui/screens/sale_history_screen.dart';

void main() {
  testWidgets('shows completed sales and their item details', (tester) async {
    final previousSales = List<Sale>.from(saleService.salesHistory);
    addTearDown(() {
      saleService.salesHistory.clear();
      saleService.salesHistory.addAll(previousSales);
    });

    saleService.salesHistory.clear();
    saleService.salesHistory.add(
      Sale('S42', DateTime(2026, 12, 22), [
        SaleItem(
          Product(id: 'P001', name: 'Rice', price: 2.5, stockQuantity: 8),
          2,
        ),
      ]),
    );

    await tester.pumpWidget(const MaterialApp(home: SalesHistoryScreen()));

    expect(find.text('Completed Sales'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    expect(find.text('Total Revenue'), findsOneWidget);
    expect(find.text('Sale S42 · \$5.00'), findsOneWidget);

    await tester.tap(find.byType(ExpansionTile));
    await tester.pumpAndSettle();

    expect(find.text('Rice'), findsOneWidget);
    expect(find.text('2 × \$2.50'), findsOneWidget);
  });

  testWidgets('shows the empty state when there are no sales', (tester) async {
    final previousSales = List<Sale>.from(saleService.salesHistory);
    addTearDown(() {
      saleService.salesHistory.clear();
      saleService.salesHistory.addAll(previousSales);
    });

    saleService.salesHistory.clear();

    await tester.pumpWidget(const MaterialApp(home: SalesHistoryScreen()));

    expect(find.text('No sales recorded yet'), findsOneWidget);
    expect(find.text('Record Sale'), findsOneWidget);
    expect(find.byType(ExpansionTile), findsNothing);
  });
}
