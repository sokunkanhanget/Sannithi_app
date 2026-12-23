import 'package:objectbox/objectbox.dart';
import 'package:sannithi_app/model/product.dart';

class ProductDatabase {
  ProductDatabase(Store store) : _productBox = store.box<Product>();

  final Box<Product> _productBox;

  List<Product> getAllProducts() => _productBox.getAll();

  Product? getProductById(String id) {
    for (final product in _productBox.getAll()) {
      if (product.id == id) {
        return product;
      }
    }
    return null;
  }

  void saveProduct(Product product) {
    _productBox.put(product);
  }

  void deleteProduct(Product product) {
    _productBox.remove(product.objectBoxId);
  }
}
