import 'package:flutter/material.dart';
import 'package:flutter_themeandstyle/ui_helper/ui.dart';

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

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        textTheme:  TextTheme(
          displayLarge: TextStyle(fontSize: 30 , fontWeight: FontWeight.w700),
          displaySmall: TextStyle(fontSize: 20 , fontWeight: FontWeight.w500)
        ),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          Text('hello',style: Text24()),
          Text('hy',style: Theme.of(context).textTheme.displaySmall,),
          Text('How are ',style: Theme.of(context).textTheme.displayLarge,),
          Text('You',style: Text11(),), // in ui_helper Folder
        ],
      )
    );
  }
}
