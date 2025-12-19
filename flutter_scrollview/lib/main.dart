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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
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
        title: Text(widget.title),
      ),
      body:Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height:300,
                margin: EdgeInsets.only(bottom :8),
                child: Image.asset('assets/images/a.jpg'),
                ),
              Container(
                height:300,
                margin: EdgeInsets.only(bottom :8),
                child: Image.asset('assets/images/b.jpg'),
              ),
              Container(
                height:300,
                margin: EdgeInsets.only(bottom :8),
                child: Image.asset('assets/images/c.jpg'),
              ),
              Container(
                height:300,
                margin: EdgeInsets.only(bottom :8),
                child: Image.asset('assets/images/d.jpg'),
              ),
              Container(
                height:300,
                margin: EdgeInsets.only(bottom :8),
                child: Image.asset('assets/images/e.jpg'),
              ),
              Container(
                height:300,
                margin: EdgeInsets.only(bottom :8),
                child: Image.asset('assets/images/f.jpg'),
              ),
              Container(
                height:300,
                margin: EdgeInsets.only(bottom :8),
                child: Image.asset('assets/images/g.jpg'),
              ),
              Container(
                height:300,
                margin: EdgeInsets.only(bottom :8),
                child: Image.asset('assets/images/h.jpg'),
              ),
              Container(
                height:300,
                margin: EdgeInsets.only(bottom :8),
                child: Image.asset('assets/images/i.jpg'),
              ),

            ],
          ),
        ),
      ),
    );

  }
}
