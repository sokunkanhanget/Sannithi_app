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
        title: Text(
          'Edit Product,',
          style: TextStyle(
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        leading: AppBackButton(),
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
      ),
    );

  }
}