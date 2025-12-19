import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Photos> photolist=[];
  Future<List<Photos>> getPhoto() async{
    final response=await http.get(Uri.parse('https://jsonplaceholder.typicode.com/photos'));
    var data=jsonDecode(response.body.toString());
    if(response.statusCode==200){
      for(Map i in data){
        Photos photos=Photos(id: i['id'], title: i['title'], url: i['url']);
        photolist.add(photos);
      }
      return photolist;
    }
    else{
      return photolist;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Api Custom Model'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
         Expanded(
           child: FutureBuilder(
               future: getPhoto(),
               builder: (context,AsyncSnapshot<List<Photos>> snapshot){
             return ListView.builder(
                 itemCount: photolist.length,
                 itemBuilder: (context,index){
               return Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: ListTile(
                   title: Text(snapshot.data![index].id.toString()),
                   subtitle: Text(snapshot.data![index].title.toString()),
                   leading: CircleAvatar(backgroundImage: NetworkImage(snapshot.data![index].url.toString()),),


                 ),
               );
             });
           }),
         )
        ],
      ),

    );
  }
}
class Photos{
  String title, url;
  int id;
  Photos({required this.id,required this.title,required this.url});
}
