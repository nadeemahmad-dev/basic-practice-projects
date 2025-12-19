import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_b4_firebase/models/task.dart';
import 'package:flutter_b4_firebase/services/task.dart';
import 'package:flutter_b4_firebase/view/create_task_screen.dart';
import 'package:flutter_b4_firebase/view/update_task_screen.dart';
import 'package:provider/provider.dart';

class GetAllTasks extends StatelessWidget {
  const GetAllTasks({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Get All Tasks'),),
      floatingActionButton: FloatingActionButton.extended(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> CreateTaskScreen()));
      },
      label:const Text('Create Task'),
      icon: const Icon(Icons.add),
      ),
      body: StreamProvider.value(value: TaskServices().getAllTasks(), initialData: [TaskModel()],
      builder: (context, child){
        List<TaskModel> tasklist= context.watch<List<TaskModel>>();
           return ListView.builder(
            itemCount: tasklist.length,
            itemBuilder: (context, index){
               return ListTile(
              leading: const Icon(Icons.task),
              title: Text(tasklist[index].title.toString()),
              subtitle: Text(tasklist[index].description.toString()),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(onPressed:() async
                  {
                    await TaskServices().deleteTask(tasklist[index].docId.toString());
                  }, 
                  icon: const Icon(Icons.delete)),
                  IconButton(onPressed: () async
                  {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateTaskScreen(model: tasklist[index],),));
                  }, 
                  icon: const Icon(Icons.edit)),
                  CupertinoSwitch(
                          value: tasklist[index].isCompleted ?? false,
                          onChanged: (val) async {
                            await TaskServices().markTaskAsComplete(
                                tasklist[index].docId.toString());
                          })
                ],
              ),
               );
            });
      },
      )
    );
  }
}