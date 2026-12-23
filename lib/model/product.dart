import 'category.dart';

import 'package:objectbox/objectbox.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

@Entity()
class Product {
  @Id()
  int objectBoxId = 0;

  final String id;
  String name;
  String? categoryName;
  double price;
  int stockQuantity;

  Product({
    String? id,
    required this.name,
    Category? category,
    required this.price,
    required this.stockQuantity,
  }) : id = id ?? uuid.v4(),
       categoryName = category?.name;

  Category? get category =>
      categoryName == null ? null : Category(categoryName!);

  set category(Category? value) {
    categoryName = value?.name;
  }

  bool get isOutOfStock => stockQuantity == 0;

  bool isLowStock(int threshold) => threshold > 0 && stockQuantity <= threshold;
}
