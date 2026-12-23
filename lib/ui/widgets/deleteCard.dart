import 'package:flutter/material.dart';

class Deletecard extends StatelessWidget {

  const Deletecard({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Delete Product'),
      content: Text('Do you want to delete this product?'),
      actions: [
        TextButton(
          onPressed: () => {
            Navigator.pop(context,false)
          }, 
          child: Text('Cancel')
        ),
        SizedBox(width: 10,),
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: Colors.red,
          ),
          onPressed: () => {
            Navigator.pop(context,true)
          }, 
          child: Text('Delete')
        ),            
      ],
    );
  }

}