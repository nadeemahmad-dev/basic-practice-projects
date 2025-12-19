import 'package:flutter/material.dart';
import 'package:shared_preferance/login.dart';
import 'package:shared_preferences/shared_preferences.dart';


class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  var email= TextEditingController();
  var password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.teal,
        drawer: Drawer(
          child: ListView(
            children: [
              const UserAccountsDrawerHeader(
                accountName: Text('Nadeem'), 
                accountEmail: Text('nadeemahmadmaitla@gmail.com'),
                currentAccountPicture: CircleAvatar(backgroundImage: NetworkImage('https://images.pexels.com/photos/1043474/pexels-photo-1043474.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2')),),
              ListTile(
    
                title: Text('Login'),
                leading: Icon(Icons.home),
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                }
              ),
              ListTile(
                title: const Text('SignUp'),
                leading: const Icon(Icons.login_outlined),
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>SignupScreen()));
                }
              ),
            ],
          ),
        ),
        appBar: AppBar(
          title: const Text('Singup'),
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
                 style: TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    label: Text('Enter Email'),
                    fillColor: Colors.white,
                  labelStyle: TextStyle(color: Colors.white),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      borderSide: BorderSide(color: Color(0xffE7E4E8))
                      ),
                      focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      borderSide: BorderSide(color: Color(0xffE7E4E8))
                      ),
                      prefixIcon: Icon(Icons.email, color: Colors.white,)
                    )
                  ),
              ),
                Padding(
                  padding: const EdgeInsets.only( left: 20, right: 20),
                  child: TextFormField(
                  controller: password,
                  keyboardType: TextInputType.visiblePassword,
                  style: TextStyle(color: Colors.white),
                  
                  decoration: const InputDecoration(
                    fillColor: Color(0xffF8F9FA),
                  
                    
                    label: Text('Enter Your Password'),
                    labelStyle: TextStyle(color: Colors.white),
                    enabledBorder: OutlineInputBorder(
                      
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      borderSide: BorderSide(color: Color(0xffE7E4E8))
                      ),
                      focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      borderSide: BorderSide(color: Color(0xffE7E4E8))
                      ),
                      prefixIcon: Icon(Icons.lock, color: Colors.white,)
                    )
                  ),
                ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: () async{
               var peref= await SharedPreferences.getInstance();
               peref.setString('email', email.text.toString());
               peref.setString('password', password.text.toString());
               Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginScreen()));
      
              }, style: ElevatedButton.styleFrom(backgroundColor:  Colors.blue, minimumSize: Size(200, 40)), child: Text('SignUp', style: TextStyle(color: Colors.black),)),
            ),
             Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already have an Accoun?"),
                InkWell(onTap: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                },child: Text(' Login',style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),)),
              ],
            )
      
        ]),
      ),
      
      
    );
    
    
  }
}