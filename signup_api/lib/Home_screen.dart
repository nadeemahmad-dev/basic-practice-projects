import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SignUp Api',),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextField(
              controller: email,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                label: Text('Email'),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                )
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: password,
              decoration: InputDecoration(
                  label: Text('Password'),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  )
              ),
            ),
            SizedBox(height: 15,),
            GestureDetector(
              onTap: (){
                login(email.text.toString(),password.text.toString());
              },
              child: Container(
                height: 50,
                width: 300,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10)
                ),
                child: Center(child: Text("Login",style: TextStyle(fontSize: 20),)),
              ),
            )

          ],
        ),
      ),
    );
  }

  void login(String email, String password) async {
  try{
    Response response= await post(Uri.parse('https://reqres.in/api/register'), // same as login process api/login
    body:{
      'email': email,
      'password': password,
    });
    if(response.statusCode==200){
     // var data=jsonDecode(response.body.toString());
     // print(data);       show data
      print("Account created SucessFully");
    }
    else
      print('Somethine Else');
  }
  catch(e){
    print(e.toString());
  }
  }
}
