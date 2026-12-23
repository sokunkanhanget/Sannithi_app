import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sannithi_app/database/product_database.dart';
import 'package:sannithi_app/model/category.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/objectbox.g.dart';
import 'package:sannithi_app/service/product_service.dart';

void main() {
  late Directory directory;
  late Store store;
  late ProductService service;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('sannithi-objectbox-');
    store = await openStore(directory: directory.path);
    service = ProductService(database: ProductDatabase(store));
  });

  tearDown(() async {
    store.close();
    await directory.delete(recursive: true);
  });

  test('persists product CRUD and assigns ObjectBox IDs', () async {
    final product = Product(
      id: 'P001',
      name: 'Rice',
      category: Category('Groceries'),
      price: 4.5,
      stockQuantity: 12,
    );
    final secondProduct = Product(
      id: 'P002',
      name: 'Tea',
      price: 3,
      stockQuantity: 6,
    );

    service.addProduct(product);
    service.addProduct(secondProduct);

    expect(product.objectBoxId, isPositive);
    expect(secondProduct.objectBoxId, isPositive);
    expect(secondProduct.objectBoxId, isNot(product.objectBoxId));
    expect(service.products, hasLength(2));

    service.editProduct('P001', name: 'Brown rice', price: 5);
    service.addStock('P001', 3);

    store.close();
    store = await openStore(directory: directory.path);
    service = ProductService(database: ProductDatabase(store));

    final persistedProduct = service.findById('P001');
    expect(persistedProduct?.name, 'Brown rice');
    expect(persistedProduct?.price, 5);
    expect(persistedProduct?.stockQuantity, 15);
    expect(persistedProduct?.category?.name, 'Groceries');

    service.deleteProduct('P001');
    expect(service.findById('P001'), isNull);
    expect(service.products.map((item) => item.id), ['P002']);
  });
}
