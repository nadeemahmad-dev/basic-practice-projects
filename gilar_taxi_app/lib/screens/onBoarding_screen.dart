import 'package:flutter/material.dart';
import 'package:gilar_taxi_app/components/button.dart';
import 'package:gilar_taxi_app/screens/country_screen.dart';
import 'package:gilar_taxi_app/screens/onBoarding/first_screen.dart';
import 'package:gilar_taxi_app/screens/onBoarding/second_screen.dart';
import 'package:gilar_taxi_app/screens/onBoarding/third_screen.dart';
import 'package:gilar_taxi_app/style/style.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<OnBoardingScreen> {
  final PageController _controller = PageController();
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: index==0? Container(): IconButton(
          icon: const Icon(Icons.arrow_back_outlined),
          onPressed: () {
            _controller.animateToPage(
              index - 1,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInCirc,
            );
          },
        ),
        actions: [
          index==0? TextButton(onPressed: (){
           Navigator.push(context, MaterialPageRoute(builder: (context) =>CountrySelectScreen() ,));
          }, child: const  Padding(
            padding:  EdgeInsets.only(right: 15.0),
            child: Text('Skip',style: TextStyle(color: Colors.black),),
          )):Container()
        ],
      
    ),
    body: Padding(padding: EdgeInsets.all(8.0),
    child: Column(
      children: [
       Expanded(
        child: PageView(
          controller: _controller,
          onPageChanged: (value) {
            setState(() {
              index = value;
            });
          },
          children: [
            FirstScreen(),
            SecondScreen(),
            ThirdScreen(),
          ],
        )),
        Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomIndicator(active: index==0),
                const SizedBox(width: 5,),
                CustomIndicator(active: index==1),
                const SizedBox(width: 5,),
                CustomIndicator(active: index==2),
              ],
            ),
        const SizedBox(height: 20,),
        CustomButton1(title: index == 2 ? 'Finish' : 'Next', callback: (){
          index==2? Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const CountrySelectScreen())): _controller.animateToPage(
            index + 1,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInCirc,
          );
        },),
        SizedBox(height: 20,),
      ],
    ),
    ),
    
    
    );
  }
}

// ignore: must_be_immutable
class CustomIndicator extends StatelessWidget {
  bool active;
   CustomIndicator({super.key, required this.active} );

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(microseconds: 500),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: active? Colors.black:Colors.grey
      ),
      width: active?30:10,
      height: 10,
    );
    
  }
}