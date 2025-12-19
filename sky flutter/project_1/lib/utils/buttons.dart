import 'package:flutter/material.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class MYButton extends StatelessWidget {
  String name;
  final VoidCallback callback;
  Color? color;
  Color? btcolor;




  MYButton({super.key, required this.name, required this.callback, this.color, this.btcolor});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed:callback, 
    style: ElevatedButton.styleFrom(
      backgroundColor: color?? MYColors.buttonColor),
    child: Text('$name', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: btcolor?? Colors.white),),
    
    );
  }
}


class ButtonStyle3 extends StatelessWidget {
  var name;
  Color bgcolor;
  final VoidCallback? callback;
  
  final Icon? icon;
  ButtonStyle3({super.key, required this.name, this.icon,  this.callback, this.bgcolor=MYColors.buttonColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30.0, right: 30),
      child: Container(
        width: double.infinity,
        height: 45,
        decoration: BoxDecoration(
          color: bgcolor,
          borderRadius: BorderRadius.circular(20),
          
        ),
        child:Padding(
          padding: const EdgeInsets.all(8.0),
          child: InkWell(
            onTap: callback,
            child: Row(
                    mainAxisAlignment: MainAxisAlignment.center, // Centers content
                    children: [
                      icon!, 
                      const SizedBox(width: 10,),
                      Text('$name', style: AppTextStyles.btnText2),
                    
                    ],
                  ),
          ),
        )
      )
    );
  }
}