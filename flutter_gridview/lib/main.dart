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
      home: const MyHomePage(title: 'Grid View'),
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
 var arrColor=[Colors.green,Colors.red,Colors.black,Colors.blue,Colors.indigo,Colors.orange,Colors.yellow,Colors.greenAccent];
    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      /// Wrap with Container if you need give width
      body: /*Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 400,
            height: 300,
            child: GridView.count(crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            children: [
              Container(color: Colors.lightGreen,),
              Container(color: Colors.deepOrange,),
              Container(color: Colors.indigoAccent,),
              Container(color: Colors.black,),
              Container(color: Colors.green,),
              Container(color: Colors.lightGreen,),
              Container(color: Colors.deepOrange,),
              Container(color: Colors.indigoAccent,),
              Container(color: Colors.black,),
              Container(color: Colors.green,),

            ],),
          ),
          Container(height: 20,),
          Container(
            height: 200,
            child: GridView.extent(maxCrossAxisExtent: 100,
            children: [
              Container(color: Colors.lightGreen,),
              Container(color: Colors.deepOrange,),
              Container(color: Colors.indigoAccent,),
              Container(color: Colors.black,),
              Container(color: Colors.green,),
              Container(color: Colors.lightGreen,),
              Container(color: Colors.deepOrange,),
              Container(color: Colors.indigoAccent,),
              Container(color: Colors.black,),
              Container(color: Colors.green,),

            ],),
          )

        ],*/
      GridView.builder( itemBuilder: (context, index) {
        return Container(color: arrColor[index]);
      },
      itemCount: arrColor.length,gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 100,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),),

    );
  }
}
