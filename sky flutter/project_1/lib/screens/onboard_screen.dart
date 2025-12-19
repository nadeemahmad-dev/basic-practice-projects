import 'package:flutter/material.dart';
import 'package:project_1/screens/onbord_screens/screen_1.dart';
import 'package:project_1/screens/onbord_screens/screen_2.dart';
import 'package:project_1/screens/onbord_screens/screen_3.dart';
import 'package:project_1/screens/onbord_screens/screen_4.dart';
import 'package:project_1/utils/button.dart';
import 'package:project_1/utils/buttons.dart';
import 'package:project_1/utils/colors.dart';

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
        leading: Container(),
        actions: const [
          Padding(
            padding: EdgeInsets.only(top: 30,right: 30),
            child: Text('Skip',style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),),
          )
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
                OnBoardScreen1(),
                OnBoardScreen2(),
                OnBoardScreen3(),
                OnBoardScreen4()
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
                const SizedBox(width: 5,),
                CustomIndicator(active: index==3),
              ],
            ),
           SizedBox(height: 40,),
           ButtonStyle3(name: 'Continue with Email',icon: Icon(Icons.email,color: Colors.white,),bgcolor: Colors.black,),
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
        color: active? MYColors.buttonColor:Colors.grey
      ),
      width: active?25:10,
      height: 10,
    );
    
  }
}