import 'service/product_service.dart';
import 'service/sale_service.dart';
import 'database/product_database.dart';
import 'database/sale_database.dart';
import 'database/stock_threshold_database.dart';

ProductService productService = ProductService();
SaleService saleService = SaleService(productService);
int lowStockThreshold = StockThresholdDatabase.defaultThreshold;
StockThresholdDatabase? _stockThresholdDatabase;

void configureAppServices(
  ProductDatabase productDatabase,
  SaleDatabase saleDatabase,
  StockThresholdDatabase stockThresholdDatabase,
) {
  productService = ProductService(database: productDatabase);
  saleService = SaleService(productService, database: saleDatabase);
  _stockThresholdDatabase = stockThresholdDatabase;
  lowStockThreshold = stockThresholdDatabase.getThreshold();
}

void updateLowStockThreshold(int threshold) {
  final database = _stockThresholdDatabase;
  if (database != null) {
    database.saveThreshold(threshold);
  }
  lowStockThreshold = threshold;
}
