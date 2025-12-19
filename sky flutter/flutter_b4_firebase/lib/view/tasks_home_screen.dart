import 'package:flutter/material.dart';
import 'package:flutter_b4_firebase/view/get_all_tasks.dart';
import 'package:flutter_b4_firebase/view/get_completed_tasks.dart';
import 'package:flutter_b4_firebase/view/get_incompleted_tasks.dart';

class TasksHomeScreen extends StatelessWidget {
  const TasksHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tasks Home Screen'),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => GetAllTasks(),));
          }, child: Text('Get All Tasks'))),
          Center(child: ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => GetCompletedTasks(),));
          }, child: Text('Get Completed Tasks'))),
          Center(child: ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => GetInCompletedTasks(),));
          }, child: Text('Get InCompleted Tasks'))),
        ],
      ),
    );
  }
}