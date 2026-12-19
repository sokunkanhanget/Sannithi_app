import 'package:flutter/material.dart';

class QuantitySelector extends StatelessWidget {
  final int quantity;
  final int minQuantity;
  final int maxQuantity;
  final ValueChanged<int> onChanged;

  const QuantitySelector({
    super.key,
    required this.quantity,
    this.minQuantity = 1,
    required this.maxQuantity,
    required this.onChanged,
  });

  Widget stepButton(IconData icon, VoidCallback? onPressed) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: Size(36, 36),
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
        side: const BorderSide(color: Colors.black),
      ),
      child: Icon(icon, size: 18),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool canDecrease = quantity > minQuantity;
    bool canIncrease = quantity < maxQuantity;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        stepButton(
          Icons.remove,
          canDecrease ? () => onChanged(quantity - 1) : null,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            '$quantity',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ),
        stepButton(
          Icons.add,
          canIncrease ? () => onChanged(quantity + 1) : null,
        ),
      ],
    );
  }
}