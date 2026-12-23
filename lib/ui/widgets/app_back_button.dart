import 'package:flutter/material.dart';

class AppBackButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  const AppBackButton({super.key, this.label = 'Back', this.onPressed});

  @override
  Widget build(BuildContext context) {
    void handlePressed() {
      if (onPressed != null) {
        onPressed!();
      } else if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }

    return IconButton(
      tooltip: label,
      onPressed: handlePressed,
      icon: const Icon(Icons.arrow_back),
      color: Colors.white,
    );
  }
}
