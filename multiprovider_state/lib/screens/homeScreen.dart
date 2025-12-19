import 'package:flutter/material.dart';
import 'package:multiprovider_state/provider/valueProvider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Multi State Provider'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Consumer<ValueProvider>(builder: (context,value, child){
              return Slider(value: value.value, onChanged: (val){
               value.setValue(val);
          });
            }),
             Consumer<ValueProvider>(builder: (context,value, child){
              return  Row(
            children: [
              Expanded(
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(color: Colors.green.withOpacity(value.value),),
                  child: Text('Container1'),
                ),
              ),
              Expanded(
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(color: Colors.red.withOpacity(value.value),),
                  child: Text('Container 2'),
                ),
              ),
      
            ],
          );
            }),
          
         
        ]),
      ),
    );
  }
}