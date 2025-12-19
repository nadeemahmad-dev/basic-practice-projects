import 'package:flutter/material.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  bool breakingnews= false;
  bool scoreupdate= false;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: MYColors.bgColor,
      appBar: AppBar(
        title: const Text('Notifications',style: AppTextStyles.heading2,),
        centerTitle: true,
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios_new)),),
         
      body: Padding(
        padding: const EdgeInsets.only(top:0, left: 10, right: 10,bottom: 30),
    
        child: Column(
          children: [
            ListTile(
              title: const Text('Breaking News',style: AppTextStyles.heading3,),
              trailing: Switch(value: breakingnews, 
              activeColor: Colors.white,
              activeTrackColor: MYColors.buttonColor, // Track color when the switch is active
              inactiveThumbColor: Colors.white, // Thumb color when the switch is inactive
              inactiveTrackColor: const Color.fromARGB(59, 147, 145, 145),
              
              onChanged: (value){
                breakingnews=!breakingnews;
                setState(() {
                  
                });
              }),
            ),
           const  Divider(thickness: 0.3),
           ListTile(
              title: const Text('Cricket Score Updates',style: AppTextStyles.heading3,),
              trailing: Switch(value: scoreupdate, 
              activeColor: Colors.white,
              activeTrackColor: MYColors.buttonColor, // Track color when the switch is active
              inactiveThumbColor: Colors.white, // Thumb color when the switch is inactive
              inactiveTrackColor: const Color.fromARGB(59, 147, 145, 145),
              
              onChanged: (value){
                scoreupdate=!scoreupdate;
                setState(() {
                  
                });
              }),
            ),
            const  Divider(thickness: 0.3),
            
          ],
        ),
      ),
    );
  }
}