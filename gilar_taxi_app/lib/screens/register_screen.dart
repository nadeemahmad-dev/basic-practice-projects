import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gilar_taxi_app/components/button.dart';
import 'package:gilar_taxi_app/model/user.dart';
import 'package:gilar_taxi_app/provider/loader_provider.dart';
import 'package:gilar_taxi_app/provider/password_toggle_provider.dart';
import 'package:gilar_taxi_app/screens/car_registration_screen.dart';
import 'package:gilar_taxi_app/screens/login_screen.dart';
import 'package:gilar_taxi_app/screens/phone_verification_screen.dart';
import 'package:gilar_taxi_app/services/auth.dart';
import 'package:gilar_taxi_app/services/user.dart';
import 'package:gilar_taxi_app/style/style.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();  
  final TextEditingController _cnfpasswordController = TextEditingController();  
  final TextEditingController _nameController = TextEditingController();  
  String? userRole;
  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((prefs) {
      final role = prefs.getString('user_role');
      userRole = role;
      if (role == null) {
        // If no role is set, you can handle it accordingly
        print('No user role found');
      } else {
        // Use the role as needed
        print('User role: $role');
      } 
      print('User role: $role');
    });
    // You can add any initialization logic here if needed
  }
  @override
  Widget build(BuildContext context) {
    final passwordProvider = Provider.of<PasswordVisibilityProvider>(context);
    final Loader = Provider.of<LoaderProvider>(context);
    return  Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar( 
        backgroundColor: Colors.transparent,
      ),
      body:  Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Text(
              "Create\nyour account",
              style: AppTextStyles.Title.copyWith(fontSize: 32),
            ),
            const SizedBox(height: 40),
            TextField(
              controller: _nameController,
              keyboardType: TextInputType.name,
              textInputAction: TextInputAction.next,
              onSubmitted: (_) {
                FocusScope.of(context).nextFocus();
              },
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.person_outline),
                hintText: "Full Name",
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              onSubmitted: (_) {
                FocusScope.of(context).nextFocus();
              },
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
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              keyboardType: TextInputType.visiblePassword,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) {
                FocusScope.of(context).nextFocus();
              },
              obscureText: !passwordProvider.isVisible,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.lock_outline),
                hintText: "Password",
                filled: true,
                fillColor: Colors.grey[200],
                suffixIcon: IconButton(
                  icon: Icon(
                    passwordProvider.isVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: passwordProvider.toggleVisibility,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _cnfpasswordController,
              keyboardType: TextInputType.visiblePassword,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) {
                FocusScope.of(context).unfocus();
              },
              obscureText: !passwordProvider.isVisible,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.lock_outline),
                hintText: "Confirm Password",
                filled: true,
                fillColor: Colors.grey[200],
                suffixIcon: IconButton(
                  icon: Icon(
                    passwordProvider.isVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: passwordProvider.toggleVisibility,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 40),
            CustomButton1(
              title: 'Create Account', 
              isLoading: Loader.isLoading,
              callback: () async{
                    if (_emailController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                         const  SnackBar(content: Text("Email cannot be empty.")));
                      return;
                    }
                    if (_nameController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                         const  SnackBar(content: Text("Name cannot be empty.")));
                      return;
                    }
                    if (_passwordController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Password cannot be empty.")));
                      return;
                    }
                    if (_passwordController.text.toString() != _cnfpasswordController.text.toString()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Password cannot Match.")));
                      return;
                    }
                    try {
                    Loader.setLoading(true);
                    await AuthServices()
                        .registerUser(
                            email: _emailController.text,
                            password: _passwordController.text)
                        .then((val) async {
                        final userid = val!.uid.toString();
                      await UserServices()
                          .createUser(UserModel(
                              docId: userid.toString(),
                              email: _emailController.text,
                              name: _nameController.text,
                              createdAt: DateTime.now().millisecondsSinceEpoch))
                          .then((val) {
                        Loader.setLoading(false);
                        userRole == 'driver'
                            ? Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => CarRegistration(uid: userid)))
                            : {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>  PhoneVerificationScreen(userid: userid,)),
                                ),
                              };
                        
                      });
                    });
                  }
                    catch(e){
                      Loader.setLoading(false);
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(e.toString())));

                    }
          
              

            }),
            const Spacer(),
            Center(
              child: RichText(
                text: TextSpan(
                  text: "Don’t have an account? ",
                  style: const TextStyle(
                    color: Colors.black,
                    fontFamily: 'Poppins',
                  ),
                  children: [
                    TextSpan(
                      recognizer: TapGestureRecognizer()..onTap = () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      text: "Sign in",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}