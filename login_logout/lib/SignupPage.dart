import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({Key? key}) : super(key: key);

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  var email = TextEditingController();
  var pass = TextEditingController();
  var cpass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sign in'),
      ),
        backgroundColor: Colors.blue.shade400,
        body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 60.0,right:8.0,left: 8.0,bottom: 8.0 ),
            child: TextField(
        controller: email,
        keyboardType: TextInputType.emailAddress,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
            label: Text('Email',style: TextStyle(fontSize: 24,color: Colors.white),),
        border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide :BorderSide(
        color:Colors.white ),),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: Colors.greenAccent),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: Colors.white),
              ),
              prefixIcon: Icon(Icons.email_outlined,color: Colors.white,)
        ),
  ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: pass,
              maxLength: 8,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                  label: Text('Password',style: TextStyle(fontSize: 24,color: Colors.white),),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide :BorderSide(
                        color:Colors.white ),),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.greenAccent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  prefixIcon: Icon(Icons.password,color: Colors.white,)
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: cpass,
              maxLength: 8,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                  label: Text('Password',style: TextStyle(fontSize: 24,color: Colors.white),),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide :BorderSide(
                        color:Colors.white ),),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.greenAccent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.white)
                  ),
                  prefixIcon: Icon(Icons.password,color: Colors.white,)
              ),
            ),
          ),
          ElevatedButton(onPressed:() {
            Fluttertoast.showToast(msg: "Sign Up SuccessFuly",
                toastLength: Toast.LENGTH_LONG,
                gravity: ToastGravity.BOTTOM,
                timeInSecForIosWeb: 1,
                textColor: Colors.white,
                fontSize: 16.0
            );
          },child: Text('Sing in'),style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))
          ),),
          Row(
            children: [
              Text('Already have Account?',style: TextStyle(
                  fontSize: 20,
                  color: Colors.white),),
              TextButton(onPressed: (){ Navigator.pushReplacementNamed(context, 'login');}, child: Text('login',style: TextStyle(
                  fontSize: 20,
                  decoration: TextDecoration.underline,
                  color: Colors.white),
              ))
            ],
          )
  ],
  ),
  ),
  );
}}
