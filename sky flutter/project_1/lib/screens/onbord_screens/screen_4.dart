import 'package:flutter/material.dart';

class OnBoardScreen4 extends StatefulWidget {
  const OnBoardScreen4({super.key});

  @override
  State<OnBoardScreen4> createState() => _OnBoardScreen2State();
}

class _OnBoardScreen2State extends State<OnBoardScreen4> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/board4.png'),
            const Padding(
              padding:  EdgeInsets.only(left: 10.0),
              child:  Text(
                'Browse News From Variety Of Categories',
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