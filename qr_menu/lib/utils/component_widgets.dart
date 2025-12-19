import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_menu/utils/colors.dart';

class TabsWidget extends StatelessWidget {
  String title;
  String img;
   TabsWidget({required this.title,required this.img, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: Get.height* .13,
          width: Get.height* .15,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(image: AssetImage(img),fit: BoxFit.fill)
          ),
        ),
        Text(title.toString()),
      ],
    );
  }
}

class CustomView extends StatelessWidget {
  String title;
  Map data;
   CustomView({required this.title,required this.data, super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(itemCount: data["menuitem"].length, itemBuilder: (context, index){
     return index==0? Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Column(
                   
                    children: [
                    Padding(
                      padding:  EdgeInsets.only(top: 8.0,),
                      child: Container(
                      child:Text('$title',style: TextStyle(fontSize: 20,color: AppColors.titleColor),) ),),
                  ],),
                  Text('   Sweet and salty, we have the perfact $title  ',style: TextStyle(fontSize: 15, color: AppColors.titleColor),) ,
                  Center(child: Text('for every taste.',style: TextStyle(fontSize: 15, color: AppColors.titleColor),),),
                  Divider(color: Colors.black12,),
                  Column(
       children: [
                  Card(
          
                      child: ListTile(
                         leading:  Image(image: AssetImage(data["image"][index]),fit: BoxFit.fill,height: Get.height* .6,width: Get.width*.3,),
                         title: Text(data["menuitem"][index],style: TextStyle(color: AppColors.titleColor,fontSize: 20),),
                          subtitle: Text(data["price"][index],style: TextStyle(color: AppColors.subtitleColor,fontSize: 18),),
                          trailing: Icon(Icons.add , color: AppColors.iconColor,),
           ),
         ),
        
       ],
     )
    ],
  ): Column(
       children: [
         Card(
           child: ListTile(
           leading:  Image(image: AssetImage(data["image"][index]),fit: BoxFit.fill,height: Get.height* .3,width: Get.width* .3,),
           title: Text(data["menuitem"][index],style: TextStyle(color: AppColors.titleColor,fontSize: 20),),
           subtitle: Text(data["price"][index],style: TextStyle(color: AppColors.subtitleColor,fontSize: 18),),
           trailing: Icon(Icons.add , color: AppColors.iconColor,),
           onTap: (){
           Get.defaultDialog(
           title: 'Proceed Your Order',
           content: const TextField(
            decoration: InputDecoration(
              hintText: 'Enter quantity',
            ),
           ),
           textConfirm: 'OK',
           textCancel: 'Cancel',
           confirm: TextButton(onPressed: (){Get.back();}, child: Text('OK', style: TextStyle(color: AppColors.titleColor),)),
           cancel: TextButton(onPressed: (){Get.back();}, child: Text('Cancel', style: TextStyle(color: AppColors.titleColor),))
           );
           },
           ),
         ),
         
       ],
     );
    });
  }
}

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Drawer(
      
    );
  }
}
