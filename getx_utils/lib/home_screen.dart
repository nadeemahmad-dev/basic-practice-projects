import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: (AppBar(
      title: Text('Getx'),
      )),
      drawer: Drawer(
        
      ),
      body: Column(
       
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

        InkWell(
          onTap: (){
           Get.snackbar('Thanks', 'On Click me ', colorText: Colors.black, snackPosition: SnackPosition.TOP,backgroundColor: Colors.yellow, onTap: (snap){} ,animationDuration: Duration(seconds: 8));
          },
          child: Text('Click '.tr)),
          TextButton(onPressed: (){
          Get.defaultDialog(
           title: 'Delete Chat',
           content: Row(children: [Text('Are you sure wnet to delete')],),
           onConfirm: (){Text('Deleted');},
           textConfirm: 'Confirm/ok',
           cancel: TextButton(onPressed: (){
            
            Get.back();
            //Get.to(page); Get.push to next page
            },child: Text('Cancel'.tr),)
          );

          }, child: Text('Open Dailog'.tr)),
          Text('message'.tr),
          Text('name'.tr),
          OutlinedButton(onPressed: (){Get.updateLocale(Locale('en', 'US'));}, child: Text('English')),
          OutlinedButton(onPressed: (){Get.updateLocale(Locale('ur', 'PK'));}, child: Text('Urdu'))
      ])
      
      ,
    );
  }
}