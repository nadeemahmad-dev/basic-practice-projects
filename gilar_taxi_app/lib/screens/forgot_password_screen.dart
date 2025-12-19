import 'package:flutter/material.dart';
import 'package:gilar_taxi_app/components/button.dart';
import 'package:gilar_taxi_app/provider/loader_provider.dart';
import 'package:gilar_taxi_app/screens/login_screen.dart';
import 'package:gilar_taxi_app/services/auth.dart';
import 'package:gilar_taxi_app/style/style.dart';
import 'package:provider/provider.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController =TextEditingController();
  @override
  Widget build(BuildContext context) {
    final Loader= Provider.of<LoaderProvider>(context);
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
         backgroundColor: Colors.transparent,
      ),
      body: Padding(padding: EdgeInsets.all(24),
      child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20,),
              Text(
              "Forgot\nPassword",
              style: AppTextStyles.Title.copyWith(fontSize: 32),
            ),
            const SizedBox(height: 40),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.email_outlined),
                hintText: "Email",
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20,),
            CustomButton1(
              title: 'Reset Password', 
              isLoading: Loader.isLoading,
              callback: () async{
                if(_emailController.text.isEmpty){
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter your email'))
                  );
                  return;
                }
              try{
                Loader.setLoading(true);
               await AuthServices().forgotPassword(_emailController.text.toString())
               .then((val){
                Loader.setLoading(false);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Reset Password link sent on your Email'))
                );
                Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginScreen()));
               });
              }
              catch(e){
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(e.toString()))
                );

              }
              }
              )
            ],
      ),
      ),
    );
  }
}