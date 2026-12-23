import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/service/product_service.dart';
import 'package:sannithi_app/service/sale_service.dart';
import 'package:sannithi_app/ui/screens/home_screen.dart';

void main() {
  testWidgets('home shows products and sales added from another tab', (
    tester,
  ) async {
    final previousProductService = productService;
    final previousSaleService = saleService;
    productService = ProductService();
    saleService = SaleService(productService);
    addTearDown(() {
      productService = previousProductService;
      saleService = previousSaleService;
    });

    productService.addProduct(
      Product(id: 'P001', name: 'Rice', price: 2.5, stockQuantity: 8),
    );

    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    _expectProductCount(tester, '1');

    await tester.tap(
      find.descendant(
        of: find.byType(BottomNavigationBar),
        matching: find.text('Products'),
      ),
    );
    await tester.pumpAndSettle();

    productService.addProduct(
      Product(id: 'P002', name: 'Tea', price: 3, stockQuantity: 10),
    );
    saleService.addToCart('P001', 1);
    saleService.checkout();

    await tester.tap(
      find.descendant(
        of: find.byType(BottomNavigationBar),
        matching: find.text('Home'),
      ),
    );
    await tester.pumpAndSettle();

    _expectProductCount(tester, '2');
    expect(find.text('Stock Out - Rice'), findsOneWidget);
  });
}

void _expectProductCount(WidgetTester tester, String count) {
  final totalProductsTile = find.ancestor(
    of: find.text('Total Products'),
    matching: find.byType(ListTile),
  );
  expect(
    find.descendant(of: totalProductsTile, matching: find.text(count)),
    findsOneWidget,
  );
}
