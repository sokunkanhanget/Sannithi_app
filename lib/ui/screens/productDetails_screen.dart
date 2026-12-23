import 'package:flutter/material.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/formatter.dart';
import 'package:sannithi_app/ui/screens/stock_in_screen.dart';
import 'package:sannithi_app/ui/screens/stock_out_screen.dart';
import 'package:sannithi_app/ui/widgets/app_back_button.dart';

class ProductdetailsScreen extends StatefulWidget {
  const ProductdetailsScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductdetailsScreen> createState() => _ProductdetailsScreenState();
}

class _ProductdetailsScreenState extends State<ProductdetailsScreen> {
  void refresh() {
    setState(() {});
  }

  void stockInPressed() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            StockInScreen(product: widget.product, onChanged: refresh),
      ),
    );
  }

  void stockOutPressed() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            StockOutScreen(product: widget.product, onChanged: refresh),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: 56,
        title: const Text('Product Details'),
        leading: const AppBackButton(),
      ),
      body: Center(
        child: Column(
          children: [
            Text(
              product.name,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 5),
            Text(
              formatMoney(product.price),
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 10),
            Text(
              'Current Stock: ${product.stockQuantity} units',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w200),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                ElevatedButton(
                  onPressed: stockInPressed,
                  child: const Text('+ Stock In'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: stockOutPressed,
                  child: const Text(
                    '- Stock Out',
                    style: TextStyle(fontSize: 26),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            const Text(
              'Product Information',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 8),
            ListTile(
              title: const Text('Category'),
              subtitle: Text(product.category?.name ?? 'No Category'),
            ),
          ],
        ),
      ),
    );
  }
}
