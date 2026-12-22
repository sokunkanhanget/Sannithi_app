import 'package:flutter/material.dart';
import 'package:sannithi_app/model/product.dart';
import 'package:sannithi_app/ui/widgets/app_back_button.dart';


class ProductdetailsScreen extends StatelessWidget {

  const ProductdetailsScreen({super.key, required this.product });

  final Product product;

  void stockInPressed(BuildContext context) {
    Navigator.push(
      context, 
      MaterialPageRoute(builder: (context) => StockInScreen())
    );
  }

  void stockOutPressed(BuildContext context) {
    Navigator.push(
      context, 
      MaterialPageRoute(builder: (context) => StockOutScreen())
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Product Details,',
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
            Row(
              children: [
                Expanded(child: Column(
                  children: [
                    Text(product.name,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 5,),

                    Text(product.price.toString(),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 10,),

                    Text('Current Stock: ${product.stockQuantity} units',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w200,
                      ),
                    ),

                  ],
                )),
                SizedBox(width: 5,),

                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Text(''),

                ),
             
              ],
            ),
            SizedBox(height: 15,),

            Row(
              children: [
                Container(
                  decoration: BoxDecoration(

                  ),
                  child: ElevatedButton(
                    onPressed: () => stockInPressed(context), 
                    child: Text('+ Stock In',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                      ),
                    )
                  ),
                ),
                SizedBox(width: 10,),

                Container(
                  decoration: BoxDecoration(

                  ),
                  child: ElevatedButton(
                    onPressed: () => stockOutPressed(context), 
                    child: Text('- Stock Out',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w400,
                      ),
                    )
                  ),
                )
              ],
            ),
            SizedBox(height: 15,),

            Text('Product Information',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 8,),
            Container(
              decoration: BoxDecoration(

              ),
              child: ListTile(
                title: Text('Category',
                ),
                subtitle: Text(product.category?.name ?? 'No Category',
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}