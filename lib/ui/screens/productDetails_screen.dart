import 'package:flutter/material.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/screens/stock_in_screen.dart';
import 'package:sannithi_app/ui/screens/stock_out_screen.dart';
import 'package:sannithi_app/ui/widgets/app_back_button.dart';

class ProductdetailsScreen extends StatelessWidget {
  const ProductdetailsScreen({super.key, required this.product});

  final Product product;

  void stockInPressed(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => StockInScreen(product: product)),
    );
  }

  void stockOutPressed(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => StockOutScreen(product: product)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Product Details,',
          style: TextStyle(
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        leading: AppBackButton(),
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
              product.price.toString(),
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
                  onPressed: () => stockInPressed(context),
                  child: const Text('+ Stock In'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => stockOutPressed(context),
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
