import 'package:flutter/material.dart';
import 'package:gilar_taxi_app/components/button.dart';
import 'package:gilar_taxi_app/screens/login_screen.dart';
import 'package:gilar_taxi_app/style/style.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DoneScreen extends StatefulWidget {
  const DoneScreen({super.key});

  @override
  State<DoneScreen> createState() => _DoneScreenState();
}

class _DoneScreenState extends State<DoneScreen> {
  String? user_role;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    SharedPreferences.getInstance().then((prefs) {
      setState(() {
        user_role = prefs.getString('user_role');
      });
    });
  }
  
  @override
  Widget build(BuildContext context) {
    String p_title='Verified Successfully';
    String p_desc='Your account has been verified succssfully. You \ncan now use our app to book the cabs. \nHave a great day!';
    String r_title='Account Created';
    String r_desc='Your form has been submitted succfully. \nApproving prcess usually takes us about 3 - 5 days but we will do our best to get back to you sooner.';


    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
        leading: Container(),
        backgroundColor: Colors.transparent,
      ),
      body: Padding(padding: EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 50,),
          user_role=='driver'? Image.asset('assets/images/Frame 4.png',): Image.asset('assets/images/Frame 3.png',),
          SizedBox(height: 20,),
          user_role=='driver'? Text(r_title, style: AppTextStyles.Title,): Text('$p_title', style: AppTextStyles.Title,),
          SizedBox(height: 10,),
          user_role=="driver"? Text('$r_desc', style: AppTextStyles.description, textAlign: TextAlign.center,): Text('$p_desc', style: AppTextStyles.description, textAlign: TextAlign.center,),
          Spacer(),
          CustomButton1(title: 'Got it!', callback: (){
            Navigator.push(context, MaterialPageRoute(builder:  (context) => const LoginScreen()));
          }),
          SizedBox(height: 30,),
        ],
      ),
      ),
    );
    
  }

}