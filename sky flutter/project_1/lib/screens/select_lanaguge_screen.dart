import 'package:flutter/material.dart';
import 'package:project_1/screens/my_language_screen.dart';
import 'package:project_1/screens/welcome_screen.dart';
import 'package:project_1/utils/button.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class LanguageScreen extends StatefulWidget {
   String language;
   LanguageScreen({super.key, this.language='Language'});

  @override
  State<LanguageScreen> createState() => _SelectLanguageScreenState();
}

class _SelectLanguageScreenState extends State<LanguageScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MYColors.bgColor,
      body: Padding(
        padding: EdgeInsets.only(top:30.0, left: 30, right: 20, bottom: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 400,
              child: Image.asset('assets/images/Work scene illustration Pack-07 2.png')),
              const Text('Which languages you prefer to read the \nnews?', style: AppTextStyles.heading2,textAlign: TextAlign.center,),
              CustomButton(name: widget.language, icon: Icon(Icons.arrow_drop_down_circle_outlined),callback: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>  MyLanguge()));},),
              const Spacer(),
              Row(
                children: [
                  Expanded(child: CustomButton(name: 'Skip')),
                  Expanded(child: CustomButton(name: 'Done',bgcolor: MYColors.buttonColor,txtColor: Colors.white,callback: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> WelcomeScreen()));
                  },)),
                ],
              )
            
          ],
        ),
        
      ),
    );
  }
}