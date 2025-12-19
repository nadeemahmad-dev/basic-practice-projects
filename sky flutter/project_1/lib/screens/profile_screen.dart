import 'package:flutter/material.dart';
import 'package:project_1/screens/update_birthday_screen.dart';
import 'package:project_1/screens/update_country_screen.dart';

import 'package:project_1/screens/update_gender_screen.dart';
import 'package:project_1/screens/update_name_screen.dart';
import 'package:project_1/screens/update_phone_number_screen.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';
import 'package:project_1/screens/update_email_screen.dart';

class ProfileSettingScreen extends StatefulWidget {
  String? fname;
  String? lname;
  String? email;
  String? phoneNumber;
  int? dobday;
  String? dobmonth;
  int? dobyear;
  String? gender;
  String? country;
  String? time;
  ProfileSettingScreen({super.key, this.fname='Darrell',this.lname='Chan', this.email='abc123@gmail.com', this.phoneNumber='+91-1234567890', this.gender='Male', this.dobday=6,this.dobmonth='September',this.dobyear=2000, this.country='Pakistan (اردو)', this.time='Asia/Karachi'});

  @override
  State<ProfileSettingScreen> createState() => _ProfileSettingScreenState();
}

class _ProfileSettingScreenState extends State<ProfileSettingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MYColors.bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top:20.0, left: 15),
                child: Row(
                    
                    children: [
                      InkWell(
                        onTap: (){Navigator.pop(context);},
                        child: Icon(Icons.arrow_back_ios_new_rounded)),
                      const Expanded(
                          child: Center(
                          child: Text(
                             'Account Setting',
                              style: AppTextStyles.heading3,
                              textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                        
                       ],),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20, left: 30, right: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    const Text('Profile',style:AppTextStyles.title ,),
                    const SizedBox(height: 20,),
                    const Text('NAME',style: AppTextStyles.body,),
                    const SizedBox(height: 10,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                         Text(widget.fname!+ ' ' +widget.lname!,style: AppTextStyles.body,),
                        InkWell(
                          onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateNameScreen(fname: widget.fname!,lname: widget.lname!,),));
                          },
                          child: const Icon(Icons.arrow_forward_ios_rounded, size: 15,),
                  ),],
                    ),
                   const Divider(thickness: 0.3,),
                   const SizedBox(height: 10,),
                   const Text('USERNAME',style: AppTextStyles.body,),
                   const SizedBox(height: 10),
                   const Text('darrell',style: AppTextStyles.body,),
                   const Divider(thickness: 0.3,),
                   const SizedBox(height: 10,),
                   const Text('EMAIL ADDRESS',style: AppTextStyles.body,),
                   const SizedBox(height: 10,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(widget.email!,style: AppTextStyles.body,),
                        InkWell(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) =>  UpdateEmailScreen(email: widget.email!,),));
                          },
                          child: const Icon(Icons.arrow_forward_ios_rounded, size: 15,),
                  ),],
                    ),
                   const Divider(thickness: 0.3,),
                   const SizedBox(height: 10,),
                   const Text('PHONE NUMBER',style: AppTextStyles.body,),
                   const SizedBox(height: 10,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(widget.phoneNumber!,style: AppTextStyles.body,),
                        InkWell(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => UpdatePhoneNumberScreen(formattedPhoneNumber: widget.phoneNumber!,),));
                          },
                          child: const Icon(Icons.arrow_forward_ios_rounded, size: 15,),
                  ),],
                    ),
                   const Divider(thickness: 0.3,),
                   const SizedBox(height: 10,),
                   const Text('BIRTHDAY',style: AppTextStyles.body,),
                   const SizedBox(height: 10,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${widget.dobmonth} ${widget.dobday},${widget.dobyear} ',style: AppTextStyles.body,),
                        InkWell(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateBirthdayScreen(day: widget.dobday!, month: widget.dobmonth!, year: widget.dobyear!),));
                          },
                          child: const Icon(Icons.arrow_forward_ios_rounded, size: 15,),
                  ),],
                    ),
                   const Divider(thickness: 0.3,),
                   const SizedBox(height: 10,),
                   const Text('GENDER',style: AppTextStyles.body,),
                   const SizedBox(height: 10,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(widget.gender!,style: AppTextStyles.body,),
                        InkWell(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateGenderScreen(gender: widget.gender!),));
                          },
                          child: const Icon(Icons.arrow_forward_ios_rounded, size: 15,),
                  ),],
                    ),
                   const Divider(thickness: 0.3,),
                   const SizedBox(height: 10,),
                   const Text('COUNTRY',style: AppTextStyles.body,),
                   const SizedBox(height: 10,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(widget.country!,style: AppTextStyles.body,),
                        InkWell(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateCountryScreen(country: widget.country!),));
                          },
                          child: const Icon(Icons.arrow_forward_ios_rounded, size: 15,),
                  ),],
                    ),
                   const Divider(thickness: 0.3,),
                   const SizedBox(height: 10,),
                   const Text('TIMEZONE',style: AppTextStyles.body,),
                   const SizedBox(height: 10),
                   Text(widget.time!,style: AppTextStyles.body,),
                   const Divider(thickness: 0.3,),
                   const Text('LAST LOGIN',style: AppTextStyles.body,),
                   const SizedBox(height: 10),
                   const Text('September 16,2024 3:15 PM',style: AppTextStyles.body,),
                   const Divider(thickness: 0.3,),
                   const Text('MEMBER SINCE',style: AppTextStyles.body,),
                   const SizedBox(height: 10),
                   const Text('January 8, 2024',style: AppTextStyles.body,),
                   const Divider(thickness: 0.3,),
                   
                    
                    ]
                )),
            ],
          )),
      ));
  }
}