import 'package:flutter/material.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/exception/inventory_exception.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/model/sale.dart';
import 'package:sannithi_app/model/sale_item.dart';
import 'package:sannithi_app/ui/screens/cart_screen.dart';
import 'package:sannithi_app/ui/screens/sale_confirmation_screen.dart';
import 'package:sannithi_app/ui/widgets/productCardSummary.dart';
import 'package:sannithi_app/ui/widgets/quantity_selector.dart';

class RecordSaleScreen extends StatefulWidget {
  const RecordSaleScreen({super.key, this.onSaleRecorded});

  final VoidCallback? onSaleRecorded;

  @override
  State<RecordSaleScreen> createState() => _RecordSaleScreenState();
}

class _RecordSaleScreenState extends State<RecordSaleScreen> {
  final Map<String, int> _quantities = {};

  int _quantityInCartFor(Product product) {
    return saleService.findInCart(product.id)?.quantity ?? 0;
  }

  int _availableStockFor(Product product) {
    final availableStock = product.stockQuantity - _quantityInCartFor(product);
    return availableStock > 0 ? availableStock : 0;
  }

  int _quantityFor(Product product, int availableStock) {
    if (availableStock == 0) {
      return 0;
    }

    final quantity = _quantities[product.id] ?? 1;
    if (quantity < 1) {
      return 1;
    }
    return quantity > availableStock ? availableStock : quantity;
  }

  void _addToCart(Product product) {
    final quantity = _quantityFor(product, _availableStockFor(product));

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

  void _openCart() {
    final navigator = Navigator.of(context);
    navigator
        .push<Sale>(
          MaterialPageRoute<Sale>(
            builder: (_) => CartScreen(
              cart: saleService.cart,
              calculateTotal: saleService.calculateCartTotal,
              onAddAnotherItem: () => Navigator.pop(context),
              onRemoveItem: _removeFromCart,
              onCheckout: () {
                final sale = saleService.checkout();
                _quantities.clear();
                setState(() {});
                widget.onSaleRecorded?.call();
                return sale;
              },
            ),
          ),
        )
        .then((sale) {
          if (sale != null) {
            navigator.push<void>(
              MaterialPageRoute<void>(
                builder: (_) => SaleConfirmationScreen(sale: sale),
              ),
            );
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    final products = productService.products;
    final cartItemCount = saleService.cart.length;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Record Sale'),
      ),
      body: Column(
        children: [
          Expanded(
            child: products.isEmpty
                ? const Center(child: Text('No products available'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      final quantityInCart = _quantityInCartFor(product);
                      final availableStock = _availableStockFor(product);
                      final quantity = _quantityFor(product, availableStock);

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Productcardsummary(product: product),
                              const SizedBox(height: 8),
                              Text(
                                'Available: $availableStock'
                                '${quantityInCart > 0 ? ' · $quantityInCart in cart' : ''}',
                              ),
                              if (product.isOutOfStock)
                                const Text(
                                  'Out of stock',
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.w600,
                                  ),
                                )
                              else if (availableStock == 0)
                                const Text('All available stock is in cart')
                              else if (quantity == availableStock)
                                Text('Only $availableStock left'),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  QuantitySelector(
                                    quantity: quantity,
                                    minQuantity: availableStock == 0 ? 0 : 1,
                                    maxQuantity: availableStock,
                                    onChanged: (value) {
                                      setState(() {
                                        _quantities[product.id] = value;
                                      });
                                    },
                                  ),
                                  const Spacer(),
                                  ElevatedButton(
                                    onPressed: availableStock == 0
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
        minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: SizedBox(
          height: 56,
          child: ElevatedButton.icon(
            onPressed: cartItemCount == 0 ? null : _openCart,
            icon: const Icon(Icons.shopping_cart_outlined),
            label: Text(
              'View Cart ($cartItemCount '
              '${cartItemCount == 1 ? 'item' : 'items'})',
            ),
          ),
        ),
      ),
    );
  }
}
