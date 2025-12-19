import 'package:api_project_1/model/task_list.dart';
import 'package:api_project_1/model/task.dart';
import 'package:api_project_1/model/token.dart';
import 'package:api_project_1/services/auth.dart';
import 'package:api_project_1/services/task.dart';
import 'package:api_project_1/views/complete_task_view.dart';
import 'package:api_project_1/views/filter_task_view.dart';
import 'package:api_project_1/views/get_all_tasks.dart';
import 'package:api_project_1/views/inComplete_task_view.dart';
import 'package:api_project_1/views/profile_view.dart';
import 'package:api_project_1/views/register_view.dart';
import 'package:flutter/material.dart';

class CreateTaskView extends StatefulWidget {
  String token;
  CreateTaskView({super.key, required this.token});

  @override
  State<CreateTaskView> createState() => _CreateTaskViewState();
}

class _CreateTaskViewState extends State<CreateTaskView> {
  TextEditingController descriptionController = TextEditingController();
  bool isLoading = false;
  bool getLoading = false;
  bool getCompleteLoading = false;
  bool getinCompleteLoading = false;
  bool filterLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Create Task'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(label: Text('Enter Description')),
            ),
            isLoading
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                : ElevatedButton(
                    onPressed: () async {
                      if (descriptionController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text("Description cannot be empty.")));
                        return;
                      }
                      try {
                        isLoading = true;
                        setState(() {});
                        TaskServices()
                            .createTask(
                                description: descriptionController.text,
                                token: widget.token.toString())
                            .then((val) async {
                          isLoading = false;
                          setState(() {});
                          showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: Text("Message"),
                                  content: Text("Task Created succesfully"),
                                  actions: [
                                    TextButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        child: const Text('Okay')),
                                  ],
                                );
                              });
                        });
                      } catch (e) {
                        isLoading = false;
                        setState(() {});
                        ScaffoldMessenger.of(context)
                            .showSnackBar(SnackBar(content: Text(e.toString())));
                      }
                    },
                    child: const Text("Create Task")),
            const SizedBox(
              height: 30,
            ),
            getLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : ElevatedButton(
                    onPressed: () async {
                      getLoading = true;
                      setState(() {});
                      await TaskServices()
                          .getAllTask(token: widget.token.toString())
                          .then((val) {
                           getLoading=false;
                           setState(() {
                           });
                           Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => GetAllTasksView(
                                  token: widget.token.toString(), model: val),
                            ));
                      });
                    },
                    child: const Text('Get All Tasks')),
            getCompleteLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : ElevatedButton(
                    onPressed: () async {
                      getCompleteLoading = true;
                      setState(() {});
                      await TaskServices()
                          .getCompletedTask(token: widget.token.toString())
                          .then((val) {
                           getCompleteLoading=false;
                           setState(() {
                           });
                           Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CompletedTasksView(
                                  token: widget.token.toString(), model: val),
                            ));
                      });
                    },
                    child: const Text('View Completed Tasks')),
            getinCompleteLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : ElevatedButton(
                    onPressed: () async {
                      getinCompleteLoading = true;
                      setState(() {});
                      await TaskServices()
                          .getInCompletedTask(token: widget.token.toString())
                          .then((val) {
                           getinCompleteLoading=false;
                           setState(() {
                           });
                           Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => InCompletedTasksView(
                                  token: widget.token.toString(), model: val),
                            ));
                      });
                    },
                    child: const Text('View InCompleted Tasks')),
            filterLoading?Center(child: CircularProgressIndicator(),):
                    ElevatedButton(
                    onPressed: () async {
                      filterLoading = true;
                      setState(() {});
                       Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => FilterTaskView(
                                  token: widget.token.toString(),),
                            ));
                            filterLoading=false;
                    },
                    child: const Text('Filtered Tasks')),
          ],
        ),
      ),
    );
    ;
  }
}
