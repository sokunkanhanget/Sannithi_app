import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:sannithi_app/model/category.dart';
import 'package:sannithi_app/model/product.dart';

class Apptextfield extends StatefulWidget{

  const Apptextfield({
    super.key,
    this.category,
    required this.product
  });

  final Product product;
  final Category? category;

  @override
  State<Apptextfield> createState() => _ApptextfieldState();
}

class _ApptextfieldState extends State<Apptextfield> {
  late TextEditingController nameController;
  late TextEditingController priceController;
  late TextEditingController stockController;
  Category? selectedCategory;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(
      text: widget.product.name,
    );

    priceController = TextEditingController(
      text: widget.product.price.toString(),
    );

    stockController = TextEditingController(
      text: widget.product.stockQuantity.toString(),
    );

    selectedCategory = widget.product.category;
  }

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    stockController.dispose();
    super.dispose();
  }


  final List<Category> categories = [
    Category('Fruits'),
    Category('Vegetables'),
    Category('Drinks'),
    Category('Snacks'),
    Category('Others'),
  ];

  void onSavedPressed() {
    final name = nameController.text;
    final price = double.tryParse(priceController.text);
    final stock = int.tryParse(stockController.text);
    final category = selectedCategory;

    if (name.isEmpty || price == null || stock == null || category == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields correctly')),
      );
      return;
    }

    widget.product.name = name;
    widget.product.price = price;
    widget.product.stockQuantity = stock;
    widget.product.category = category;

    Navigator.pop(context, widget.product); 
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Text('Product Name',
            style: TextStyle(

            ),
          ),
          SizedBox(height: 5,),
          TextField(
            decoration: InputDecoration(
              hintText: 'Input product name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(3),
                borderSide: BorderSide.none
              ),

            ),
            controller: nameController,
          ),
          SizedBox(height: 8,),

          Row(
            children: [
              Column(
                children: [
                  Text('Price',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 5,),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Input product price',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(3),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.grey
                    ),
                    controller: priceController,

                  ),                
                ],
              ),
              Column(
                children: [
                  Text('Stock Quantity',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.black
                    ),
                  ),
                  SizedBox(height: 5,),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Input product price',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(3),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.grey
                    ),
                    controller: stockController,

                  ),                
                ],
              ),
            ]
          ),
          SizedBox(height: 10,),

          DropdownButtonFormField<Category>(
            initialValue: selectedCategory,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
            ),
            hint: Text('Select Category'),
            items: categories.map((category) {
              return DropdownMenuItem<Category>(
                value: category,
                child: Text(category.name),
              );
            }).toList() , 
            onChanged: (value) {
              setState(() {
                selectedCategory = value;
              });
            }
          ),
          SizedBox(height: 1),

          Container(
            decoration: BoxDecoration(
              color: Colors.lightBlue,
              borderRadius: BorderRadius.circular(5),
            ),
            child: ElevatedButton(
              onPressed: onSavedPressed, 
              child: Text('Save',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w400,
                ),
              )
            ),
          )
        ],
      ),
    );
  }
}
