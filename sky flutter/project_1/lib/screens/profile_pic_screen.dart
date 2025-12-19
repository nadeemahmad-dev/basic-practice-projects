import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:project_1/screens/account_screen.dart';
import 'package:project_1/screens/account_setting.dart';
import 'package:project_1/screens/select_lanaguge_screen.dart';
import 'package:project_1/utils/button.dart';

import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class ProfilePicScreen extends StatefulWidget {
  bool? fromaccountSetting;
  bool? defultshowImage;
  
   
   ProfilePicScreen({super.key, this.fromaccountSetting=false, this.defultshowImage});
   
  @override
  State<ProfilePicScreen> createState() => _ProfilePicScreenState();
}

class _ProfilePicScreenState extends State<ProfilePicScreen> {
  
  File? image;
  final picker= ImagePicker();
  Future getImage() async{
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if(picked!= null){
      image=File(picked.path);
      setState(() {
        
      });
    }
    else{
      print('no image Selected');
    }

  }
  void click(){
    widget.defultshowImage=false;
    image= null;
    setState(() {
      
    });
  }
  
  @override
  Widget build(BuildContext context) {
   return Scaffold(
      backgroundColor: MYColors.bgColor,
      appBar: widget.fromaccountSetting==true ? AppBar(
        title: const Text('Account Setting',style: AppTextStyles.heading2,),
        centerTitle: true,
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios_new)),
        
        ):null,
      body: Padding(
        padding:  EdgeInsets.only(top: 20, left: 30, right: 20.0),
        child: Column(
          
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('How you will \nappear?',style:AppTextStyles.title ,),
            const SizedBox(height: 50,),
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: MYColors.buttonColor,
                
                backgroundImage: image != null? FileImage(image!):
                widget.defultshowImage==true ?
                const AssetImage('assets/images/profil.webp')as ImageProvider:null,
                child: InkWell
                (
                 onTap: (){getImage();},
                  child: const Icon(Icons.camera_alt_sharp),
                  ),
              ),
            ),
             const SizedBox(height: 30,),
             widget.fromaccountSetting==false? CustomButton(name: 'Continue',
         bgcolor: MYColors.buttonColor,
         txtColor: Colors.white,
         callback: (){
           Navigator.push(context, MaterialPageRoute(builder: (context)=>  LanguageScreen()));
         },):CustomButton(name: 'Update',
         bgcolor: MYColors.buttonColor,
         txtColor: Colors.white,
         callback: (){
           Navigator.push(context, MaterialPageRoute(builder: (context)=>  AccountSettingScreen()));
         },),
         
             const SizedBox(height: 15,),
          
             widget.fromaccountSetting==false? CustomButton(name: 'Skip',callback: (){},):
             CustomButton(name: 'Remove',callback: (){
              click();
              
             },)
          ],

        ),
      ),
    );
  
            
  }
}

