import 'package:flutter/material.dart';
import 'category.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Product {
  final String id;
  String name;
  String barcode;
  Category? category;
  double price;
  int stockQuantity;

  Product({
    required this.name,
    required this.barcode,
    this.category,
    required this.price,
    required this.stockQuantity,
  }) : id = uuid.v4();

  bool get isOutOfStock => stockQuantity == 0;

  bool isLowStock(int threshold) => threshold > 0 && stockQuantity <= threshold; 

}