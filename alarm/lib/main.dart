import 'dart:convert';

import 'package:alarm/service_provider/api.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'service_provider/url.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});
   




  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        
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
  
  
 var data;
 List names=['Fajr','Dhuhr','Asr','Maghrib','Isha'];
  Future<void> fecthTiming() async{
    var response= await http.get(Uri.parse(AppUrl.timeurl));
   
   if(response.statusCode==200) {
    data=jsonDecode(response.body.toString());
   }
   else{
     print('Somethine else');
   }

  }

  @override
  Widget build(BuildContext context) {
  StateServices stateServices=StateServices();
    return Scaffold(
      backgroundColor: Colors.teal,
      body: Column(
        children: [
          FutureBuilder(future: fecthTiming(),
          builder: (context,snapshot){
            if(snapshot.connectionState==ConnectionState.waiting){
              return Text('Loading');
            }
            else{
             return Padding(
               padding: const EdgeInsets.all(10.0),
               child: ListView.separated(
                itemCount: names.length,
                itemBuilder: (context,index){
                  return ListTile(
                    leading: Icon(Icons.sunny),
                    title: Text('${names[index]}') ,
                    trailing: Text(data['data']['timings']['${names[index]}']),
                  );
                },
                separatorBuilder: (context, index) {
                 return Divider(thickness: 4,);
                },),
             );
              
            }
          },),
        ],
      )
          
    );
  }
}
