import 'package:e_commerce_app/services/auth.dart';
import 'package:e_commerce_app/views/dashboard_view.dart';
import 'package:e_commerce_app/views/forgot_password_view.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
 TextEditingController emailController= TextEditingController(); 
 TextEditingController passwordController= TextEditingController();
 bool isLoading= false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login Screen'),centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment:MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                label: Text('Enter Your Email'),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(20)
                  ),
                  borderSide: BorderSide(color: Colors.blue)
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(20)
                  ),
                  borderSide: BorderSide(color: Colors.blue)
                ),
              ),
            ),
            const SizedBox(height: 10,),
            TextField(
              controller: passwordController,
              keyboardType: TextInputType.numberWithOptions(),
              decoration: const InputDecoration(
                label: Text('Enter Your Password'),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(20)
                  ),
                  borderSide: BorderSide(color: Colors.blue)
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(20)
                  ),
                  borderSide: BorderSide(color: Colors.blue)
                ),
              ),
            ),
            const SizedBox(height: 10,),
             ElevatedButton(
                onPressed: () async {
                  if (emailController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                       const  SnackBar(content: Text("Email cannot be empty.")));
                    return;
                  }
                  if (passwordController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Password cannot be empty.")));
                    return;
                  }
                  try{
                    isLoading=true;
                    setState(() {
                      
                    });
                    await AuthServices().
                    loginUser(email: emailController.text.toString(), 
                      password: passwordController.text.toString())
                    .then((val){
                     isLoading=false;
                     setState(() {
                       
                     });
                     if(val!.emailVerified==true){
                      Navigator.of(context).pushReplacement(
  MaterialPageRoute(builder: (context) => DashboardScreen()),
);
                     }
                     else{
                      showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: Text("Message"),
                              content:
                                  Text("Kindly verify your email address."),
                              actions: [
                                TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text("Okay"))
                              ],
                            );
                          });
                     }
                    });
                  }
                  catch(e){
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(e.toString())));
                    isLoading=false;
                    setState(() {
                      
                    });
                  }
        
          
                },
                child:isLoading ? const Center(child: CircularProgressIndicator()): const Text("Login")),
                Align(
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: () {
                  
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ForgotScreen(),));
                },
                child: const Padding(
                  padding:  EdgeInsets.only(top: 8.0, right: 16.0),
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(
                      color: Colors.blue, 
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
              
          ],
        ),
      ),
    );
  }
}