import 'package:flutter/material.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/exception/inventory_exception.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/screens/addProduct_screen.dart';
import 'package:sannithi_app/ui/screens/productDetails_screen.dart';
import 'package:sannithi_app/ui/widgets/productCard.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key, required this.product});

  final List<Product> product;

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
<<<<<<< HEAD
=======

  void addProduct() async {
    final addedProduct = await Navigator.push<Product>(
      context,
      MaterialPageRoute<Product>(builder: (_) => const AddproductScreen()),
    );

    if (addedProduct != null) {
      setState(() {});
    }
  }

  void deleteProduct(Product product) {
    try {
      productService.deleteProduct(product.id);
      setState(() {});
    } on InventoryException catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error.message)));
    }
  }

>>>>>>> 36bc7e8 (update edit and add product feature)
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Products'),
        actions: [
          IconButton(
            tooltip: 'Add product',
<<<<<<< HEAD
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddproductScreen()),
              ).then((_) => setState(() {}));
            },
=======
            onPressed: addProduct,
>>>>>>> 36bc7e8 (update edit and add product feature)
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: widget.product.length,
        itemBuilder: (context, index) {
          return Productcard(
            product: widget.product[index],
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ProductdetailsScreen(product: widget.product[index]),
                ),
              ).then((_) => setState(() {}));
            },
            onDelete: () => deleteProduct(widget.product[index]),
          );
        },
      ),
    );
  }
}
