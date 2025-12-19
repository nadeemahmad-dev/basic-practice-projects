import 'dart:convert';

import 'package:api_framework/Models/user_model/user_model.dart';
import 'package:api_framework/home_screen.dart';
import 'package:api_framework/user_screen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PhotosApi extends StatefulWidget {
  const PhotosApi({super.key});

  @override
  State<PhotosApi> createState() => _PhotosApiState();
}

class _PhotosApiState extends State<PhotosApi> {
  List<Photo> photolist = [];
  Future<List<Photo>> getPhoto() async {
    final response = await http
        .get(Uri.parse('https://jsonplaceholder.typicode.com/photos'));
    var data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      for (Map i in data) {
        Photo photos = Photo(id: i['id'], url: i['url']);
        photolist.add(photos);
      }
      return photolist;
    } else {
      return photolist;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Photos Api'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> UserModelScreen()));
            },
            child: Text('Screen User')),
            InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> HomeScreen()));
            },
            child: Text('HomeScreen')),
          Expanded(
            child: FutureBuilder(
                future: getPhoto(),
                builder: (context, AsyncSnapshot<List<Photo>> snapshot) {
                  return ListView.builder(
                      itemCount: photolist.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ListTile(
                            title: Text(snapshot.data![index].id.toString()),
                            leading: CircleAvatar(
                              backgroundImage: NetworkImage(
                                  snapshot.data![index].url.toString()),
                            ),
                          ),
                        );
                      });
                }),
          ),
        ],
      ),
    );
  }
}

class Photo {
  String url;
  int id;
  Photo({required this.id, required this.url});
}
