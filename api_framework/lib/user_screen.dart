import 'dart:convert';

import 'package:api_framework/Models/user_model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UserModelScreen extends StatefulWidget {
  const UserModelScreen({super.key});

  @override
  State<UserModelScreen> createState() => _UserModelScreenState();
}

class _UserModelScreenState extends State<UserModelScreen> {
  List <myModel> userList =[];
  Future <List<myModel>> getUserData()async {
    final response= await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));
    var data= jsonDecode(response.body.toString());
    if(response.statusCode==200){
      userList.clear();
      
      for(Map i in data){
        var ex = myModel(username: i['username'], email: i['email']);
        userList.add(ex);
        
        
      }
      return userList;

    }
    else{
    return userList;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User Data'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body:Column(
        children: [
          Expanded(child: FutureBuilder(future: getUserData(), 
          builder: (context,AsyncSnapshot<List<myModel>> snapshot){
            if(!snapshot.hasData){
              return Center(
                child: Container(
                  height: 100,
                  width: 100,
                  child: CircularProgressIndicator()),
              );
            }
            else{
              return ListView.builder(itemBuilder: (context, index){
            return Card(
              child: ListTile(
                title: Text(userList[index].email.toString()),
                leading: CircleAvatar(backgroundColor: Colors.blue,
                child: Text(userList[index].username.toString()),),
              ),
            );
          
          }, itemCount: userList.length,);

            }
          
              })),
        ],
      ) ,
    ); 
     
  }
}
class myModel{
  String? username, email;
  myModel({required this.username, required this.email});
}