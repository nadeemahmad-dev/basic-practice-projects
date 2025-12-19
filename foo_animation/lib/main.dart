import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),

      ),
      home: const MyHomePage(title: 'Animation'),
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
var _width=200.0;
var _height=200.0;
bool flag=true;
var bgcolor=Colors.blue;
Decoration myDoc=BoxDecoration(
  borderRadius: BorderRadius.circular(23),
  color: Colors.blue,
);
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
                width: _width,
                height: _height,
                decoration: myDoc,
                curve: Curves.ease,
                duration:Duration(seconds: 2) ),

            ElevatedButton(onPressed: (){
              setState(() {
                if(flag) {
                  _width = 100.0;
                  _height = 200.0;
                  flag=false;
                  myDoc=const BoxDecoration(
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(30)),
                    color: Colors.greenAccent,
                  );
                }
                else{
                  _width=200;
                  _height=100;
                  flag=true;
                  myDoc=BoxDecoration(
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(80)),
                    color: Colors.blue
                  );
                }
              });
            }, child: Text('click')),
            
          ],
        ),
      )
    );
  }
}
