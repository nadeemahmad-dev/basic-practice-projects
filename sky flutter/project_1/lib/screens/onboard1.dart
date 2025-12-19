import 'package:flutter/material.dart';
import 'package:project_1/screens/sign_up_screen.dart';

import 'package:project_1/utils/buttons.dart';
import 'package:project_1/utils/style.dart';


class BoardScreen1 extends StatefulWidget {
  const BoardScreen1({super.key});

  @override
  State<BoardScreen1> createState() => _BoardScreen1State();
}

class _BoardScreen1State extends State<BoardScreen1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              height: 300,
              child: Image.asset('assets/images/Pack01.png')),
          ),
          const SizedBox(height: 20,),
          const Padding(
            padding: EdgeInsets.only(left: 30),
            child: Text('Discover Daily News', style: AppTextStyles.subtitle,),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 30.0),
            child: Text('We birng you \ncloser to the \nnews.', style: AppTextStyles.title,),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 30, top: 10),
            child: MYButton(name: 'Get Started', callback: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> SignUpScreen()));
            }),
          )
        ],
      )
    );
  }
}