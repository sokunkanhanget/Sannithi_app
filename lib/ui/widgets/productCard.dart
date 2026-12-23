import 'package:flutter/material.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/screens/editProduct_screen.dart';
import 'package:sannithi_app/ui/widgets/deleteCard.dart';

<<<<<<< HEAD
class Productcard extends StatelessWidget {
=======
class Productcard extends StatefulWidget {
>>>>>>> 36bc7e8 (update edit and add product feature)
  final Product product;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  const Productcard({
    super.key,
    required this.product,
    required this.onTap,
    this.onDelete,
  });

<<<<<<< HEAD
  void onEditPressed(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditproductScreen(product: product),
      ),
    );
  }

void onDeletePressed(BuildContext context) async {
  final confirm = await showDialog<bool>(
    context: context,
    builder: (context) => Deletecard(),
  );

  if (confirm == true) {
    onDelete?.call();
  }
=======
  @override
  State<Productcard> createState() => _ProductcardState();
>>>>>>> 36bc7e8 (update edit and add product feature)
}

class _ProductcardState extends State<Productcard> {
  void onEditPressed() async {
    final updatedProduct = await Navigator.push<Product>(
      context,
      MaterialPageRoute(
        builder: (_) => EditproductScreen(product: widget.product),
      ),
    );

    if (updatedProduct != null && mounted) {
      setState(() {});
    }
  }

  void onDeletePressed() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => Deletecard(),
    );

    if (confirm == true) {
      widget.onDelete?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
<<<<<<< HEAD
                  Text(
                    product.name,
                    style: TextStyle(
=======
                  Text(widget.product.name,
                    style: const TextStyle(
>>>>>>> 36bc7e8 (update edit and add product feature)
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
<<<<<<< HEAD
                  SizedBox(height: 8),
                  Text(
                    "\$${product.price.toStringAsFixed(2)}",
                    style: TextStyle(
=======
                  const SizedBox(height: 8),

                  Text( "\$${widget.product.price.toStringAsFixed(2)}",
                    style: const TextStyle(
>>>>>>> 36bc7e8 (update edit and add product feature)
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                      color: Colors.black,
                    ),
                  ),
<<<<<<< HEAD
                  SizedBox(height: 8),
                  Text(
                    "In Stock: ${product.stockQuantity}",
                    style: TextStyle(
=======
                  const SizedBox(height: 8),

                  Text("In Stock: ${widget.product.stockQuantity}",
                    style: const TextStyle(
>>>>>>> 36bc7e8 (update edit and add product feature)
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
<<<<<<< HEAD
                SizedBox(width: 5),
=======
                const SizedBox(width: 5),

>>>>>>> 36bc7e8 (update edit and add product feature)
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
