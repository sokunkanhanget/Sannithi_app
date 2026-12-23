import 'package:flutter/material.dart';

class AppBackButton extends StatelessWidget{

  final String label;
  final VoidCallback? onPressed;

  const AppBackButton({
    super.key,
    this.label = 'Back',
    this.onPressed
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed ?? () => Navigator.pop(context),
      style: OutlinedButton.styleFrom(
        fixedSize: Size(55, 20),
        padding: EdgeInsets.zero,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: VisualDensity.compact,
        side: const BorderSide(
          color: Colors.black,
        ),
      ),
      child: Text(label,
        style: TextStyle(
          fontSize: 16,
        ),
      ),
    );
    
  }

}