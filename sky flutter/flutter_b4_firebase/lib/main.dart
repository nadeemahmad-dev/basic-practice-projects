import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_b4_firebase/view/create_task_screen.dart';
import 'package:flutter_b4_firebase/view/get_all_tasks.dart';
import 'package:flutter_b4_firebase/view/login_screen.dart';
import 'package:flutter_b4_firebase/view/register_screen.dart';
import 'package:flutter_b4_firebase/view/tasks_home_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: RegisterScreen()
    );
  }
}

