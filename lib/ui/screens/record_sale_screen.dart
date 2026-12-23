import 'package:flutter/material.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/exception/inventory_exception.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/model/sale.dart';
import 'package:sannithi_app/model/sale_item.dart';
import 'package:sannithi_app/ui/screens/cart_screen.dart';
import 'package:sannithi_app/ui/screens/sale_confirmation_screen.dart';
import 'package:sannithi_app/ui/widgets/app_back_button.dart';
import 'package:sannithi_app/ui/widgets/productCardSummary.dart';
import 'package:sannithi_app/ui/widgets/quantity_selector.dart';

class RecordSaleScreen extends StatefulWidget {
  const RecordSaleScreen({super.key});

  @override
  State<RecordSaleScreen> createState() => _RecordSaleScreenState();
}

class _RecordSaleScreenState extends State<RecordSaleScreen> {
  final Map<String, int> _quantities = {};
  String _query = '';

  @override
  void dispose() {
    for (final item in saleService.cart.toList()) {
      saleService.removeFromCart(item.product.id);
    }
    super.dispose();
  }

  int _quantityFor(Product product) {
    return _quantities[product.id] ?? (product.stockQuantity > 0 ? 1 : 0);
  }

  void _addToCart(Product product) {
    final quantity = _quantityFor(product);

    try {
      saleService.addToCart(product.id, quantity);
      setState(() {});
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('${product.name} added to cart')));
    } on InventoryException catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  void _removeFromCart(SaleItem item) {
    saleService.removeFromCart(item.product.id);
    setState(() {});
  }

  Future<void> _openCart() async {
    final sale = await Navigator.push<Sale>(
      context,
      MaterialPageRoute<Sale>(
        builder: (_) => CartScreen(
          cart: saleService.cart,
          calculateTotal: saleService.calculateCartTotal,
          onAddAnotherItem: () => Navigator.pop(context),
          onRemoveItem: _removeFromCart,
          onCheckout: saleService.checkout,
        ),
      ),
    );

    if (sale == null || !mounted) {
      return;
    }

    setState(() {
      _quantities.clear();
    });

    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => SaleConfirmationScreen(sale: sale),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final products = productService.products;
    final query = _query.toLowerCase();
    final filteredProducts = products
        .where((product) => product.name.toLowerCase().contains(query))
        .toList();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: 56,
        leading: const AppBackButton(),
        title: const Text('Record Sale'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search products...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                setState(() {
                  _query = value;
                });
              },
            ),
          ),
          Expanded(
            child: filteredProducts.isEmpty
                ? const Center(child: Text('No products found'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      final quantity = _quantityFor(product);

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Productcardsummary(product: product),
                              const SizedBox(height: 8),
                              Text('In Stock: ${product.stockQuantity}'),
                              if (product.isOutOfStock)
                                const Text(
                                  'Out of stock',
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.w600,
                                  ),
                                )
                              else if (quantity == product.stockQuantity)
                                Text('Only ${product.stockQuantity} left'),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  QuantitySelector(
                                    quantity: quantity,
                                    minQuantity: product.stockQuantity == 0
                                        ? 0
                                        : 1,
                                    maxQuantity: product.stockQuantity,
                                    onChanged: (value) {
                                      setState(() {
                                        _quantities[product.id] = value;
                                      });
                                    },
                                  ),
                                  const Spacer(),
                                  ElevatedButton(
                                    onPressed: product.isOutOfStock
                                        ? null
                                        : () => _addToCart(product),
                                    child: const Text('Add'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: OutlinedButton(
          onPressed: saleService.cart.isEmpty ? null : _openCart,
          child: Text('View Cart (${saleService.cart.length} items)'),
        ),
      ),
    );
  }
}
