import 'package:flutter/material.dart';
import 'package:taxi_app/screens/onboard/first_screen.dart';
import 'package:taxi_app/screens/onboard/second_screen.dart';
import 'package:taxi_app/screens/onboard/third_screen.dart';
import 'package:taxi_app/screens/select_country_screen.dart';
import 'package:taxi_app/utilized/button.dart';

class OnBoardScreen extends StatefulWidget {
  const OnBoardScreen({super.key});

  @override
  State<OnBoardScreen> createState() => _OnBoardScreenState();
}

class _OnBoardScreenState extends State<OnBoardScreen> {
  PageController _controller = PageController();
  int index=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: index==0? Container():IconButton(onPressed: (){
          _controller.animateToPage(index-1, duration: const Duration(microseconds: 300), curve: Curves.easeInCirc);
        }, icon: const Icon(Icons.arrow_back_outlined)),
        actions: [
          index==0? TextButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) =>SelectCountryScreen() ,));
          }, child: const  Padding(
            padding:  EdgeInsets.only(right: 15.0),
            child: Text('Skip',style: TextStyle(color: Colors.black),),
          )):Container()
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: PageView(
              controller: _controller,
              onPageChanged: (value){
                setState(() {
                  index=value;
                });
              },
              children: const [
                FirstScreen(),
                SecondScreen(),
                ThirdScreen()
              ],
              ),
            ),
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
            SizedBox(height: 10,),
            ButtonStyle1(title: index==2 ? 'Finish': 'Next', bgcolor: Colors.black,txtcolor: Colors.white, callback: (){
              index==2? Navigator.push(context, MaterialPageRoute(builder: (context) => SelectCountryScreen(),))
              :_controller.animateToPage(index+1, duration: const Duration(microseconds: 300), curve: Curves.linear);
            }),
            SizedBox(height: 20,)
            
          ],
        ),
      ),
    );
  }
}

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