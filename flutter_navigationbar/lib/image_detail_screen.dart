import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
    appBar: AppBar(
    title: Text('Profile Picture'),
      centerTitle: true,
    ),
body: Container(

   child: Hero(
tag: 'detail', child: Image.asset('assets/images/my.png',height: 600,),
),
),
    );
  }
}
