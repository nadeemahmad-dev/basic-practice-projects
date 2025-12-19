import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_statemanagement/counter_controller.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  final CounterController controller= Get.put(CounterController());
  @override
  Widget build(BuildContext context) {
    print('helloo');
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Obx(()=>Center(child: Text(controller.counter.toString(), style: TextStyle(fontSize: 25),) ))
         /* {
            return Center(child: Text(controller.counter.toString(), style: TextStyle(fontSize: 25),));
          })*/
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){controller.increamentCounter();},
      child: Icon(Icons.add),)
    );
  }
}