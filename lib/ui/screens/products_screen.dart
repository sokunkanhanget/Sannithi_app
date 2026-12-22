import 'package:flutter/material.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/widgets/productCard.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key, required this.product});

  final List<Product> product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Products,',
          style: TextStyle(
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      body: Center(
        child: Column(
          children: [
            ListView.builder(
              itemCount: product.length,
              itemBuilder: (context, index) {
                return Productcard(
                  product: product[index], 
                  onTap: () => {
                    
                  },
                );
              },
            ),


          ],
        ),
      ),
    );
    
  }


}