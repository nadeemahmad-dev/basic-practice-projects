import 'package:flutter/material.dart';
import 'package:project_1/screens/account_setting.dart';
import 'package:project_1/screens/my_bookmark_screen.dart';
import 'package:project_1/screens/my_category.dart';
import 'package:project_1/screens/my_language_screen.dart';
import 'package:project_1/screens/my_publisher.dart';
import 'package:project_1/screens/notification_screen.dart';
import 'package:project_1/screens/sign_in_screen.dart';
import 'package:project_1/screens/sign_up_screen.dart';

import 'package:project_1/screens/theme_screen.dart';
import 'package:project_1/utils/button.dart';

import 'package:project_1/utils/card.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  bool clicked=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
      body: ListView(
        children: [
          
             clicked==false? ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.account_circle_sharp, color: MYColors.buttonColor,),
              ),
               title: Row(
                children: [
                  const Text('Darrell Chan',style: AppTextStyles.heading2,),
                  const SizedBox(width: 10,),
                  InkWell(
                    onTap: (){
                      clicked=true;
                      setState(() {
                        
                      });
                    },
                    child: Icon(Icons.arrow_circle_right_outlined, color: MYColors.buttonColor,))
                ],
               ),
               subtitle: Text('abc@gmail.com',style: AppTextStyles.heading3,),
             ): Row(
              children: [
                Expanded(child: CustomButton(name: 'Login',bgcolor: MYColors.buttonColor,txtColor: Colors.white,callback: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> const SignInScreen()));
                },)),
                Expanded(child: CustomButton(name: 'Sign Up',callback: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SignUpScreen(),));
                },))
              ],
             ),
             const Divider(thickness: 0.5,),
             MyCard(icon: const Icon(Icons.notifications_on_rounded),title: 'Notification',callback: (){Navigator.push(context, MaterialPageRoute(builder: (context)=> NotificationScreen()));},),
             MyCard(icon: const Icon(Icons.dark_mode_outlined),title: 'Theme',callback: (){Navigator.push(context, MaterialPageRoute(builder: (context) => const ThemeScreen(),));},),
             MyCard(icon: const Icon(Icons.bookmark),title: 'My Bookmark',callback: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => MyBookmarkScreen(),));
             },),
             MyCard(imagepath: 'assets/images/document.png',title: 'My Publisher',callback: (){Navigator.push(context, MaterialPageRoute(builder: (context) =>const MyPublisher(),));},),
             MyCard(icon: const Icon(Icons.translate),title: 'My Language',callback: (){Navigator.push(context, MaterialPageRoute(builder: (context) => MyLanguge(frommore: true,),));},),
             MyCard(icon: const Icon(Icons.window_rounded),title: 'My Categroy',callback: (){Navigator.push(context, MaterialPageRoute(builder: (context) => const MyCategory(),));},),
             MyCard(icon: const Icon(Icons.info_outline),title: 'About',callback: (){Navigator.push(context, MaterialPageRoute(builder: (context) => const AccountSettingScreen(),));},),
             MyCard(icon: const Icon(Icons.lock_outline_rounded),title: 'Privacy',callback: (){},),
             MyCard(icon: const Icon(Icons.edit_document),title: 'Terms',callback: (){},),
             MyCard(imagepath: 'assets/images/send.png',title: 'Share this App',callback: (){},),
             MyCard(icon: const Icon(Icons.star_border_rounded),title: 'Rate this App',callback: (){},),
             MyCard(icon: const Icon(Icons.facebook_rounded),title: 'Follow on Facebook',callback: (){},),
             MyCard(imagepath: 'assets/images/twitter.png',title: 'Follow on Twitter',callback: (){},),
             MyCard(imagepath: 'assets/images/instagram.png',title: 'Follow on Instagram',callback: (){},),
        ],
      ),
    );
  }
}