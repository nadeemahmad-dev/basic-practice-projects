import 'dart:convert';

import 'package:api_project_1/model/task_list.dart';
import 'package:api_project_1/model/task.dart';
import 'package:http/http.dart'as http;

class TaskServices{
  String baseurl='https://todo-nu-plum-19.vercel.app';
  //create Task
   Future <TaskModel> createTask({required String description, required String token}) async{
   http.Response response = await http.post(Uri.parse('$baseurl/todos/add'),
    headers:  {'Authorization': token,
               'Content-Type': 'application/json'    
    }, 
    body: jsonEncode({"description":description}),);

    if(response.statusCode==200 || response.statusCode==201){
      return TaskModel.fromJson(jsonDecode(response.body));
    }
    else{
      return TaskModel();
    }
    
  }

  // get all tasks
Future <TaskListingModel> getAllTask({required String token}) async{
   http.Response response = await http.get(Uri.parse('$baseurl/todos/get'),
    headers:  {'Authorization': token,}, );

    if(response.statusCode==200 || response.statusCode==201){
      return TaskListingModel.fromJson(jsonDecode(response.body));
    }
    else{
      return TaskListingModel();
    }

}

// Get Completed Tasks
Future <TaskListingModel> getCompletedTask({required String token}) async{
   http.Response response = await http.get(Uri.parse('$baseurl/todos/completed'),
    headers:  {'Authorization': token,}, );

    if(response.statusCode==200 || response.statusCode==201){
      return TaskListingModel.fromJson(jsonDecode(response.body));
    }
    else{
      return TaskListingModel();
    }

}
Future <TaskListingModel> getInCompletedTask({required String token}) async{
   http.Response response = await http.get(Uri.parse('$baseurl/todos/incomplete'),
    headers:  {'Authorization': token,}, );

    if(response.statusCode==200 || response.statusCode==201){
      return TaskListingModel.fromJson(jsonDecode(response.body));
    }
    else{
      return TaskListingModel();
    }

}

//Delete Task

Future deleteTask({required String token, required String id}) async{
http.Response response= await http.delete(Uri.parse('$baseurl/todos/delete/$id'),
 headers: {'Authorization': token}
 );
 return;
}
// Search Task
 
 Future<TaskListingModel> searchTask(
      {required String token, required String searchKey}) async {
    http.Response response = await http.get(
        Uri.parse('$baseurl/todos/search?keywords=$searchKey'),
        headers: {'Authorization': token});

    if (response.statusCode == 200 || response.statusCode == 201) {
      return TaskListingModel.fromJson(jsonDecode(response.body));
    } else {
      return TaskListingModel();
    }
  }

  ///Get Filter Tasks
  Future<TaskListingModel> filterTask(
      {required String token,
      required String startDate,
      required String endDate}) async {
    http.Response response = await http.get(
        Uri.parse(
            '$baseurl/todos/filter?startDate=$startDate&endDate=$endDate'),
        headers: {'Authorization': token});

    if (response.statusCode == 200 || response.statusCode == 201) {
      return TaskListingModel.fromJson(jsonDecode(response.body));
    } else {
      return TaskListingModel();
    }
  }

  //Update Task 
  Future<bool> updateTask(
      {required String description,
      required String token,
      required bool isCompleted,
      required String taskID}) async {
    http.Response response = await http.patch(
        Uri.parse('$baseurl/todos/update/$taskID'),
        headers: {'Content-Type': 'application/json', 'Authorization': token},
        body:
            jsonEncode({"description": description, "complete": isCompleted}));

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    } else {
      return false;
    }
  }

}