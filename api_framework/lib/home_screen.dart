import 'dart:convert';

import 'package:api_framework/Models/apimodel/apimodel.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Apimodel> postList = [];
  Future<List<Apimodel>> getPostData() async {
    final response =
        await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));
    var data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      postList.clear();
      for (Map i in data) {
        postList.add(Apimodel.fromJson(i));
      }
      return postList;
    } else {
      return postList;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('API Call'),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        backgroundColor: Color.fromARGB(255, 247, 240, 240),
        body: FutureBuilder(
            future: getPostData(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return Text('Loading');
              } else {
                return ListView.builder(
                  itemBuilder: (context, index) {
                    return Text(postList[index].id.toString());
                  },
                  itemCount: postList.length,
                );
              }
            }));
  }
}
