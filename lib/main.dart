import 'package:flutter/material.dart';
import 'package:sannithi_app/ui/screens/welcome_screen.dart';
import 'package:sannithi_app/ui/app_theme.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: AppTheme.theme,
    home: const WelcomeScreen(),
  ));
}
