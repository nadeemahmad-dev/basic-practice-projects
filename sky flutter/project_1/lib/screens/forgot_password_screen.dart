import 'package:flutter/material.dart';
import 'package:project_1/utils/button.dart';
import 'package:project_1/utils/buttons.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  var email =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MYColors.bgColor,
      
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left :30.0, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only( top: 40.0),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black),
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: InkWell(
                         onTap: (){Navigator.pop(context);},
                        child: Icon(Icons.arrow_back)),
                      
                    )
                  ),
                   Padding(
                    padding: const EdgeInsets.only(top: 40.0),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black),
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: const Icon(Icons.close),
                      
                    )
                  ),],),
                  const SizedBox(height: 40,),
                  const Text('Forgot your password?', style: AppTextStyles.title,),
                  const Text('Give your email address you used during registration', style: AppTextStyles.body,),
                   const SizedBox(height: 40,),
                  Column(mainAxisAlignment: MainAxisAlignment.start,
                   crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                     const Text('YOUR EMAIL',style: AppTextStyles.body,),
                      TextField(
                        controller: email,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                        hintText: 'abc@example.com',
                        hintStyle: AppTextStyles.body
                        )
        
                      )
                    ],
                  ),
                      const SizedBox(height: 30,),
                      ButtonStyle3(name: 'Recover', icon: Icon(Icons.email_outlined,color: Colors.white,),),
                      const SizedBox(height: 140,),
                      
                  
                   
                  
                
            ],
          ),
        ),
      ),
    );
  }
}