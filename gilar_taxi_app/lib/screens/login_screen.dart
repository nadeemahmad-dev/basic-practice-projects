import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gilar_taxi_app/components/button.dart';
import 'package:gilar_taxi_app/provider/loader_provider.dart';
import 'package:gilar_taxi_app/provider/password_toggle_provider.dart';
import 'package:gilar_taxi_app/screens/forgot_password_screen.dart';
import 'package:gilar_taxi_app/screens/register_screen.dart';
import 'package:gilar_taxi_app/services/auth.dart';
import 'package:gilar_taxi_app/style/style.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((prefs) {
      final role = prefs.getString('user_role');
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
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    final passwordProvider = Provider.of<PasswordVisibilityProvider>(context);
    final isLoading = Provider.of<LoaderProvider>(context);
    return Scaffold(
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
              "Login to\nyour account",
              style: AppTextStyles.Title.copyWith(fontSize: 32),
            ),
            const SizedBox(height: 40),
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
                FocusScope.of(context).unfocus();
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
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> ForgotPasswordScreen()));
                },
                child: const Text(
                  "Forgot Password?",
                  style: AppTextStyles.subtitle,
                ),
              ),
            ),
            const SizedBox(height: 20),
            CustomButton1(
            title: 'Login',
            isLoading: isLoading.isLoading,
            callback: () async {
              if (_emailController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Email cannot be empty.")));
                return;
              }
              if (_passwordController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Password cannot be empty.")));
                return;
              }
              try {
                isLoading.setLoading(true);
                final val = await AuthServices().signInUser(
                  email: _emailController.text.toString(),
                  password: _passwordController.text.toString(),
                );
                isLoading.setLoading(false);
                if (val != null && val.emailVerified) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("User logged in successfully")));
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please verify your email address.")));
                }
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(e.toString())));
                isLoading.setLoading(false);
              }
            }),
            const SizedBox(height: 20),
            Row(
              children: const [
                Expanded(child: Divider()),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text("Or continue with"),
                ),
                Expanded(child: Divider()),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _socialButton("assets/images/facebook.png"),
                _socialButton("assets/images/google.webp"),
                _socialButton("assets/images/apple.png"),
              ],
            ),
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
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.push(context,
                            MaterialPageRoute(
                              builder: (context) => const RegisterScreen(),
                            ),
                          );
                        },
                      text: "Sign up",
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
   Widget _socialButton(String assetPath) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Image.asset(assetPath, height: 34, width: 34),
      ),
    );
  }
}