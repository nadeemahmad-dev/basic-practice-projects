import 'package:flutter/material.dart';
import 'package:flutter_b4_firebase/models/task.dart';
import 'package:flutter_b4_firebase/services/task.dart';
import 'package:flutter_b4_firebase/view/create_task_screen.dart';
import 'package:provider/provider.dart';

class GetCompletedTasks extends StatelessWidget {
  const GetCompletedTasks({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Get Completed Tasks'),),
      floatingActionButton: FloatingActionButton.extended(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> CreateTaskScreen()));
      },
      label:const Text('Create Task'),
      icon: const Icon(Icons.add),
      ),
      body: StreamProvider.value(value: TaskServices().getCompletedTasks(), initialData: [TaskModel()],
      builder: (context, child){
        List<TaskModel> tasklist= context.watch<List<TaskModel>>();
           return ListView.builder(
            itemCount: tasklist.length,
            itemBuilder: (context, index){
               return ListTile(
              leading: const Icon(Icons.task),
              title: Text(tasklist[index].title.toString()),
              subtitle: Text(tasklist[index].description.toString()),
               );
            });
      },
      )
    );
  }
}