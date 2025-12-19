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
      title: 'Positioned Widget',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),

      ),
      home: const MyHomePage(title: 'Positioned Widget'),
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



        title: Text(widget.title),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            Positioned(
              left: 100,
              top: 100,
              child: Container(
                width: 100,
                height: 100,
                color: Colors.greenAccent,
              ),
            ),
            Positioned(
              top: 200,
              right: 100,
              child: Container(
                width: 100,
                height: 100,
                color: Colors.blue,
              ),
            ),
            Positioned(
              top: 300,
              right: 10,
              child: Container(
                width: 100,
                height: 100,
                color: Colors.blue,
              ),
            ),
            Container(
              width: 100,
              height: 100,
              color: Colors.orange,
            )
          ],
        ),
      )
    );
  }
}
