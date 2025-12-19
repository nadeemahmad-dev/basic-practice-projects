import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_b4_firebase/firebase_options.dart';
import 'package:flutter_b4_firebase/models/task.dart';
import 'package:flutter_b4_firebase/services/task.dart';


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
      appBar: AppBar(title: const Text('Create Task'),centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment:MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                label: Text('Enter Task Title'),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(20)
                  ),
                  borderSide: BorderSide(color: Colors.blue)
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(20)
                  ),
                  borderSide: BorderSide(color: Colors.blue)
                ),
              ),
            ),
            const SizedBox(height: 10,),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                label: Text('Enter Task Description'),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(20)
                  ),
                  borderSide: BorderSide(color: Colors.blue)
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(20)
                  ),
                  borderSide: BorderSide(color: Colors.blue)
                ),
              ),
            ),
            const SizedBox(height: 10,),
             ElevatedButton(
                onPressed: () async {
                  if (titleController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                       const  SnackBar(content: Text("Title cannot be empty.")));
                    return;
                  }
                  if (descriptionController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Description cannot be empty.")));
                    return;
                  }
                  try{
                    isLoading=true;
                    setState(() {
                      
                    });
                    await TaskServices().createTask(TaskModel(
                      title: titleController.text,
                      description: descriptionController.text,
                      userID:FirebaseAuth.instance.currentUser!.uid,
                      isCompleted: false,
                      createdAt: DateTime.now().microsecondsSinceEpoch
                    )).then((val){
                     isLoading=false;
                     setState(() {
                       
                     });
                     showDialog(context: context, builder: (contex){
                      return  AlertDialog(
                        title: const Text('Message'),
                        content: Text('Task created Successfully'),
                        actions: [
                          TextButton(onPressed: (){
                            Navigator.pop(context);
                            Navigator.pop(context);
                          }, child: const Text('Ok'))
                        ],
                      );
                     });
                    });
                  }
                  catch(e){
                    isLoading=false;
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(e.toString())));
                  }
        
          
                },
                child:isLoading ? const Center(child: CircularProgressIndicator()): const Text("Create Task"))
          ],
        ),
      ),
    );
  }
}