import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/Frame2.png'),
            const Padding(
              padding:  EdgeInsets.only(left: 30.0),
              child:  Text(
                'Lets Get Started',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
                ),
            ),
            const Padding(
              padding: EdgeInsets.only(left:  40),
              child: const Text(
                'Lets make your day great wth GILAR right now',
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