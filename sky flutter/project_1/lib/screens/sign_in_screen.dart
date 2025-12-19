import 'package:flutter/material.dart';
import 'package:project_1/screens/account_screen.dart';
import 'package:project_1/screens/forgot_password_screen.dart';
import 'package:project_1/screens/forgot_username_screen.dart';
import 'package:project_1/screens/sign_up_screen.dart';
import 'package:project_1/utils/button.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  var email =TextEditingController();
  var password= TextEditingController();
  bool visible= true;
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
                  const Text('Login', style: AppTextStyles.title,),
                  const Text('Using your email or username and password', style: AppTextStyles.body,),
                   const SizedBox(height: 40,),
                  Column(mainAxisAlignment: MainAxisAlignment.start,
                   crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                     const Text('YOUR EMAIL/USERNAME',style: AppTextStyles.body,),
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
                   const SizedBox(height: 10,),
                  Column(mainAxisAlignment: MainAxisAlignment.start,
                   crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                     const Text('YOUR PASSWORD',style: AppTextStyles.body,),
                      TextField(
                        controller: password,
                        obscureText: visible,
                        keyboardType: TextInputType.visiblePassword,
                        decoration: InputDecoration(
                        hintText: 'HD%IS_S78DJD)',
                        hintStyle: AppTextStyles.body,
                        suffixIcon: InkWell(
                          onTap: (){
                            visible=!visible;
                            setState(() {
                              
                            });
                          },
                          child: visible ? Icon(Icons.remove_red_eye): Icon(Icons.visibility_off))
                        )
                      ),
                      const SizedBox(height: 30,),
                      CustomButton(name: 'Login', bgcolor: MYColors.buttonColor,txtColor: Colors.white,callback: (){
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => AccountScreen(),));
                      },),
                      const SizedBox(height: 140,),
                      Column( 
                        children: [
                          InkWell(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const ForgotPasswordScreen(),));
                            },
                            child: const Center(child: Text(' Forgot your password?', style: AppTextStyles.heading3,))),
                            SizedBox(height: 10,),
                            InkWell(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> const ForgotUsernameScreen()));
                            },
                            child: const Center(child: Text(' Forgot your username?', style: AppTextStyles.heading3,))),
                             const SizedBox(height: 10,),
                             Center(child: RichText(
                                      text:  TextSpan(
                                      text: "Don't have an account? ",
                                      style: AppTextStyles.heading3,
                                      children: [
                                            WidgetSpan(
                                              child: InkWell(
                                                onTap: (){
                                                  Navigator.push(context, MaterialPageRoute(builder: (context)=> const SignUpScreen()));
                                                },
                                                child: const Text('Sign Up',style: TextStyle(color: MYColors.buttonColor,
                                                decoration: TextDecoration.underline,
                                                fontWeight: FontWeight.bold),),
                                              ),
                                           
                                        )])))
                        ],
                      )
                    ],
                  ),
                  
                   
                  
                
            ],
          ),
        ),
      ),
    );
  }
}