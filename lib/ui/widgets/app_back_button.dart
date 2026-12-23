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
    return IconButton(
      onPressed: onPressed ?? () => Navigator.pop(context),
      tooltip: label,
      icon: const Icon(Icons.arrow_back),
    );
  }
}