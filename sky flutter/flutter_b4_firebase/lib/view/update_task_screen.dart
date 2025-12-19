import 'package:flutter/material.dart';
import 'package:flutter_b4_firebase/models/task.dart';
import 'package:flutter_b4_firebase/services/task.dart';

class UpdateTaskScreen extends StatefulWidget {
 
   final TaskModel model;
   UpdateTaskScreen({super.key, required this.model});

  @override
  State<UpdateTaskScreen> createState() => _UpdateTaskScreenState();
}

class _UpdateTaskScreenState extends State<UpdateTaskScreen> {
  TextEditingController titleController= TextEditingController();
  TextEditingController descriptionController= TextEditingController();
   void initState() {
    super.initState();

    // Set initial values in the initState method
    titleController.text = widget.model.title.toString();
    descriptionController.text = widget.model.description.toString();
  }

  bool isLoading=false;

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(title: const Text('Update Task'),centerTitle: true,),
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
                    await TaskServices().updateTask(TaskModel(
                      title: titleController.text.toString(),
                      description: descriptionController.text.toString(),
                      docId: widget.model.docId.toString()))
                      .then((val){
                     isLoading=false;
                     setState(() {
                       
                     });
                     showDialog(context: context, builder: (contex){
                      return  AlertDialog(
                        title: const Text('Message'),
                        content: const Text('Task Updated Successfully'),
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
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(e.toString())));
                  }
        
          
                },
                child:isLoading ? const Center(child: CircularProgressIndicator()): const Text("Update Task"))
          ],
        ),
      ),
    );
  }
}