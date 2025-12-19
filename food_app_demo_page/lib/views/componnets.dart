import 'package:flutter/material.dart';

class TabContainer extends StatelessWidget {
  String title;
   TabContainer({required this.title, super.key});
  
  @override
  Widget build(BuildContext context) {
    
    return Container(
      height: 100 ,
      width: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(title),

    );
  }
}