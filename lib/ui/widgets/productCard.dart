import 'package:flutter/material.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/screens/editProduct_screen.dart';
import 'package:sannithi_app/ui/widgets/deleteCard.dart';

class Productcard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  const Productcard({
    super.key,
    required this.product,
    required this.onTap,
    this.onDelete,
  });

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
}

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(15),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "\$${product.price.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "In Stock: ${product.stockQuantity}",
                    style: TextStyle(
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
                  onPressed: () => onEditPressed(context),
                  icon: Icon(Icons.edit),
                ),
                SizedBox(width: 5),
                IconButton(
                  onPressed: () => onDeletePressed(context),
                  icon: Icon(Icons.delete),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
