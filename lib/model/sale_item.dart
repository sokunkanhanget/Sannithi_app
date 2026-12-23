import 'product.dart';

class SaleItem {
  final Product product;
  int quantity;
  final String productId;
  final String productName;
  final int unitPriceCents;

  SaleItem(this.product, this.quantity)
    : productId = product.id,
      productName = product.name,
      unitPriceCents = (product.price * 100).round();

  double get unitPrice => unitPriceCents / 100;

  int get subtotalCents => unitPriceCents * quantity;

  double get subtotal => subtotalCents / 100;
}
