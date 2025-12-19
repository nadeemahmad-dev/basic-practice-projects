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
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  

  @override
  Widget build(BuildContext context) {
    
    return DefaultTabController(length: 3, child: Scaffold(
      bottomNavigationBar: AppBar(
        bottom: TabBar(tabs: [
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Text('Hello',style: TextStyle(fontSize: 20),),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Text("okk",style: TextStyle(fontSize: 20),),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Text(('Call'),style: TextStyle(fontSize: 20),),
          )
        ],automaticIndicatorColorAdjustment:true,splashBorderRadius: BorderRadius.circular(20),indicator: BoxDecoration(color: Colors.black),indicatorSize: TabBarIndicatorSize.tab, ),
      ),
    ));
  }
}
