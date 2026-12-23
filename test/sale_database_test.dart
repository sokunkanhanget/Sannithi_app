import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sannithi_app/database/product_database.dart';
import 'package:sannithi_app/database/sale_database.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/model/sale.dart';
import 'package:sannithi_app/model/sale_item.dart';
import 'package:sannithi_app/objectbox.g.dart';
import 'package:sannithi_app/service/product_service.dart';
import 'package:sannithi_app/service/sale_service.dart';

void main() {
  test('completed sales can be loaded by a new service', () async {
    final directory = await Directory.systemTemp.createTemp('sannithi-sales-');
    final store = await openStore(directory: directory.path);

    try {
      final productService = ProductService(database: ProductDatabase(store));
      final saleDatabase = SaleDatabase(store);
      final saleService = SaleService(productService, database: saleDatabase);
      final product = Product(
        id: 'P001',
        name: 'Rice',
        price: 2.5,
        stockQuantity: 10,
      );
      productService.addProduct(product);
      saleService.addToCart('P001', 2);

      final originalSale = saleService.checkout();
      final restoredService = SaleService(
        productService,
        database: SaleDatabase(store),
      );

      expect(restoredService.salesHistory, hasLength(1));
      expect(restoredService.salesHistory.single.id, originalSale.id);
      expect(restoredService.salesHistory.single.totalAmountCents, 500);
      expect(
        restoredService.salesHistory.single.items.single.productName,
        'Rice',
      );
      expect(
        restoredService.salesHistory.single.items.single.unitPriceCents,
        250,
      );
      expect(productService.findById('P001')?.stockQuantity, 8);

      restoredService.addToCart('P001', 1);
      expect(restoredService.checkout().id, 'S2');
    } finally {
      store.close();
      await directory.delete(recursive: true);
    }
  });

  test('a failed transaction does not save stock or a sale', () async {
    final directory = await Directory.systemTemp.createTemp('sannithi-sales-');
    final store = await openStore(directory: directory.path);

    try {
      final productService = ProductService(database: ProductDatabase(store));
      final saleDatabase = SaleDatabase(store);
      final product = Product(
        id: 'P001',
        name: 'Rice',
        price: 2.5,
        stockQuantity: 10,
      );
      productService.addProduct(product);

      expect(
        () => saleDatabase.runInTransaction(() {
          productService.reduceStock('P001', 2);
          saleDatabase.saveSale(
            Sale('S1', DateTime.now(), [SaleItem(product, 2)]),
          );
          throw StateError('Cancel the transaction for this test');
        }),
        throwsA(isA<StateError>()),
      );

      expect(productService.findById('P001')?.stockQuantity, 10);
      expect(saleDatabase.getAllSales(), isEmpty);
    } finally {
      store.close();
      await directory.delete(recursive: true);
    }
  });
}
