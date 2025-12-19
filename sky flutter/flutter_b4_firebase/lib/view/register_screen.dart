import 'package:flutter/material.dart';
import 'package:flutter_b4_firebase/models/user.dart';
import 'package:flutter_b4_firebase/services/auth.dart';
import 'package:flutter_b4_firebase/services/user.dart';
import 'package:flutter_b4_firebase/view/login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
 TextEditingController emailController= TextEditingController(); 
 TextEditingController passwordController= TextEditingController();
 TextEditingController  nameController= TextEditingController(); 
 TextEditingController phoneController= TextEditingController();
 TextEditingController addressController= TextEditingController();
 bool isLoading= false;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: const Text('Register Screen'),centerTitle: true,),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment:MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  label: Text('Enter Your Name'),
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
                controller: phoneController,
                keyboardType: const TextInputType.numberWithOptions(),
                decoration: const InputDecoration(
                  label: Text('Enter Your Phone Number'),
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
                controller: addressController,
                decoration: const InputDecoration(
                  label: Text('Enter Your Address'),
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
                    try {
                    isLoading = true;
                    setState(() {});
                    await AuthServices()
                        .registerUser(
                            email: emailController.text,
                            password: passwordController.text)
                        .then((val) async {
                      await UserServices()
                          .createUser(UserModel(
                              docId: val!.uid.toString(),
                              email: emailController.text,
                              phoneNumber: phoneController.text,
                              name: nameController.text,
                              address: addressController.text,
                              createdAt: DateTime.now().millisecondsSinceEpoch))
                          .then((val) {
                        isLoading = false;
                        setState(() {});
                        showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: Text("Message"),
                                content:
                                    Text("User has been registered successfully"),
                                actions: [
                                  TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: Text("Okay"))
                                ],
                              );
                            });
                      });
                    });
                  }
                    catch(e){
                      isLoading=false;
                    setState(() {
                      
                    });
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(e.toString())));

                    }
          
            
                  },
                  child:isLoading ? const Center(child: CircularProgressIndicator()): const Text("Regster")),
                  ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                  }, child: Text('Login'))
            ],
          ),
        ),
      ),
    );
  }
}