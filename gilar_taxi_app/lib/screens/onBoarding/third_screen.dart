import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:gilar_taxi_app/style/style.dart';

class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/Frame2.png'),
            const Padding(
              padding:  EdgeInsets.only(left: 30.0, top: 10),
              child:  Text(
                'Lets Get Started',
                style: AppTextStyles.onboardingTitle,
                textAlign: TextAlign.center,
                ),
            ),
            const Padding(
              padding: EdgeInsets.only(left:  20,top: 5),
              child: Text(
                'Lets make your day great wth GILAR right now',
                style: AppTextStyles.description,
                textAlign: TextAlign.center,
                ),
            ),
              
        
          ],
        ),
      ),
    );
  }
}