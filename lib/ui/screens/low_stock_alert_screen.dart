import 'package:flutter/material.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/screens/stock_in_screen.dart';
import 'package:sannithi_app/ui/widgets/app_back_button.dart';

class LowStockAlertScreen extends StatefulWidget {
  final VoidCallback? onChanged;
  final bool showBackButton;

  const LowStockAlertScreen({
    super.key,
    this.onChanged,
    this.showBackButton = false,
  });

  @override
  State<LowStockAlertScreen> createState() => _LowStockAlertScreenState();
}

class _LowStockAlertScreenState extends State<LowStockAlertScreen> {
  late final TextEditingController thresholdController = TextEditingController(
    text: '$lowStockThreshold',
  );
  String? thresholdError;

  @override
  void dispose() {
    thresholdController.dispose();
    super.dispose();
  }

  void saveThreshold() {
    final text = thresholdController.text.trim();
    final value = int.tryParse(text);

    if (text.isEmpty) {
      setState(() => thresholdError = 'Enter a threshold');
      return;
    }
    if (value == null) {
      setState(() => thresholdError = 'Threshold must be a whole number');
      return;
    }
    if (value <= 0) {
      setState(() => thresholdError = 'Threshold must be greater than 0');
      return;
    }

    setState(() {
      lowStockThreshold = value;
      thresholdError = null;
    });
    widget.onChanged?.call();
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Threshold saved: $value units')));
  }

  void restockPressed(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StockInScreen(
          product: product,
          onChanged: () {
            setState(() {});
            widget.onChanged?.call();
          },
        ),
      ),
    );
  }

  List<Product> sortedLowStock() {
    final list = productService.getLowStockProducts(lowStockThreshold);
    for (int i = 1; i < list.length; i++) {
      final current = list[i];
      int j = i - 1;
      while (j >= 0 && list[j].stockQuantity > current.stockQuantity) {
        list[j + 1] = list[j];
        j = j - 1;
      }
      list[j + 1] = current;
    }
    return list;
  }

  Widget buildThresholdSection() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.black),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Low Stock Threshold',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          const Text(
            'Products with this many units or fewer are shown as low stock. '
            'Set it to whatever suits your shop.',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w300),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: thresholdController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Threshold (units)',
              errorText: thresholdError,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: saveThreshold,
            child: const Text('Save Threshold'),
          ),
        ],
      ),
    );
  }

  Widget buildProductTile(Product product) {
    final outOfStock = product.isOutOfStock;
    final color = outOfStock ? Colors.red : Colors.black;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: color),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  outOfStock
                      ? 'Out of stock'
                      : 'Only ${product.stockQuantity} left',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            onPressed: () => restockPressed(product),
            child: const Text('Restock'),
          ),
        ],
      ),
    );
  }

  Widget buildEmptyState(String message) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.black),
      ),
      child: Column(
        children: [
          const Icon(Icons.check_circle_outline, size: 64, color: Colors.green),
          const SizedBox(height: 12),
          Text(
            message,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lowStock = sortedLowStock();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: 56,
        leading: widget.showBackButton ? const AppBackButton() : null,
        title: const Text('Low Stock Alerts'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          buildThresholdSection(),
          const SizedBox(height: 20),
          const Text(
            'Low Stock Items',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          if (productService.products.isEmpty) ...[
            const SizedBox(height: 8),
            buildEmptyState('No products yet'),
          ] else if (lowStock.isEmpty) ...[
            const SizedBox(height: 8),
            buildEmptyState('All stock levels are good'),
          ] else ...[
            Text(
              lowStock.length == 1
                  ? '1 product needs restocking'
                  : '${lowStock.length} products need restocking',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w300),
            ),
            const SizedBox(height: 12),
            for (final product in lowStock) buildProductTile(product),
          ],
        ],
      ),
    );
  }
}
