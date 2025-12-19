import 'package:flutter/material.dart';
import 'package:mvvm_project_1/res/components/round_button.dart';
import 'package:mvvm_project_1/utils/routes/routes_names.dart';
import 'package:mvvm_project_1/view_model/auth_view_model.dart';
import 'package:provider/provider.dart';


import '../utils/utils.dart';

class LoginScren extends StatefulWidget {
  const LoginScren({super.key});

  @override
  State<LoginScren> createState() => _LoginScrenState();
}

class _LoginScrenState extends State<LoginScren> {
ValueNotifier<bool> obsecurepassword = ValueNotifier<bool>(true);

TextEditingController _emailController=TextEditingController();

TextEditingController _passwordController=TextEditingController();
FocusNode emailFocusNode= FocusNode();
FocusNode passwordFocusNode= FocusNode();
 @override
 void dispose(){
  _emailController.dispose();
  _passwordController.dispose();
  emailFocusNode.dispose();
  obsecurepassword.dispose();
  passwordFocusNode.dispose();
 }
  @override
  Widget build(BuildContext context) {
    final authViewModel=Provider.of<AuthViewModel>(context);

    final height= MediaQuery.of(context).size.height*1;
    final width= MediaQuery.of(context).size.width*2;
    return Scaffold(
        appBar: AppBar(
          title: Text('Login'),
          centerTitle: true,backgroundColor: Colors.lightBlue,

        ),
      body: SafeArea(
        child: Center(
          child: Container(
            height: height*.5,
            width: width*.5,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,  
              children: [
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  focusNode: emailFocusNode,
                  decoration: const InputDecoration(
                    hintText: 'Enter Email',
                    label: Text('Email'),
                    prefixIcon: Icon(Icons.email)
                  
                  ),
                  onFieldSubmitted: (value){
                    Utils.fieldFocusChange(context, emailFocusNode, passwordFocusNode);
                      
                  },
                   ),
                ValueListenableBuilder(valueListenable: obsecurepassword, 
                builder: (context, value , child){
                  return TextFormField(
                    controller: _passwordController,
                    obscureText: obsecurepassword.value,
                    obscuringCharacter: '*',
                    focusNode: passwordFocusNode,
                    decoration: InputDecoration(
                      hintText: 'Password',
                      label: Text('Password'),
                      prefixIcon: Icon(Icons.lock),
                      suffix: InkWell(
                        onTap: (){
                          obsecurepassword.value=!obsecurepassword.value;
                        },
                        child: Icon(
                          obsecurepassword.value ? Icons.visibility :
                          Icons.visibility_off_outlined
                        )
                      )
                    ),
                    
                      
                  );
                }),
               
                SizedBox(height: height* .085,),
               
                RoundButton(
                title: "Login", 
                loading: authViewModel.loading,
                onpress: (){
                if(_emailController.text.isEmpty){
                  Utils.flashBarErrorMsg('Enter Email', context);
                }
                else if( _passwordController.text.isEmpty){
                  Utils.flashBarErrorMsg('Enter Password', context);
                }
                else if(_passwordController.text.length<6){
                  Utils.flashBarErrorMsg('Password at least 6 Character Minimum', context);
                }
                else{
                  Map data={
                   "email": "eve.holt@reqres.in",
                    "password": "cityslicka"
                                               };
                  authViewModel.loginApi(data,context);
                  print('Api Hit');
                }
               }),
               SizedBox(height: height* .02,),
               InkWell(onTap: (){
                Navigator.pushNamed(context, RoutesName.register);
               },child: Text("Don't have and account? Sign Up"))
                
              ],
            ),
          ),
        )),
    );
  }
}