import 'package:flutter/material.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/widgets/appTextField.dart';
import 'package:sannithi_app/ui/widgets/app_back_button.dart';

class EditproductScreen extends StatelessWidget {
  const EditproductScreen({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
<<<<<<< HEAD
        automaticallyImplyLeading: false,
        leadingWidth: 56,
        title: const Text('Edit Product'),
        leading: const AppBackButton(),
      ),
      body: Center(
        child: Column(
          children: [
            Apptextfield(
              category: product.category,
              product: product,
            ),
          ],
        ),
=======
        title: const Text('Edit Product'),
        leading: const AppBackButton(),
>>>>>>> 36bc7e8 (update edit and add product feature)
      ),
      body: Apptextfield(category: product.category, product: product),
    );
  }
}
