import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'Models/PostModelsPic.dart';
import 'Models/Posts_modelsapi.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<PostModelsPic> postlist=[];
  Future<List<PostModelsPic>> getPostApi() async{
    final response=await http.get(Uri.parse('https://jsonplaceholder.typicode.com/photos'));
    var data=jsonDecode(response.body.toString());

    if(response.statusCode==200){
      postlist.clear();
      for(Map i in data){
        postlist.add(PostModelsPic.fromJson(i));
      }
      return postlist;
    }
    else{
     return postlist;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text('Api'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(
                future: getPostApi(),
                builder: (context, snapshot){
                  if(!snapshot.hasData){
                    return Text('Loading..',);
                  }
                  else{
                   return ListView.builder(itemBuilder: (context,index){

                      return ListTile(
                        title: Text('hello'),
                      );
                    },
                   itemCount: postlist.length,);
                  }

            }),
          )
        ],
      ),
    );
  }
}
