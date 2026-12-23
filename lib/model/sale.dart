import 'sale_item.dart';

class Sale {
  String id;
  DateTime date;
  List<SaleItem> items;

  Sale(this.id, this.date, this.items);

  int get totalAmountCents {
    int total = 0;
    for (int i = 0; i < items.length; i++) {
      total += items[i].subtotalCents;
    }
    return total;
  }

  double get totalAmount => totalAmountCents / 100;

  int get totalQuantity {
    int total = 0;
    for (int i = 0; i < items.length; i++) {
      total = total + items[i].quantity;
    }
    return total;
  }
}
