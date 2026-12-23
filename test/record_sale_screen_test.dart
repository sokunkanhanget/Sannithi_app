import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/model/sale_item.dart';
import 'package:sannithi_app/ui/screens/record_sale_screen.dart';
import 'package:sannithi_app/ui/widgets/quantity_selector.dart';

void main() {
  testWidgets('cart quantity is excluded from available stock', (tester) async {
    final previousProducts = List<Product>.from(productService.products);
    final previousCart = List<SaleItem>.from(saleService.cart);
    addTearDown(() {
      productService.products
        ..clear()
        ..addAll(previousProducts);
      saleService.cart
        ..clear()
        ..addAll(previousCart);
    });

    productService.products.clear();
    saleService.cart.clear();
    productService.addProduct(
      Product(id: 'P100', name: 'Apples', price: 1, stockQuantity: 40),
    );
    saleService.addToCart('P100', 1);

    await tester.pumpWidget(const MaterialApp(home: RecordSaleScreen()));

    expect(find.text('Available: 39 · 1 in cart'), findsOneWidget);
    expect(
      tester
          .widget<QuantitySelector>(find.byType(QuantitySelector))
          .maxQuantity,
      39,
    );
  });
}
