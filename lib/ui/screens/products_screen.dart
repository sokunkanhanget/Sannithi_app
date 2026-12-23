import 'package:flutter/material.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/exception/inventory_exception.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/screens/addProduct_screen.dart';
import 'package:sannithi_app/ui/screens/productDetails_screen.dart';
import 'package:sannithi_app/ui/widgets/productCard.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key, this.onChanged});

  final VoidCallback? onChanged;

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
        widget.onChanged?.call();
      }
    });
  }

  void openProductDetails(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProductdetailsScreen(product: product)),
    ).then((_) {
      if (mounted) {
        setState(() {});
        widget.onChanged?.call();
      }
    });
  }

  void deleteProduct(Product product) {
    try {
      productService.deleteProduct(product.id);
      setState(() {});
      widget.onChanged?.call();
    } on InventoryException catch (error) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final products = productService.products;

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
      body: products.isEmpty
          ? _buildEmptyState(context)
          : ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                return Productcard(
                  product: products[index],
                  onTap: () => openProductDetails(products[index]),
                  onDelete: () => deleteProduct(products[index]),
                );
              },
            ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.inventory_2_outlined, size: 48, color: primaryColor),
            const SizedBox(height: 16),
            const Text(
              'No products yet',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              'Add your first product to start tracking stock.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: addProduct,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add Product'),
            ),
          ],
        ),
      ),
    );
  }
}
