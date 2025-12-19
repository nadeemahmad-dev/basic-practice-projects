import 'package:flutter/material.dart';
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
    getType();
  }
  var user_type="no value";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('welcome ${user_type.toString()}'),
      ),
    );
  }
  getType()async{
  var paref= await SharedPreferences.getInstance();
  var type=paref.getString('usertype');
  print(type);
  var user_type= type ?? "no value";
  setState(() {
    
  });
}
}
