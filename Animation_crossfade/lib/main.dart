import 'dart:async';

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
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Foo Animation'),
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
  bool ani=true;
@override
  void initState() {
    // TODO: implement initState
    Timer(Duration(seconds: 5), () {
      reload();
    });
  }
  void reload(){
  setState(() {
    ani=false;
  });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: AnimatedCrossFade(firstChild: Center(child: Container(child: Text("Hello"))), secondChild: Center(child: Container(child: Text('World'))), crossFadeState:
        ani? CrossFadeState.showFirst:
          CrossFadeState.showSecond, duration: Duration(seconds: 3)),
    );
  }


}
