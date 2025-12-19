import 'package:flutter/material.dart';
import 'package:gilar_taxi_app/screens/onBoarding_screen.dart';
import 'package:gilar_taxi_app/style/style.dart';



class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
 
class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 5), () {
      // Navigate to the next screen after 3 seconds
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnBoardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primaryWhite,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
            Image.asset('assets/images/logo.png', width: 200, height: 100),
            Text.rich(
              TextSpan(
              text: 'Be your own',
              style: AppTextStyles.subtitle,
              children: [
                TextSpan(
                  text: ' Concierge.',
                  style: AppTextStyles.redHighlight,
                ),
              ],
            )),

        ],
      ),
    );
  }
}