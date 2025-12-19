import 'package:flutter/material.dart';
import 'package:new_practice/button.dart';
import 'package:new_practice/splashScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'New Practice App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange
      ),
      
      home: splashScreen(),
    );
  }
}


class MyHomePage extends StatefulWidget {
   MyHomePage({super.key, required this.title});

   String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var name =TextEditingController();
  var password =TextEditingController();
@override
  Widget build(BuildContext context) {
    var arr = ['Nadeem',"Ahmad","Maitla"];
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
         title: Text('Login'),
         centerTitle: true,
         backgroundColor: Colors.orange,
        ),
        body: Wrap(
          children: [
            Container(
              height: 200,
              width: 200,
              color: Colors.blue,),
            Container(
              height: 200,
              width: 200,
              color: Colors.orange,),
            Container(  
              height: 200,
              width: 200,
              color: Colors.black,),
            Container(
              height: 100,
              width: 100,
              color: Colors.blue,),
            Container(
              height: 100,
              width: 100,
              color: Colors.pink,),
            Container(
              height: 100,
              width: 100,
              color: Colors.blue,),
            Container(
              height: 100,
              width: 100,color: Colors.red,),
            Container(
              height: 100,
              width: 100,
              color: Colors.black,),
              Container(
              height: 100,
              width: 100,
              color: Colors.amber,),

          ],
        )
      ),
    );
  }
}
