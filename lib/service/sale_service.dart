import '../model/product.dart';
import '../model/sale.dart';
import '../model/sale_item.dart';
import '../exception/inventory_exception.dart';
import '../database/sale_database.dart';
import 'product_service.dart';

class SaleService {
  SaleService(this.productService, {SaleDatabase? database})
    : _database = database,
      salesHistory = database?.getAllSales() ?? [] {
    nextId = _nextSaleId();
  }

  final ProductService productService;
  final SaleDatabase? _database;
  final List<SaleItem> cart = [];
  final List<Sale> salesHistory;
  int nextId = 1;

  int _nextSaleId() {
    var highestId = 0;
    for (final sale in salesHistory) {
      if (!sale.id.startsWith('S')) continue;
      final number = int.tryParse(sale.id.substring(1));
      if (number != null && number > highestId) {
        highestId = number;
      }
    }
    return highestId + 1;
  }

  SaleItem? findInCart(String productId) {
    for (int i = 0; i < cart.length; i++) {
      if (cart[i].product.id == productId) {
        return cart[i];
      }
    }
    return null;
  }

  void addToCart(String productId, int quantity) {
    if (quantity <= 0) {
      throw InventoryException('Quantity must be greater than 0');
    }

    Product? product = productService.findById(productId);
    if (product == null) {
      throw InventoryException('Product not found');
    }

    SaleItem? existing = findInCart(productId);
    int inCart = 0;
    if (existing != null) {
      inCart = existing.quantity;
    }

    final availableStock = product.stockQuantity - inCart;
    if (quantity > availableStock) {
      throw InventoryException(
        'Not enough stock (available: '
        '${availableStock > 0 ? availableStock : 0})',
      );
    }

    if (existing == null) {
      cart.add(SaleItem(product, quantity));
    } else {
      existing.quantity = existing.quantity + quantity;
    }
  }

  void removeFromCart(String productId) {
    SaleItem? item = findInCart(productId);
    if (item == null) {
      throw InventoryException('Product not in cart');
    }
    cart.remove(item);
  }

  double calculateCartTotal() {
    return calculateCartTotalCents() / 100;
  }

  int calculateCartTotalCents() {
    int total = 0;
    for (int i = 0; i < cart.length; i++) {
      total += cart[i].subtotalCents;
    }
    return total;
  }

  void deleteProduct(String productId) {
    productService.deleteProduct(productId);
    cart.removeWhere((item) => item.productId == productId);
  }

  Sale checkout() {
    if (cart.isEmpty) {
      throw InventoryException('Cart is empty');
    }

    // Check ALL items first so a failure leaves stock untouched
    for (int i = 0; i < cart.length; i++) {
      if (cart[i].quantity > cart[i].product.stockQuantity) {
        throw InventoryException(
          'Not enough stock for ${cart[i].product.name}',
        );
      }
    }

    final sale = Sale('S$nextId', DateTime.now(), List.from(cart));
    final saleDatabase = _database;

    void updateStockAndSaveSale() {
      for (final item in cart) {
        productService.reduceStock(item.product.id, item.quantity);
      }
      if (saleDatabase != null) {
        saleDatabase.saveSale(sale);
      }
    }

    if (saleDatabase != null) {
      saleDatabase.runInTransaction(updateStockAndSaveSale);
    } else {
      updateStockAndSaveSale();
    }

    nextId = nextId + 1;
    salesHistory.add(sale);
    cart.clear();
    return sale;
  }

  double getTotalRevenue() {
    return getTotalRevenueCents() / 100;
  }

  int getTotalRevenueCents() {
    int total = 0;
    for (int i = 0; i < salesHistory.length; i++) {
      total += salesHistory[i].totalAmountCents;
    }
    return total;
  }
}
