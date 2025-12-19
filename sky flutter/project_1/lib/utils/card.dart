import 'package:flutter/material.dart';
import 'package:project_1/utils/style.dart';

class MyCard extends StatelessWidget {
  Icon? icon;
  var title;
  String? imagepath;
  final VoidCallback? callback;
  
   MyCard({super.key,  this.icon, required this.title, this.callback, this.imagepath});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: callback,
      child: Card(
        child: ListTile(
          leading: imagepath!=null ? Image.asset(imagepath!,height: 20,):icon,
          title: Text('$title',style: AppTextStyles.heading2,),
        ),
      ),
    );
  }
}