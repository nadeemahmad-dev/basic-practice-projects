import 'package:e_commerce_app/model/user.dart';
import 'package:e_commerce_app/services/auth.dart';
import 'package:e_commerce_app/services/user.dart';
import 'package:e_commerce_app/views/login_view.dart';
import 'package:flutter/material.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  TextEditingController emailController= TextEditingController(); 
 TextEditingController passwordController= TextEditingController();
 TextEditingController  nameController= TextEditingController(); 
 TextEditingController phoneController= TextEditingController();
 TextEditingController addressController= TextEditingController();
 TextEditingController cnicController= TextEditingController();
 String? selectedGender;
 bool isLoading= false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register Screen'),centerTitle: true,),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment:MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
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
                controller: cnicController,
                decoration: const InputDecoration(
                  label: Text('Enter Your Cnic'),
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
              DropdownButtonFormField<String>(
                icon: const Icon(Icons.keyboard_arrow_down_outlined),
                decoration: const InputDecoration(
                  label: Text('Select Your Gender'),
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
                value: selectedGender,
                items: <String>[
                  'Male', 'Female', 'Transgender', 
                ].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    selectedGender = newValue;
                  });
                },
              ),
              const SizedBox(height: 15,),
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
                    if (nameController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                         const  SnackBar(content: Text("Name cannot be empty.")));
                      return;
                    }
                    if (addressController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                         const  SnackBar(content: Text("Address cannot be empty.")));
                      return;
                    }
                    if (cnicController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                         const  SnackBar(content: Text("Cnic cannot be empty.")));
                      return;
                    }
                    if (selectedGender!.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                         const  SnackBar(content: Text("Please Select Gender")));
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
                              phone: int.tryParse(phoneController.text),
                              name: nameController.text,
                              address: addressController.text,
                              cnic: cnicController.text,
                              gender: selectedGender,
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
                                        Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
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
                  child:isLoading ? const Center(child: CircularProgressIndicator()): const Text("Register")),
                  Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already have an account? "),
                GestureDetector(
                  onTap: () {
                    
                    Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                  },
                  child: Text(
                    "Login",
                    style: TextStyle(
                      color: Colors.blue, 
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
                 
            ],
          ),
        ),
      ),
    );
  }
}