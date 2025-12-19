import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:gilar_taxi_app/style/style.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Padding(
        padding: const EdgeInsets.only(left: 10.0, right: 10.0, ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/Frame.png'),
            const Padding(
              padding:  EdgeInsets.only(left: 30.0,top: 10),
              child:  Text(
                'Easy booking',
                style: AppTextStyles.onboardingTitle,
                textAlign: TextAlign.center,
                ),
            ),
            const Padding(
              padding: EdgeInsets.only(left:  20,top: 5),
              child: Text(
                'We provide easy cab booking solutuin with\n reasonable price.',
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