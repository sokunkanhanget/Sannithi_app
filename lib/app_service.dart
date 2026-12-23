import 'model/product.dart';
import 'service/product_service.dart';
import 'service/sale_service.dart';

final ProductService productService = ProductService();
final SaleService saleService = SaleService(productService);
int lowStockThreshold = 5;

// sample data
void seedDemoProducts() {
  if (productService.products.isNotEmpty) {
    return;
  }
  productService.addProduct(
    Product(id: 'P001', name: 'Rice', price: 1.5, stockQuantity: 45),
  );
  productService.addProduct(
    Product(id: 'P002', name: 'Milk', price: 1.2, stockQuantity: 20),
  );
  productService.addProduct(
    Product(id: 'P003', name: 'Bread', price: 1.0, stockQuantity: 30),
  );
  productService.addProduct(
    Product(id: 'P004', name: 'Apple', price: 0.7, stockQuantity: 25),
  );
  productService.addProduct(
    Product(id: 'P005', name: 'Water', price: 0.5, stockQuantity: 100),
  );
}
