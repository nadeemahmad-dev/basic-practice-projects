import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController controller= AnimationController(duration: Duration(seconds: 5), vsync: this)..repeat();
  @override

  @override
 void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 5), () {
      controller.dispose();
      Navigator.pushReplacementNamed(context, 'home');

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(animation: controller, builder: (BuildContext context, Widget ? child){
              return Transform.rotate(angle: controller.value * 2.0 * math.pi,
              child: Container(
                  height: 200,
                  width: 200,
                  child: Center(child: Image.asset('asset/images/virus.png'))),);
            }),
            SizedBox(height: MediaQuery.of(context).size.height * 0.08,),
          const  Align(
                alignment: Alignment.center,
                child: Text('Covid-19 \n Tracker App',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white,),textAlign: TextAlign.center,))
          ],
        ),
      )
    );
  }
}
