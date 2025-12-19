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
      title: 'Basic Calulator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),

      ),
      home: const MyHomePage(title: 'Basic Calculator'),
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
var num1=TextEditingController();
var num2=TextEditingController();
var Result;

  @override
  Widget build(BuildContext context) {
 void result(String op){
   var n1=int.parse(num1.text);
   var n2=int.parse(num2.text);
   if(op=='+') {Result=n1+n2;}
   if(op=='-') {Result=n1-n2;}
   if(op=='*') {Result=n1*n2;}
   if(op=='/') {Result=n1/n2;
   Result=Result.toStringAsFixed(2);}

   setState(() {

   });
 }
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(


        title: Text(widget.title),
      ),
      body: Center(
        child: Container(
          height: 300,
          width: 300,
          
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30)
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  keyboardType: TextInputType.number,
                  controller: num1,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.orange
                      )
                    )
                  ),
                ),
              ),
              SizedBox(height: 30,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  keyboardType: TextInputType.number,
                  controller: num2,
                  decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: Colors.orange
                          )
                      )
                  ),
                ),
              ),
              SizedBox(height: 30,),
              Row(

                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(onPressed: (){
                    result('+');
                  }, child: Icon(Icons.add)),
                  ElevatedButton(onPressed: (){
                   result('-');
                  }, child: Icon(Icons.minimize)),
                  ElevatedButton(onPressed: (){
                   result('*');
                  }, child: Icon(Icons.close)),
                  ElevatedButton(onPressed: (){
                    result('/');
                  }, child: Icon(Icons.safety_divider)),
                ],
              ),
              Text('Result : $Result',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)
            ],
          ),
        ),
      )
    );
  }
}
