import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Mylogin extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        title: Text('My Login Screen'),
        backgroundColor: Colors.blue,


      ),
      body: Center(
              child:Container(
                width: 100,
                height: 50,
                child: ElevatedButton(onPressed: (){
                  Navigator.pushNamed(context, 'register');
                }, child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('icon'),
                    Icon(Icons.login_rounded),
                  ],
                ),
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius:  BorderRadius.circular(12)),
                  ),
                ),
              )

        ),
    );
  }

}