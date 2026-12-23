import 'service/product_service.dart';
import 'service/sale_service.dart';

final ProductService productService = ProductService();
final SaleService saleService = SaleService(productService);
int lowStockThreshold = 5;
