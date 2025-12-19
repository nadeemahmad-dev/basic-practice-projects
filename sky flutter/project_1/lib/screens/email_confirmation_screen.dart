import 'package:flutter/material.dart';
import 'package:project_1/screens/profile_pic_screen.dart';
import 'package:project_1/utils/buttons.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class EmailConfirm extends StatefulWidget {
  const EmailConfirm({super.key});

  @override
  State<EmailConfirm> createState() => _EmailConfirmState();
}

class _EmailConfirmState extends State<EmailConfirm> {
  var ccode= TextEditingController();
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: MYColors.bgColor,
      body: Padding(
      padding: const EdgeInsets.only(top:40, left:30, right: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
       children: [
         const Text('Confirm your email\naddress', style: AppTextStyles.title,),
         Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('CONFIRMATION CODE',style: AppTextStyles.body,),
            TextField(
                        controller: ccode,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                        hintText: '5  0  7  8  2',
                        hintStyle: AppTextStyles.body,
                        suffixIcon: Icon(Icons.cancel, size: 18,),
                        )
            )

          ],
         ),
         const Text('Please check your email svarup03@gmail.com to\nconfirm your registration', style: AppTextStyles.body,),
         const SizedBox(height: 30,),
         Row(
          children: [Expanded(child: 
          MYButton(name: 'Continue',callback: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> ProfilePicScreen()));
          },)
          )],
         ),
         const SizedBox(height: 15,),
          Row(
          children: [Expanded(child: 
          MYButton(name: 'Resend',callback: (){}, color: Colors.white,btcolor: Colors.black,)
          )],
         ),
       ],
      ),
    ),
    );
  }
}