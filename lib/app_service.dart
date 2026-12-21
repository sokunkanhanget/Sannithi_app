import 'model/product.dart';
import 'service/product_service.dart';
import 'service/sale_service.dart';

final ProductService productService = ProductService();
final SaleService saleService = SaleService(productService);

// sample data
void seedDemoProducts() {
  if (productService.products.isNotEmpty) {
    return;
  }
  productService.addProduct(
    Product(
      id: 'P001',
      name: 'Rice',
      barcode: '1001',
      price: 1.5,
      stockQuantity: 45,
    ),
  );
  productService.addProduct(
    Product(
      id: 'P002',
      name: 'Milk',
      barcode: '1002',
      price: 1.2,
      stockQuantity: 20,
    ),
  );
  productService.addProduct(
    Product(
      id: 'P003',
      name: 'Bread',
      barcode: '1003',
      price: 1.0,
      stockQuantity: 30,
    ),
  );
  productService.addProduct(
    Product(
      id: 'P004',
      name: 'Apple',
      barcode: '1004',
      price: 0.7,
      stockQuantity: 25,
    ),
  );
  productService.addProduct(
    Product(
      id: 'P005',
      name: 'Water',
      barcode: '1005',
      price: 0.5,
      stockQuantity: 100,
    ),
  );
}
