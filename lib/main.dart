import 'package:flutter/material.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/ui/screens/welcome_screen.dart';
import 'package:sannithi_app/ui/app_theme.dart';
void main() {
  if (productService.products.isEmpty) {
    seedDemoProducts();
    productService.reduceStock('P002', 18);
    saleService.addToCart('P001', 5);
    saleService.checkout();
  }

  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: AppTheme.theme,
    home: const WelcomeScreen(),
  ));
}
