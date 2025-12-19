import 'package:flutter/material.dart';
import 'package:project_1/screens/change_password_screen.dart';
import 'package:project_1/screens/create_password_screen.dart';
import 'package:project_1/screens/profile_pic_screen.dart';
import 'package:project_1/screens/profile_screen.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class AccountSettingScreen extends StatefulWidget {
  const AccountSettingScreen({super.key});

  @override
  State<AccountSettingScreen> createState() => _AccountSettingScreenState();
}

class _AccountSettingScreenState extends State<AccountSettingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MYColors.bgColor,
      appBar: AppBar(
        title: const Text('Account Setting',style: AppTextStyles.heading2,),
        centerTitle: true,
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios_new)),
        
        ),
      body: Padding(
        padding: const EdgeInsets.only(top:10, left: 10, right: 10,bottom: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [      
              ListTile(
              title: const Text('Profile',style: AppTextStyles.heading3,),
              trailing:  InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) =>  ProfileSettingScreen(),));
                },
                child: const Icon(Icons.arrow_forward_ios_outlined)),
            ) ,                                
              const SizedBox(height: 0,
              child: Divider(thickness: 0.2,),),  
              ListTile(
              title: const Text('Profile Photo',style: AppTextStyles.heading3,),
              trailing:  InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ProfilePicScreen(fromaccountSetting: true,defultshowImage: true,),));
                },
                child: const Icon(Icons.arrow_forward_ios_outlined)),
            ) , 
            const SizedBox(height: 0,
              child: Divider(thickness: 0.2,),),   
            ListTile(
              title: const Text('Change Password',style: AppTextStyles.heading3,),
              trailing:  InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ChangePasswordScreen(),));
                },
                child: const Icon(Icons.arrow_forward_ios_outlined)),
            ) ,   
            const SizedBox(height: 0,
              child: Divider(thickness: 0.2,),), 
            ListTile(
              title: const Text('Create Password',style: AppTextStyles.heading3,),
              trailing:  InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const CreatePasswordScreen(),));
                },
                child: const Icon(Icons.arrow_forward_ios_outlined)),
            ) ,   
            const SizedBox(height: 0,
              child: Divider(thickness: 0.2,),), 
            const ListTile(
              title:  Text('Logout',style: AppTextStyles.heading3,),
              
            ) , 
            const SizedBox(height: 0,
              child: Divider(thickness: 0.2,),),   
            const ListTile(
              title: const Text('Logout From All Devices',style: AppTextStyles.heading3,),
              
            ) ,   
            const ListTile(
              title: const Text('Delete Account',style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red),),
              
            ) ,  
            const SizedBox(height: 0,
              child: Divider(thickness: 0.2,),),  
            
          ],
        ),
      ),
    );
  }
}