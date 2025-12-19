import 'package:api_project_1/model/task_list.dart';
import 'package:api_project_1/model/task.dart';
import 'package:api_project_1/services/task.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GetAllTasksView extends StatefulWidget {
  String token;
  TaskListingModel model;
   GetAllTasksView({super.key, required this.token, required this.model});

  @override
  State<GetAllTasksView> createState() => _GetAllTasksViewState();
}

class _GetAllTasksViewState extends State<GetAllTasksView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('All Tasks'),),
      body: FutureProvider.value(value: TaskServices().getAllTask(token: widget.token.toString()), initialData: TaskListingModel(),
      builder: (context, child){
        TaskListingModel taskListingModel = context.watch<TaskListingModel>();
        return taskListingModel.tasks==null? Center(child: CircularProgressIndicator(),) :ListView.builder(itemBuilder: (context,index){
          return ListTile(
            title: Text(taskListingModel.tasks![index].description.toString()),
            leading: Icon(Icons.task),
          );

        }, itemCount: taskListingModel.tasks!.length,);
      },
      )
    );
  }
}