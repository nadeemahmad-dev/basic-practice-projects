import 'package:api_project_1/model/task_list.dart';
import 'package:api_project_1/model/task.dart';
import 'package:api_project_1/services/task.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CompletedTasksView extends StatefulWidget {
  String token;
  TaskListingModel model;
   CompletedTasksView({super.key, required this.token, required this.model});

  @override
  State<CompletedTasksView> createState() => _GetAllTasksViewState();
}

class _GetAllTasksViewState extends State<CompletedTasksView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("View Completed Tasks"),
      ),
      body: FutureProvider.value(
          value: TaskServices().getCompletedTask(token: widget.token.toString()),
          initialData: TaskListingModel(),
          builder: (context, child) {
            TaskListingModel taskListingModel =
                context.watch<TaskListingModel>();
            return taskListingModel.tasks == null
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                : ListView.builder(
                    itemCount: taskListingModel.tasks!.length,
                    itemBuilder: (context, i) {
                      return ListTile(
                        title: Text(taskListingModel.tasks![i].
                            description.toString()),
                        leading: Icon(Icons.task),
                      );
                    });
          }),
    );
  }
}