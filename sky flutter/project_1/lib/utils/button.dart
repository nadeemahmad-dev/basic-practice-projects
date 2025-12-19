import 'package:flutter/material.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class CustomButton extends StatelessWidget {
  var name;
  final VoidCallback? callback;
  Color? bgcolor;
  Color? txtColor;
  final Icon? icon;
  CustomButton({super.key, required this.name, this.icon, this.bgcolor, this.txtColor=Colors.black, this.callback});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30.0, right: 30),
      child: Container(
        width: double.infinity,
        height: 45,
        decoration: bgcolor != null ? BoxDecoration(
          color: bgcolor,
          borderRadius: BorderRadius.circular(20),
          
        ):BoxDecoration(
          
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.black,width: 0.1)
        ),
        child: icon != null? Padding(
          padding: const EdgeInsets.all(8.0),
          child: InkWell(
            onTap: callback,
            child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween, // Centers content
                    children: [
                      Text('$name', style: AppTextStyles.btnText),
                      SizedBox(width: 8), // Adds some space between the text and the icon
                      icon!, // Add the icon after the text
                    ],
                  ),
          ),
        )
            : InkWell(
              onTap: callback,
              child: Center(
                  child: Text('$name', style: TextStyle(fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: txtColor)),
                ),
            ),
            
      ),
    );
  }
}