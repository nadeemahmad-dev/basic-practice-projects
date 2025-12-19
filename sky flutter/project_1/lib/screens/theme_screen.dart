import 'package:flutter/material.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class ThemeScreen extends StatefulWidget {
  const ThemeScreen({super.key});

  @override
  State<ThemeScreen> createState() => _ThemeScreenState();
}

class _ThemeScreenState extends State<ThemeScreen> {
  bool dayselected= false;
  bool nightselected= false;
  bool autoselected= false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MYColors.bgColor,
      appBar: AppBar(
        title: const Text('Theme',style: AppTextStyles.heading2,),
        centerTitle: true,
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios_new)),),
         
      body: Padding(
        padding: const EdgeInsets.only(top:0, left: 10, right: 10,bottom: 30),
    
        child: Column(
          children: [
             ListTile(
              title: const Text('Day',style: AppTextStyles.heading3,),
              trailing: InkWell(
               onTap: (){
                setState(() {
                  dayselected=!dayselected;
                  if(dayselected==true){
                    nightselected=false;
                    autoselected=false;
                  }
                  
                });
              },
              child: dayselected==true? const Icon(Icons.check_circle_outline_outlined, color: MYColors.buttonColor):const Icon(Icons.check_circle_outline_outlined),)
            ),
           const  Divider(thickness: 0.3),
           ListTile(
              title: const Text('Night',style: AppTextStyles.heading3,),
              trailing: InkWell(
              onTap: (){
                setState(() {
                  nightselected=!nightselected;
                  if(nightselected==true){
                    dayselected=false;
                    autoselected=false;
                  }
                });
              },
              child: nightselected==true? const Icon(Icons.check_circle_outline_outlined, color: MYColors.buttonColor):Icon(Icons.check_circle_outline_outlined),)
            ),
            const  Divider(thickness: 0.3),
            ListTile(
              title: const Text('Auto',style: AppTextStyles.heading3,),
              trailing: InkWell(
              onTap: (){
                setState(() {
                  autoselected=!autoselected;
                  if(autoselected==true){
                    dayselected=false;
                    nightselected=false;
                  }
                });
              },
              child: autoselected==true? const Icon(Icons.check_circle_outline_outlined, color: MYColors.buttonColor):const Icon(Icons.check_circle_outline_outlined),)
            ),
            autoselected?  Padding(
              padding: const EdgeInsets.only(left: 15.0,right: 20),
              child: Column(
                children: [
                   Container(
                    alignment: Alignment.topLeft,
                    child: const Text('YOUR NIGHT MOOD TIME', style: AppTextStyles.body,)),
                   const Padding(
                     padding: EdgeInsets.all(8.0),
                     child:  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                      Text('07: 00 PM',style: AppTextStyles.body,),
                      Text('TO',style: AppTextStyles.body,),
                      Text('07:00 AM',style: AppTextStyles.body,),
                     ],),
                   )
                ],
              ),
            ):Container(),
            
          ],
        ),
      ),
    );
  }
}