import 'package:flutter/material.dart';
import 'package:shared_preferance/homescreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getData();
  }
  var password= TextEditingController();
  var email= TextEditingController();
  var saveName='no Value';
  var savePass='no value';
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Login'),
          centerTitle: true,
          backgroundColor: Colors.blue,
          
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: TextField(
                controller: email,
               keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  label: Text('Enter Email'),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                    focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                    prefixIcon: Icon(Icons.email)
                  )
                ),
            ),
              Padding(
                padding: const EdgeInsets.only( left: 20, right: 20),
                child: TextField(
                controller: password,
                             keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  label: Text('Enter Your Password'),
                  enabledBorder: OutlineInputBorder(
                    
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                    focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                    prefixIcon: Icon(Icons.lock)
                  )
                ),
              ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(onPressed: (){
              print('$saveName');
              print('$savePass');

            }, style: ElevatedButton.styleFrom(backgroundColor:  Colors.blue, minimumSize: Size(200, 40)), child: Text('Login', style: TextStyle(color: Colors.black),)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Dont't have an Accoun?"),
              InkWell(onTap: (){
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>SignupScreen()));
              },child: Text(' SignUp',style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),)),
            ],
          )
          ]
        ),
      ),
    );
  }

void getData() async{
  
  var peref = await SharedPreferences.getInstance();
 var getname= peref.getString('email');
var getpass= peref.getString('password');
saveName= getname!=null ? getname : "No value";
savePass= getpass!=null ? getpass : "No value";
}
}