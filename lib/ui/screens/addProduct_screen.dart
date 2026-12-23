import 'package:flutter/material.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/model/category.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/widgets/appTextField.dart';
import 'package:sannithi_app/ui/widgets/app_back_button.dart';
import 'package:uuid/uuid.dart';

class AddproductScreen extends StatelessWidget {
  const AddproductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uuid = Uuid();

    final product = Product(
      id: uuid.v4(),
      name: '',
      category: Category('Others'),
      price: 0,
      stockQuantity: 0,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Add Product,',
          style: TextStyle(
            fontSize: 28,
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
        leading: const AppBackButton(),
      ),
      body: Center(
        child: Column(
          children: [
<<<<<<< HEAD
            Apptextfield(product: product, category: Category('others')),
=======
            Apptextfield(
              product: product,
              category: Category('others'),
              onSave: productService.addProduct,
            ),
>>>>>>> 36bc7e8 (update edit and add product feature)
          ],
        ),
      ),
    );
  }
}
