import 'package:flutter/material.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/screens/editProduct_screen.dart';
import 'package:sannithi_app/ui/widgets/deleteCard.dart';

class Productcard extends StatefulWidget {
  const Productcard({
    super.key,
    required this.product,
    required this.onTap,
    this.onDelete,
  });

  final Product product;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  @override
  State<Productcard> createState() => _ProductcardState();
}

class _ProductcardState extends State<Productcard> {
  void onEditPressed() async {
    final updatedProduct = await Navigator.push<Product>(
      context,
      MaterialPageRoute<Product>(
        builder: (_) => EditproductScreen(product: widget.product),
      ),
    );

    if (updatedProduct != null) {
      setState(() {});
    }
  }

  Future<void> onDeletePressed() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => const Deletecard(),
    );

    if (confirm == true) {
      widget.onDelete?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.product.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Text('\$${widget.product.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Text('In Stock: ${widget.product.stockQuantity}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(
                  onPressed: onEditPressed,
                  icon: const Icon(Icons.edit),
                ),
                const SizedBox(width: 5),
                IconButton(
                  onPressed: onDeletePressed,
                  icon: const Icon(Icons.delete),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
