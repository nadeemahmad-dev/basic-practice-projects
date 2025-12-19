import 'package:flutter/material.dart';
import 'package:flutter_b4/Models/task.dart';
import 'package:flutter_b4/services/task.dart';


class CreateTaskScreen extends StatefulWidget {
  const CreateTaskScreen({super.key});

  

  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  TextEditingController titleController= TextEditingController();
  TextEditingController descriptionController= TextEditingController();
  bool isLoading=false;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Create Task'),),
      body: Column(
        children: [
          TextField(
            controller: titleController,
          ),
          TextField(
            controller: descriptionController,
          ),
          SizedBox(height: 10,),
           ElevatedButton(
              onPressed: () async {
                if (titleController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Title cannot be empty.")));
                  return;
                }
                if (descriptionController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Description cannot be empty.")));
                  return;
                }
                try{
                  await TaskServices().createTask(TaskModel(
                    title: titleController.text,
                    description: titleController.text,
                    isCompleted: false,
                    createdAt: DateTime.now().microsecondsSinceEpoch
                  )).then((val){
                   isLoading=false;
                   setState(() {
                     
                   });
                   showDialog(context: context, builder: (contex){
                    return AlertDialog(
                      title: Text('Message'),
                      content: Text('Task created Successfully'),
                    );
                   });
                  });
                }
                catch(e){
                  
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(e.toString())));
                }

        
              },
              child:isLoading ? Center(child: CircularProgressIndicator()): Text("Create Task"))
        ],
      ),
    );
  }
}