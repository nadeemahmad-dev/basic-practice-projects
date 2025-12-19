import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  String? name;
  Icon? icon;
  Color? bgcolor;
  final VoidCallback? callback;
   MyButton({super.key, required this.name,
   this.icon,
   this.bgcolor=Colors.blue,
   this.callback
   });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 150,
      child: ElevatedButton(onPressed: callback, child: icon!=null ? Row(children: [
        icon!,
        SizedBox(width: 20,),
        Text('$name'),
        
      ]): Text('$name'),
      style: ElevatedButton.styleFrom(backgroundColor: bgcolor, shadowColor: bgcolor, shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20)
      )),
      
      
      ),
    );
  }
}