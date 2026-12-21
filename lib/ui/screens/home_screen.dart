import 'package:flutter/material.dart';
import 'package:sannithi_app/model/product.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.products,
  });

  final List<Product> products;

  int get totalProducts => products.length;

  int get totalStock {
    int total = 0;
    for (int i = 0; i < products.length; i++) {
      total += products[i].stockQuantity;
    }
    return total;
  }

  double get totalValue {
    double total = 0;
    for (int i = 0; i < products.length; i++) {
      total += products[i].stockQuantity * products[i].price;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Home',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),

      body: Center(
        child: Column(
          children: [
            ListTile(
              title: const Text('Total Products'),
              subtitle: Text('$totalProducts'),
            ),

            Row(
              children: [
                Expanded(
                  child: ListTile(
                    title: const Text('Total Stock'),
                    subtitle: Text('$totalStock'),
                  ),
                ),

                Expanded(
                  child: ListTile(
                    title: const Text('Total Value'),
                    subtitle: Text('\$${totalValue.toStringAsFixed(2)}'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                color: Colors.lightBlue,
              ),
              padding: const EdgeInsets.all(12),
              child: const Text('Keep your inventory organized and in control!',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
