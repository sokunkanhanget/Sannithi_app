import 'package:flutter/material.dart';
import 'package:sannithi_app/ui/screens/record_sale_screen.dart';

class AppButtonNavigation extends StatelessWidget {
  const AppButtonNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final Function(int) onTap;

  void recordSalePressed(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RecordSaleScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      type: BottomNavigationBarType.fixed,
      onTap: (index) {
        if (index == 2) {
          recordSalePressed(context);
        } else {
          onTap(index);
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.inventory), label: 'Products'),
        BottomNavigationBarItem(
          icon: Icon(Icons.add_circle),
          label: 'Record Sale',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        BottomNavigationBarItem(
          icon: Icon(Icons.warning_amber),
          label: 'Low Stock',
        ),
      ],
    );
  }
}
