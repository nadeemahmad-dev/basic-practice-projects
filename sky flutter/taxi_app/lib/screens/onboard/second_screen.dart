import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/Frame1.png'),
            const Padding(
              padding:  EdgeInsets.only(left: 30.0),
              child:  Text(
                'Verified Drivers',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
                ),
            ),
            const Padding(
              padding: EdgeInsets.only(left:  40),
              child: const Text(
                'All of the drivers and their vehicles documents\n are verified by our system',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
                ),
            ),
              
        
          ],
        ),
      ),
    );
  }
}