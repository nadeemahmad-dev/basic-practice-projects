import 'package:flutter/material.dart';
import 'package:project_1/screens/sign_in_screen.dart';
import 'package:project_1/utils/buttons.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: MYColors.bgColor,
      body: Padding(
        padding: EdgeInsets.only(top:20, left:30, right: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           SizedBox(
            height: 400,
            child: Image.asset('assets/images/Welcome-cuate.png'),
           ),
          const  Padding(
             padding: const EdgeInsets.only(left:15.0),
             child: Text('Welcome, Darrell',style: AppTextStyles.subtitle,),
           ),
            const  Padding(
               padding: const EdgeInsets.only(left:15.0),
               child: Text('Enjoy our best \nnews engine experience ever.', style: AppTextStyles.title,),
             ),
             Padding(
               padding: const EdgeInsets.only(left:15.0),
               child: MYButton(name: 'Let\'s Start', callback: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => const SignInScreen(),));
               }),
             ),
          ],
        ),
      ),
    );
  }
}