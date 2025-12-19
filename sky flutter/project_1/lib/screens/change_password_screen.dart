import 'package:flutter/material.dart';
import 'package:project_1/screens/account_setting.dart';
import 'package:project_1/utils/button.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  var password= TextEditingController();
  var newpassword= TextEditingController();
  var cnfpassword= TextEditingController();
  bool passvisible=false;
  bool npassvisible=false;
  bool cfpassvisible=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MYColors.bgColor,
      appBar:AppBar(
        title: const Text('Account Setting',style: AppTextStyles.heading2,),
        centerTitle: true,
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios_new)),
        
        ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.only(top: 20, left: 30, right: 20.0),
          child: Column(
            
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Change Password',style:AppTextStyles.title ,),
              const SizedBox(height: 20,),
                    
                    Column(mainAxisAlignment: MainAxisAlignment.start,
                     crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                       const Text('YOUR CURRENT PASSWORD',style: AppTextStyles.body,),
                        TextField(
                          controller: password,
                          obscureText: passvisible,
                          keyboardType: TextInputType.visiblePassword,
                          decoration: InputDecoration(
                          hintText: 'HD%IS_S78DJD)',
                          hintStyle: AppTextStyles.body,
                          suffixIcon: InkWell(
                            onTap: (){
                              passvisible=!passvisible;
                              setState(() {
                                
                              });
                            },
                            child: passvisible ? const Icon(Icons.remove_red_eye, color: Colors.grey,): const Icon(Icons.visibility_off, color: Colors.grey,))
                          )
                        ),
                      ],
                    ),
                    const SizedBox(height: 20,),
                      Column(mainAxisAlignment: MainAxisAlignment.start,
                     crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                       const Text('YOUR NEW PASSWORD',style: AppTextStyles.body,),
                        TextField(
                          controller: newpassword,
                          obscureText: npassvisible,
                          keyboardType: TextInputType.visiblePassword,
                          decoration: InputDecoration(
                          hintText: 'HD%IS_S78DJD)',
                          hintStyle: AppTextStyles.body,
                          suffixIcon: InkWell(
                            onTap: (){
                              npassvisible=!npassvisible;
                              setState(() {
                                
                              });
                            },
                            child: npassvisible ? const Icon(Icons.remove_red_eye,color: Colors.grey,): const Icon(Icons.visibility_off,color: Colors.grey,))
                          )
                        ),
                      ],
                    ),
                    const SizedBox(height: 20,),
                    Column(mainAxisAlignment: MainAxisAlignment.start,
                     crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                       const Text('CONFIRM YOUR CURRENT PASSWORD',style: AppTextStyles.body,),
                        TextField(
                          controller: cnfpassword,
                          obscureText: cfpassvisible,
                          keyboardType: TextInputType.visiblePassword,
                          decoration: InputDecoration(
                          hintText: '************',
                          hintStyle: AppTextStyles.body,
                          suffixIcon: InkWell(
                            onTap: (){
                              cfpassvisible=!cfpassvisible;
                              setState(() {
                                
                              });
                            },
                            child: cfpassvisible ? const Icon(Icons.remove_red_eye,color: Colors.grey,): const Icon(Icons.visibility_off, color: Colors.grey,))
                          )
                        ),
                      ],
                    ),
                    const SizedBox(height: 20,),
                    CustomButton(name: 'Update',txtColor: Colors.white,bgcolor: MYColors.buttonColor,callback: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => AccountSettingScreen(),));
                    },)
               
            ],
        
          ),
        ),
      ),
    );
  }
}