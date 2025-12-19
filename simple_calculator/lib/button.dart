import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Button extends StatelessWidget {
   String name='';
  final VoidCallback callback;
  Color color;


 Button({required this.name, required this.callback,this.color=Colors.grey});


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85,
      width: 90,
      child: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: ElevatedButton(onPressed: (){callback();}, child: Text('$name',style: TextStyle(color: Colors.white,fontSize: 20),),style: ElevatedButton.styleFrom(
          shape: CircleBorder(),
          backgroundColor: color,
        ),),
      ),
    );
  }
}
