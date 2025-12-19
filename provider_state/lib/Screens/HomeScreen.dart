import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_state/Provider/HomeScreenProvider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    
    Timer.periodic(Duration(seconds: 1), (timer) {
     final countProvider =Provider.of<CountProvider>(context,listen: false);
     countProvider.setCount();
     });
  }
  @override
  Widget build(BuildContext context) {
    final countProvider =Provider.of<CountProvider>(context,listen: false);
  
    return Scaffold(
      appBar: AppBar(
        title: Text('Provider State'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Consumer<CountProvider>(builder: (context,value,child){
             return  Text(value.count.toString(),style: TextStyle(fontSize: 50),);
            }),
          ],
        )),
    );
  }
}