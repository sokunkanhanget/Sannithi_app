import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:sannithi_app/model/category.dart';

class Apptextfield extends StatefulWidget{

  const Apptextfield({
    super.key
  });

  @override
  State<Apptextfield> createState() => _ApptextfieldState();
}

class _ApptextfieldState extends State<Apptextfield> {
  String productName = '';
  double price = 0;
  int stockQuantity = 0;
  Category? selectedCategory;
  
  final List<Category> categories = [
    Category('Fruits'),
    Category('Vegetables'),
    Category('Drinks'),
    Category('Snacks'),
    Category('Others'),
  ];

  void onSavedPressed() {

  }

  void onSelectedPressed() {

  }

  @override
  Widget build(BuildContext context) {
    return Column(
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
          onChanged: (value) {
            setState(() {
              productName = value;
            });
          },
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
                  onChanged: (value) {
                    setState(() {
                      price= double.tryParse(value);
                    });
                  },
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
                  onChanged: (value) {
                    setState(() {
                      stockQuantity = int.tryParse(value);
                    });
                  },
                ),                
              ],
            ),
          ]
        ),
        SizedBox(height: 10,),

        DropdownButtonFormField<Category>(
          value: selectedCategory,
          decoration: InputDecoration(

          ),
          items: categories.map((Category) {
            return DropdownMenuItem<Category>(
              child: Text(categories.name),
            );
          }).toList() , 
          onChanged: (value) {
            setState(() {
              seclect
            });
          }
        ),

        Container(
          decoration: BoxDecoration(
            color: Colors.lightBlue,
            borderRadius: Bordx erRadius.circular(5),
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
    );
  }
}