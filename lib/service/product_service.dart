import '../model/product.dart';
import '../model/category.dart';
import '../exception/inventory_exception.dart';
import '../database/product_database.dart';

class ProductService {
  ProductService({this.database});

  final ProductDatabase? database;
  final List<Product> _products = [];

  bool get isDatabaseBacked => database != null;

  List<Product> get products =>
      database?.getAllProducts() ?? List<Product>.of(_products);

  Product? findById(String id) {
    final databaseProduct = database?.getProductById(id);
    if (database != null) {
      return databaseProduct;
    }
    for (final product in _products) {
      if (product.id == id) return product;
    }
    return null;
  }

  void _saveProduct(Product product) {
    if (database case final productDatabase?) {
      productDatabase.saveProduct(product);
      return;
    }
    if (!_products.contains(product)) {
      _products.add(product);
    }
  }

  void _validateProduct(Product product) {
    if (product.name.trim().isEmpty) {
      throw InventoryException('Product name is required');
    }
    if (product.price <= 0) {
      throw InventoryException('Price must be greater than 0');
    }
    if (product.stockQuantity < 0) {
      throw InventoryException('Stock cannot be negative');
    }
  }

  void addProduct(Product product) {
    _validateProduct(product);
    if (findById(product.id) != null) {
      throw InventoryException('Product id already exists');
    }
    _saveProduct(product);
  }

  void updateProduct(Product product) {
    final existing = findById(product.id);
    if (existing == null) {
      throw InventoryException('Product not found');
    }
    _validateProduct(product);
    product.name = product.name.trim();
    _saveProduct(product);
  }

  void editProduct(
    String id, {
    String? name,
    Category? category,
    double? price,
  }) {
    Product? product = findById(id);
    if (product == null) {
      throw InventoryException('Product not found');
    }

    String newName = name ?? product.name;
    double newPrice = price ?? product.price;

    if (newName.trim().isEmpty) {
      throw InventoryException('Product name is required');
    }
    if (newPrice <= 0) {
      throw InventoryException('Price must be greater than 0');
    }
    product.name = newName.trim();
    product.price = newPrice;

    if (category != null) {
      product.category = category;
    }
    _saveProduct(product);
  }

  void deleteProduct(String id) {
    Product? product = findById(id);
    if (product == null) {
      throw InventoryException('Product not found');
    }
    if (database case final productDatabase?) {
      productDatabase.deleteProduct(product);
    } else {
      _products.remove(product);
    }
  }

  void addStock(String id, int quantity) {
    if (quantity <= 0) {
      throw InventoryException('Stock to add must be greater than 0');
    }
    Product? product = findById(id);
    if (product == null) {
      throw InventoryException('Product not found');
    }
    product.stockQuantity = product.stockQuantity + quantity;
    _saveProduct(product);
  }

  void reduceStock(String id, int quantity) {
    if (quantity <= 0) {
      throw InventoryException('Quantity must be greater than 0');
    }
    Product? product = findById(id);
    if (product == null) {
      throw InventoryException('Product not found');
    }
    if (quantity > product.stockQuantity) {
      throw InventoryException(
        'Not enough stock for ${product.name} '
        '(available: ${product.stockQuantity})',
      );
    }
    product.stockQuantity = product.stockQuantity - quantity;
    _saveProduct(product);
  }

  List<Product> getLowStockProducts(int threshold) {
    List<Product> result = [];
    for (final product in products) {
      if (product.isLowStock(threshold)) {
        result.add(product);
      }
    }
    return result;
  }
}
