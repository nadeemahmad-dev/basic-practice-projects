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
      title: 'Range',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),

      ),
      home: const MyHomePage(title: 'Range Slider'),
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
 RangeValues values= RangeValues(0,50);
  @override
  Widget build(BuildContext context) {
 RangeLabels labels=RangeLabels(values.start.toString(), values.end.toString());
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body:Center(
        child: RangeSlider(
          values: values,
          labels: labels,
          divisions: 10,
          activeColor: Colors.greenAccent,
          inactiveColor: Colors.greenAccent.shade100,
          min: 0,
          max: 50,
          onChanged: (newvalue){
            values=newvalue;
            setState(() {

            });

          },
        ),
      )

    );

  }
}
