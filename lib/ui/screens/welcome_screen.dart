import 'package:flutter/material.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/ui/screens/home_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void getStartedPressed(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HomeScreen(products: productService.products),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent[600],
      body: Center(
        child: Column(
          children: [
            Image.asset('assets/images/sannithi_logo.png',
              width: 200,
            ),
            SizedBox(height: 8,),

            Text('Sannithi',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 10,),

            Text('Manage Your Inventory Offline',
              style: TextStyle( 
                fontSize: 18,
                fontWeight: FontWeight.w300,
                color: Colors.black
              ),
            ),

            Spacer(),
            ElevatedButton(
              onPressed: () => getStartedPressed(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlueAccent,
                minimumSize: Size(200, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: Text('Get Started',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
            ),

            SizedBox(height: 15,),
          ],
        ),
      ),
    );
  }
}