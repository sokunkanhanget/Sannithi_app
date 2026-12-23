import 'dart:convert';

import 'package:objectbox/objectbox.dart';
import 'package:sannithi_app/model/sale.dart';
import 'package:sannithi_app/model/sale_item.dart';
import 'package:sannithi_app/model/sale_record.dart';

class SaleDatabase {
  SaleDatabase(Store store)
    : _store = store,
      _saleBox = store.box<SaleRecord>();

  final Store _store;
  final Box<SaleRecord> _saleBox;

  void runInTransaction(void Function() operation) {
    _store.runInTransaction(TxMode.write, operation);
  }

  List<Sale> getAllSales() {
    final sales = _saleBox.getAll().map(_toSale).toList();
    sales.sort((first, second) => first.date.compareTo(second.date));
    return sales;
  }

  void saveSale(Sale sale) {
    final items = sale.items
        .map(
          (item) => {
            'productId': item.productId,
            'productName': item.productName,
            'unitPriceCents': item.unitPriceCents,
            'quantity': item.quantity,
          },
        )
        .toList();

    _saleBox.put(
      SaleRecord(id: sale.id, date: sale.date, itemsJson: jsonEncode(items)),
    );
  }

  Sale _toSale(SaleRecord record) {
    final decodedItems = jsonDecode(record.itemsJson);
    if (decodedItems is! List) {
      throw FormatException('Sale items must be stored as a list');
    }

    final items = decodedItems.map((value) {
      if (value is! Map<String, dynamic>) {
        throw FormatException('Sale item must be stored as an object');
      }

      final productId = value['productId'];
      final productName = value['productName'];
      final unitPriceCents = value['unitPriceCents'];
      final quantity = value['quantity'];
      if (productId is! String ||
          productName is! String ||
          unitPriceCents is! int ||
          quantity is! int) {
        throw FormatException('Sale item contains invalid stored data');
      }

      return SaleItem.fromSnapshot(
        productId: productId,
        productName: productName,
        unitPriceCents: unitPriceCents,
        quantity: quantity,
      );
    }).toList();

    return Sale(record.id, record.date, items);
  }
}
