import 'package:flutter/material.dart';

class OnBoardScreen3 extends StatefulWidget {
  const OnBoardScreen3({super.key});

  @override
  State<OnBoardScreen3> createState() => _OnBoardScreen2State();
}

class _OnBoardScreen2State extends State<OnBoardScreen3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/board3.png'),
            const Padding(
              padding:  EdgeInsets.only(left: 10.0),
              child:  Text(
                'Videos & Live News From YouTube',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                textAlign: TextAlign.center,
                ),
            ),
           
            
        
          ],
        ),
      ),
    );
  }
}