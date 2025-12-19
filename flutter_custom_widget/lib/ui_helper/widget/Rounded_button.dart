import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RoundedButton extends StatelessWidget{
  final String btnname;
  final Icon? icon;
  final TextStyle? textStyle;
  final Color? bgColor;
  final VoidCallback? callBack;


  RoundedButton({
      required this.btnname, this.icon, this.textStyle, this.bgColor=Colors.blue, this.callBack});

  @override
  Widget build(BuildContext context) {
   return ElevatedButton(onPressed: (){
     callBack!();
   }, child: icon!=null ? Row(
     children: [
       icon!,
       SizedBox(width: 10,),
       Text(btnname,style: textStyle,)
     ],

   ):Text(btnname, style: textStyle,),
   style: ElevatedButton.styleFrom(
     backgroundColor: bgColor,
       shape: RoundedRectangleBorder(
       borderRadius: BorderRadius.circular(20),
   )
   ),
   );
  }
}