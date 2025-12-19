import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:math_expressions/math_expressions.dart';

import 'button.dart';

void main(){return ((runApp(myApp())));
}
class myApp extends StatelessWidget {
  const myApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown
    ]);
    return MaterialApp(
      title:'Calulator',
      debugShowCheckedModeBanner: false,
      home: myHomePage(),
    );
  }

}
class myHomePage extends StatefulWidget {
  @override
  State<myHomePage> createState() => _myHomePageState();
}

class _myHomePageState extends State<myHomePage>{
  String userInput='';
  String result='';
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     backgroundColor: Colors.black,
     appBar: AppBar(
       title: Text('Calculator'),
       centerTitle: true,
     ),
     body: Column(
       children: [
         Expanded(

           child: Padding(
             padding: const EdgeInsets.only(right: 30,bottom: 20),
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.end,
               mainAxisAlignment: MainAxisAlignment.end,
               children: [
                 Align(alignment: Alignment.bottomRight,
                 child: Text('$userInput',style: TextStyle(color: Colors.white,fontSize: 30),),),

               ],
             ),
           ),
         ),
         Expanded(
           flex: 2,
           child: Column(
             children: [
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Button(name: 'AC', callback: (){userInput='';result='';setState(() {

                   });}),
                   Button(name: '+/-', callback: (){userInput+='+/-'; setState(() {

                   });}),
                   Button(name: '%', callback: (){userInput+='%';setState(() {

                   });}),
                   Button(name: '/', callback: (){
                     userInput+='/';
                     setState(() {
                     });
                   },color: Colors.orange,),
                 ],
               ),
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Button(name: '7', callback: (){userInput+='7';setState(() {

                   });}),
                   Button(name: '8', callback: (){userInput+='8';setState(() {

                   });}),
                   Button(name: '9', callback: (){userInput+='9';setState(() {

                   });}),
                   Button(name: 'x', callback: (){userInput+='*';setState(() {

                   });},color: Colors.orange,),
                 ],
               ),
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Button(name: '4', callback: (){userInput+='4';setState(() {

                   });}),
                   Button(name: '5', callback: (){userInput+='5';setState(() {

                   });}),
                   Button(name: '6', callback: (){userInput+='6';setState(() {

                   });}),
                   Button(name: '+', callback: (){userInput+='+';setState(() {

                   });},color: Colors.orange,),
                 ],
               ),
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Button(name: '1', callback: (){userInput+='1';setState(() {

                   });}),
                   Button(name: '2', callback: (){userInput+='2';setState(() {

                   });}),
                   Button(name: '3', callback: (){userInput+='3';setState(() {

                   });}),
                   Button(name: '-', callback: (){userInput+='-';setState(() {

                   });},color: Colors.orange,),
                 ],
               ),
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Button(name: '0', callback: (){userInput+='0';setState(() {

                   });}),
                   Button(name: '.', callback: (){userInput+='.';setState(() {

                   });}),
                   Button(name: 'DEL', callback: (){userInput=userInput.substring(0,userInput.length-1);setState(() {

                   });}),
                   Button(name: '=', callback: (){calculate();},color: Colors.orange,),
                 ],
               ),
             ],),
         ),
       ],
     ),
   );
  }

  void calculate() {
    Parser p=Parser();
    Expression expression=p.parse(userInput);
    ContextModel contextModel=ContextModel();
    double eval=expression.evaluate(EvaluationType.REAL, contextModel);
    result=eval.toString();
    userInput=result;
    setState(() {

    });
  }
}

