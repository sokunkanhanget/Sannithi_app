import 'package:flutter/material.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/formatter.dart';
import 'package:sannithi_app/ui/screens/productDetails_screen.dart';
import 'package:sannithi_app/ui/screens/products_screen.dart';
import 'package:sannithi_app/ui/screens/record_sale_screen.dart';
import 'package:sannithi_app/ui/screens/sale_history_screen.dart';
import 'package:sannithi_app/ui/screens/low_stock_alert_screen.dart';
import 'package:sannithi_app/ui/widgets/appButtonNavigation.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.products});

  final List<Product> products;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _selectTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void openLowStock() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LowStockAlertScreen(
          showBackButton: true,
          onChanged: () => setState(() {}),
        ),
      ),
    );
  }

  void _openProductDetails(Product product) async {
  await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => ProductdetailsScreen(product: product),
    ),
  );
  if (mounted) {
    setState(() {});
  }
}


  @override
  Widget build(BuildContext context) {
    final products = productService.isDatabaseBacked
        ? productService.products
        : widget.products;
    final pages = <Widget>[
      _HomeDashboard(
        products: products,
        onProductSelected: _openProductDetails,
        onViewLowStock: openLowStock,
        onViewHistory: () => _selectTab(3),
      ),
      ProductsScreen(product: products),
      RecordSaleScreen(),
      SalesHistoryScreen(onRecordSale: () => _selectTab(2)),
      LowStockAlertScreen(onChanged: () => setState(() {})),
    ];

    return Scaffold(
      appBar: _selectedIndex == 0
          ? AppBar(automaticallyImplyLeading: false, title: const Text('Home'))
          : null,
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: AppButtonNavigation(
        currentIndex: _selectedIndex,
        onTap: _selectTab,
      ),
    );
  }
}

class _HomeDashboard extends StatelessWidget {
  const _HomeDashboard({
    required this.products,
    required this.onProductSelected,
    required this.onViewLowStock,
    required this.onViewHistory,
  });

  final List<Product> products;
  final ValueChanged<Product> onProductSelected;
  final VoidCallback onViewLowStock;
  final VoidCallback onViewHistory;

  int get totalStock {
    int total = 0;
    for (final product in products) {
      total += product.stockQuantity;
    }
    return total;
  }

  double get totalValue {
    final totalCents = products.fold<int>(
      0,
      (sum, product) =>
          sum + (product.price * 100).round() * product.stockQuantity,
    );
    return totalCents / 100;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lowStockProducts = products
        .where((product) => product.isLowStock(lowStockThreshold))
        .take(2)
        .toList();
    final recentSales = saleService.salesHistory.reversed.take(2).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            title: const Text(
              'Total Products',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            subtitle: Text(
              '${products.length}',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Card(
                child: ListTile(
                  title: const Text('Total Stock'),
                  subtitle: Text(
                    '$totalStock units',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Card(
                child: ListTile(
                  title: const Text('Total Value'),
                  subtitle: Text(
                    formatMoney(totalValue),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text(
            'Low Stock Alert',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          trailing: TextButton(
            onPressed: onViewLowStock,
            child: const Text('View All >'),
          ),
        ),
        if (lowStockProducts.isEmpty)
          const Card(child: ListTile(title: Text('No low stock products')))
        else
          for (final product in lowStockProducts)
            Card(
              child: ListTile(
                title: Text(product.name),
                subtitle: Text('Only ${product.stockQuantity} left'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => onProductSelected(product),
              ),
            ),
        const SizedBox(height: 4),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text(
            'Recent Activity',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          trailing: TextButton(
            onPressed: onViewHistory,
            child: const Text('View All >'),
          ),
        ),
        if (recentSales.isEmpty)
          const Card(child: ListTile(title: Text('No recent activity yet')))
        else
          for (final sale in recentSales)
            Card(
              child: ListTile(
                leading: const Icon(Icons.remove),
                title: Text(
                  'Stock Out - '
                  '${sale.items.map((item) => item.productName).join(', ')}',
                ),
                subtitle: Text(
                  '-${sale.totalQuantity} units\n${formatDateTime(sale.date)}',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: onViewHistory,
              ),
            ),
      ],
    );
  }
}

