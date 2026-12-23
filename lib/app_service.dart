import 'service/product_service.dart';
import 'service/sale_service.dart';
import 'database/product_database.dart';

ProductService productService = ProductService();
SaleService saleService = SaleService(productService);
int lowStockThreshold = 5;

void configureAppServices(ProductDatabase productDatabase) {
  productService = ProductService(database: productDatabase);
  saleService = SaleService(productService);
}
