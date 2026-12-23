import 'package:flutter/material.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/formatter.dart';
import 'package:sannithi_app/ui/screens/productDetails_screen.dart';
import 'package:sannithi_app/ui/screens/products_screen.dart';
import 'package:sannithi_app/ui/screens/sale_history_screen.dart';
import 'package:sannithi_app/ui/widgets/appButtonNavigation.dart';

const int _lowStockThreshold = 5;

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

  Future<void> _openProductDetails(Product product) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => ProductdetailsScreen(product: product),
      ),
    );
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      _HomeDashboard(
        products: widget.products,
        onProductSelected: _openProductDetails,
        onViewProducts: () => _selectTab(1),
        onViewHistory: () => _selectTab(3),
      ),
      ProductsScreen(product: widget.products),
      const SizedBox.shrink(),
      SalesHistoryScreen(),
      const _SettingsScreen(),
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
    required this.onViewProducts,
    required this.onViewHistory,
  });

  final List<Product> products;
  final ValueChanged<Product> onProductSelected;
  final VoidCallback onViewProducts;
  final VoidCallback onViewHistory;

  int get totalStock {
    int total = 0;
    for (final product in products) {
      total += product.stockQuantity;
    }
    return total;
  }

  double get totalValue {
    double total = 0;
    for (final product in products) {
      total += product.stockQuantity * product.price;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final lowStockProducts = products
        .where((product) => product.isLowStock(_lowStockThreshold))
        .take(2)
        .toList();
    final recentSales = saleService.salesHistory.reversed.take(2).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            title: const Text('Total Products'),
            subtitle: Text(
              '${products.length}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Card(
                child: ListTile(
                  title: const Text('Total Stock'),
                  subtitle: Text('$totalStock units'),
                ),
              ),
            ),
            Expanded(
              child: Card(
                child: ListTile(
                  title: const Text('Total Value'),
                  subtitle: Text(formatMoney(totalValue)),
                ),
              ),
            ),
          ],
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Low Stock Alert'),
          trailing: TextButton(
            onPressed: onViewProducts,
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
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Recent Activity'),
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
                  '${sale.items.map((item) => item.product.name).join(', ')}',
                ),
                subtitle: Text(
                  '-${sale.totalQuantity} units\n${formatDateTime(sale.date)}',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: onViewHistory,
              ),
            ),
        const Card(
          child: ListTile(
            title: Text('Keep your inventory organized and in control!'),
          ),
        ),
      ],
    );
  }
}

class _SettingsScreen extends StatelessWidget {
  const _SettingsScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Settings'),
      ),
      body: const Center(child: Text('Settings are not implemented yet.')),
    );
  }
}
