import 'package:api_project_1/model/task_list.dart';
import 'package:api_project_1/model/task.dart';
import 'package:api_project_1/services/task.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class InCompletedTasksView extends StatefulWidget {
  String token;
  TaskListingModel model;
   InCompletedTasksView({super.key, required this.token, required this.model});

  @override
  State<InCompletedTasksView> createState() => _GetAllTasksViewState();
}

class _GetAllTasksViewState extends State<InCompletedTasksView> {
  TextEditingController descriptionController= TextEditingController();
  bool isComplete=false;
  @override
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('InCompleted Tasks'),),
      body: FutureProvider.value(
        value: TaskServices().getInCompletedTask(token: widget.token.toString()),
        initialData: TaskListingModel(),
        builder: (context, child) {
          TaskListingModel taskListingModel = context.watch<TaskListingModel>();
          return taskListingModel.tasks==null? const Center(child: CircularProgressIndicator(),) : 
          ListView.builder(itemBuilder: (context, index){
            return ListTile(
              title: Text(taskListingModel.tasks![index].description.toString()),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(onPressed: (){
                    descriptionController.text = taskListingModel.tasks![index].description.toString();
                    showDialog(context: context, builder: (context){
                     return AlertDialog(
                      title: Text('Update Task'),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextField(
                            controller: descriptionController,
                            decoration: InputDecoration(
                              labelText: 'Description',
                              border: OutlineInputBorder(
                               borderRadius: BorderRadius.circular(10)
                              )
                            ),
                          ),
                          SizedBox(height: 20,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('isCompleted'),
                              Switch(value: taskListingModel.tasks![index].complete!, 
                              onChanged:(bool val){
                                print(val);
                                taskListingModel.tasks![index].complete!=val;
                                setState(() {
                                  
                                });
                              } )
                            ],
                          )
                        ],
                      ),
                      actions: [
                        TextButton(onPressed: (){
                          try{
                           TaskServices().updateTask(description: descriptionController.text, token: widget.token, isCompleted: true, taskID: taskListingModel.tasks![index].id.toString()).then((val){
                           ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(val.toString())));
                           Navigator.pop(context);
                           setState(() {
                             
                           });
                           });
                          }
                          catch (e){
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(e.toString()) ));
                          }
                         

                        }, child: Text('Update Task'))],
                     );
                    });
                  }, icon: const Icon(Icons.edit)),
                  IconButton(onPressed: (){
                    showDialog(context: context,
                    builder: (context){
                     return AlertDialog(
                      title: const Text('Message'),
                      content: const Text('Are you want to Delete this task?'),
                      actions: [
                        TextButton(onPressed: (){Navigator.pop(context);}, child: Text('No')),
                        TextButton(onPressed: ()async{
                        await TaskServices().deleteTask(token: widget.token.toString(), id: taskListingModel.tasks![index].id.toString()).then((val){
                         ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Task Deleted Successfully'))
                         );
                         Navigator.pop(context);
                         setState(() {
                           
                         });
                        });
                        },child: Text('Yes'),)
                      ],
                     );
                    });
                  }, icon: Icon(Icons.delete, color: Colors.red,)),
                ],
              ),
          
            );
          }, itemCount: widget.model.tasks!.length,);
        }
      ),
    );
  }
}