import 'package:flutter/material.dart';
import 'package:login_logout/LoginPage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home'),),
      body: Center(
        child: ElevatedButton(
          child: Text('Logout'),
          onPressed: () async{
            var prefe= await SharedPreferences.getInstance();
            prefe.setBool('key', false);
            Navigator.pushReplacementNamed(context, 'login');
          },
          style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
        ),
      ),
    );
  }
}
