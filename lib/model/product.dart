import 'category.dart';

import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Product {
  final String id;
  String name;
  Category? category;
  double price;
  int stockQuantity;

  Product({
    String? id,
    required this.name,
    this.category,
    required this.price,
    required this.stockQuantity,
  }) : id = id ?? uuid.v4();

  bool get isOutOfStock => stockQuantity == 0;

  bool isLowStock(int threshold) => threshold > 0 && stockQuantity <= threshold;
}
