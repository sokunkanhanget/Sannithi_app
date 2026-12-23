import 'package:flutter/material.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/screens/addProduct_screen.dart';
import 'package:sannithi_app/ui/screens/productDetails_screen.dart';
import 'package:sannithi_app/ui/widgets/productCard.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key, required this.product});

  final List<Product> product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Products'),
        actions: [
          IconButton(
            tooltip: 'Add product',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddproductScreen()),
              );
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: product.length,
        itemBuilder: (context, index) {
          return Productcard(
            product: product[index],
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ProductdetailsScreen(product: product[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
