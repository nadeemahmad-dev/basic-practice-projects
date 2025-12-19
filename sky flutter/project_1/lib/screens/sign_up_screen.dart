import 'package:flutter/material.dart';
import 'package:project_1/screens/email_confirmation_screen.dart';
import 'package:project_1/screens/sign_in_screen.dart';
import 'package:project_1/utils/buttons.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
   var fname =TextEditingController();
  var lname =TextEditingController();
  var username  =TextEditingController();
  var email  =TextEditingController();
  var password  =TextEditingController();
  bool checkvalue= false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MYColors.bgColor,
      body: SingleChildScrollView(
        child: Padding(padding:EdgeInsets.only(left: 30,right: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 40.0),
                  child: Container(
                    decoration: BoxDecoration(
                          border: Border.all(color: Colors.black),
                          borderRadius: BorderRadius.circular(5)
                        ),
                    child: InkWell(
                      
                      onTap: (){Navigator.pop(context);}, child: const Icon(Icons.arrow_back))),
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
                  )
              ],
            ),
            const SizedBox(height: 40,),
                  const Text('Sign Up', style: AppTextStyles.title,),
                  const Text('Create your Newzler account', style: AppTextStyles.body,),
                   const SizedBox(height: 20,),
                 Row(
                     children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('YOUR FIRST NAME', style: AppTextStyles.body,),
                             TextField(
                               controller: fname,
                               keyboardType: TextInputType.name,
                               decoration:const  InputDecoration(
                               hintText: 'Darrell',
                               hintStyle: AppTextStyles.body
                          ),
                          ),
                          ],
                          
                        ),
                      ),
                      const SizedBox(width: 30,),
                       Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                           const  Text('YOUR LAST NAME', style: AppTextStyles.body,),
                             TextField(
                               controller: lname,
                               keyboardType: TextInputType.name,
                               decoration:const  InputDecoration(
                               hintText: 'Chan',
                               hintStyle: AppTextStyles.body
                              ),
                            ),
                          ],
                          
                        ),
                      )
                  
                     ],
                   ),
                  const SizedBox(height: 10,),
                  Column(mainAxisAlignment: MainAxisAlignment.start,
                   crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                     const Text('CHOOSE YOUR USERNAME',style: AppTextStyles.body,),
                      TextField(
                        controller: username,
                        keyboardType: TextInputType.text,
                        decoration: const InputDecoration(
                        hintText: 'Darrell Chan',
                        hintStyle: AppTextStyles.body
                        )
        
                      )
                    ],
                  ),
                  const SizedBox(height: 10,),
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
                   const SizedBox(height: 10,),
                  Column(mainAxisAlignment: MainAxisAlignment.start,
                   crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                     const Text('YOUR PASSWORD',style: AppTextStyles.body,),
                      TextField(
                        controller: password,
                        keyboardType: TextInputType.visiblePassword,
                        decoration: const InputDecoration(
                        hintText: 'HD%IS_S78DJD)',
                        hintStyle: AppTextStyles.body
                        )
                      )
                    ],
                  ),
                  Row(
                    children: [
                      Checkbox(
                        checkColor: Colors.white,
                        shape: const CircleBorder(),
                        activeColor: MYColors.buttonColor,
                        value: checkvalue, onChanged: (bool? value){
                        setState(() {
                     checkvalue = value!;
          });
                      }),
                      const Text('I agree to the Newzler Terms of Service and Privacy Policy ',style: TextStyle( fontSize: 10,fontWeight: FontWeight.bold, color: Colors.black, fontFamily: 'Roboto', 
  ),)
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(child: MYButton(name: 'Sign Up',callback: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> const EmailConfirm()));
                      })),
                    ],
                  ),
                  Center(
                    child: RichText(text:  TextSpan(
                      children: [
                       const  TextSpan(
                          text: 'Already have an account?',
                          style: AppTextStyles.body
                        ),
                        WidgetSpan(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => SignInScreen(),));
                    },
                    child: const Text(
                      ' Login',
                      style: TextStyle( fontSize: 12,
                             fontWeight: FontWeight.bold,
                             color: Color(0xff209cee),
                             fontFamily: 'Roboto',
                             decoration: TextDecoration.underline,
                             decorationColor: MYColors.buttonColor,
                             decorationThickness: 2.0
                         ,
                    )
                    )))
                      ]
                    )),
                  )

          ],
        ), )
      ),
    );
  }
}