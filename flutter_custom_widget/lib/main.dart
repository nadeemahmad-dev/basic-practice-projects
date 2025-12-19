import 'package:flutter/material.dart';
import 'package:flutter_custom_widget/ui_helper/widget/Rounded_button.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Custom Widget',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(


      ),
      home: const MyHomePage(title: 'Custom Widget'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});



  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,

        title: Text(widget.title),
      ),
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Container(
              width: 100,
              child: RoundedButton(btnname: 'Play',icon: Icon(Icons.play_arrow),textStyle: TextStyle(fontSize: 12),callBack: (){
                print('login');
              },),
            ),
            Container(
              width: 100,
              child: RoundedButton(btnname: 'Log in',icon: Icon(Icons.login_rounded),bgColor: Colors.black,textStyle: TextStyle(fontSize: 12),callBack: (){
                print('login');
              },),
            ),
          ],
        ),
      )
    );
  }
}
