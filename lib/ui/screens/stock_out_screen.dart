import 'package:flutter/material.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/exception/inventory_exception.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/widgets/app_back_button.dart';
import 'package:sannithi_app/ui/widgets/productCardSummary.dart';
import 'package:sannithi_app/ui/widgets/quantity_selector.dart';

class StockOutScreen extends StatefulWidget {
  final Product product;
  final VoidCallback? onChanged;

  const StockOutScreen({super.key, required this.product, this.onChanged});

  @override
  State<StockOutScreen> createState() => _StockOutScreenState();
}

class _StockOutScreenState extends State<StockOutScreen> {
  int quantity = 0;

  void confirmStockOut() {
    try {
      productService.reduceStock(widget.product.id, quantity);
      widget.product.stockQuantity -= quantity;
      widget.onChanged?.call();

      setState(() {
        quantity = 0;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Stock reduced successfully')),
      );
    } on InventoryException catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentStock = widget.product.stockQuantity;
    final newStock = currentStock - quantity;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: 56,
        leading: const AppBackButton(),
        title: const Text(
          'Stock Out',
          style: TextStyle(
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Remove Stock',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          const Text(
            'Reduce the available quantity of this product.',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300),
          ),
          const SizedBox(height: 20),
          Productcardsummary(product: widget.product),
          const SizedBox(height: 20),
          Text(
            'Current Stock: $currentStock units',
            style: const TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 16),
          const Text(
            'Quantity to Remove',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 12),
          Center(
            child: QuantitySelector(
              quantity: quantity,
              minQuantity: 0,
              maxQuantity: currentStock,
              onChanged: (value) {
                setState(() {
                  quantity = value;
                });
              },
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Column(
              children: [
                Text('Current Stock: $currentStock'),
                const SizedBox(height: 8),
                Text('Stock to Remove: -$quantity'),
                const Divider(color: Colors.black),
                Text(
                  'Remaining Stock: $newStock units',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: quantity > 0 ? confirmStockOut : null,
            child: const Text('Confirm Stock Out'),
          ),
        ],
      ),
    );
  }
}
