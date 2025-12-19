import 'package:bmi_calculator/WelcomeScreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    initialRoute:'welcome' ,
    debugShowCheckedModeBanner: false,
    routes: {
      'home':(context)=>MyApp(),
      'welcome': (context)=> WelcomeScreen(),
    },
  ));
}

class MyApp extends StatelessWidget {

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),

      ),
      home: const MyHomePage(title: 'BMI Calculator'),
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
 var wt=TextEditingController();
 var fht=TextEditingController();
 var iht=TextEditingController();
 var result;
 var msg;
 var tw;
 var tfht;
 var tiht;
 bool sh=false;
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      appBar: AppBar(

        backgroundColor: Colors.deepPurple,

        title: Text(widget.title),
      ),
      body:SingleChildScrollView(
        child: Center(
          child: Container(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('BMI' ,style: TextStyle(fontSize: 26,fontWeight: FontWeight.w700),),
                ),
                SizedBox(height: 20,),
                Padding(
                  padding:  EdgeInsets.all(8.0),
                  child: TextField(
                    controller: wt,
                    style: TextStyle(fontSize: 26 ),
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(

                      label: Text('Enter Weight in kg',style: TextStyle(fontSize: 26),),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Colors.blue
                        )
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                           color: Colors.blue
                        )
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.blue)
                      ),
                      prefixIcon: Icon(Icons.line_weight,size: 26,),
                    ),
                  ),
                ),
                SizedBox(height: 12,),
                Padding(
                  padding:  EdgeInsets.all(8.0),
                  child: TextField(
                    style: TextStyle(fontSize: 26 ),
                    controller: fht,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      label: Text('Enter height in Inch', style: TextStyle(fontSize: 26),),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: Colors.blue
                          )
                      ),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: Colors.blue
                          )
                      ),
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.blue)
                      ),
                      prefixIcon: Icon(Icons.height ,size: 26,),
                    ),
                  ),
                ),
                SizedBox(height: 12,),
                Padding(
                  padding:  EdgeInsets.all(8.0),
                  child: TextField(
                    style: TextStyle(fontSize: 26 ),
                    controller: iht,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      label: Text('Enter Weight in inch',style: TextStyle(fontSize: 26),),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: Colors.blue
                          )
                      ),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: Colors.blue
                          )
                      ),
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.blue)
                      ),
                      prefixIcon: Icon(Icons.height, size: 26,),
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                ElevatedButton(onPressed: (){
                   tw=(wt.text.toString());
                   tfht=(fht.text.toString());
                   tiht=iht.text.toString();
                  if(tw!="" && tfht!="" && tiht!=""){
                    var iwt=int.parse(tw.toString());
                    var ifht=int.parse(tfht.toString());
                    var iiht=int.parse(tiht.toString());
                    var iht=(ifht*12)+iiht;
                    var thm=(iht*2.54)/100;
                    setState(() {
                      result=iwt/(thm*thm);

                      if(result>25){
                        msg='You are Over Weighted';
                      }
                      else if (result>18){
                        msg='Your are Helthy';
                      }
                      else{
                        msg='You are UnderWeighted';
                      }
                    result='$msg \n and Your BMI is : ${result.toStringAsFixed(2)}';
                    });
                  }
                  else{
                    setState(() {
                      result="Enter All Fields";
                    });

                  }
                }, child: Text('Calculate',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500))),
                SizedBox(height: 10,),
                result!=null ? Text('$result',style: TextStyle(fontSize: 22),):SizedBox(),
              ],
          ),),
        ),
      ),
    );
  }
}
