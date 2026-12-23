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

  void addProduct() {
    Navigator.push<Product>(
      context,
      MaterialPageRoute<Product>(builder: (_) => const AddproductScreen()),
    ).then((addedProduct) {
      if (addedProduct != null && mounted) {
        setState(() {});
      }
    });
  }

  void openProductDetails(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductdetailsScreen(product: product),
      ),
    ).then((_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  void deleteProduct(Product product) {
    try {
      productService.deleteProduct(product.id);
      setState(() {});
    } on InventoryException catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Products'),
        actions: [
          IconButton(
            tooltip: 'Add product',
            onPressed: addProduct,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: widget.product.length,
        itemBuilder: (context, index) {
          return Productcard(
            product: widget.product[index],
            onTap: () => openProductDetails(widget.product[index]),
            onDelete: () => deleteProduct(widget.product[index]),
          );
        },
      ),
    );
  }
}
