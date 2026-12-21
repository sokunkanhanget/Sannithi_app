import 'package:flutter/material.dart';
import 'package:sannithi_app/model/category.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/widgets/appTextField.dart';
import 'package:sannithi_app/ui/widgets/app_back_button.dart';

class AddproductScreen extends StatelessWidget {
  const AddproductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Add Product,',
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
           
          ],
        ),
      ),
    );
  }
}
