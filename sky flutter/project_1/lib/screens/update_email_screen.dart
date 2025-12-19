import 'package:flutter/material.dart';
import 'package:project_1/screens/account_setting.dart';
import 'package:project_1/screens/profile_pic_screen.dart';
import 'package:project_1/screens/profile_screen.dart';
import 'package:project_1/utils/button.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class UpdateEmailScreen extends StatefulWidget {
  final String email;
  const UpdateEmailScreen({super.key, required this.email});

  @override
  State<UpdateEmailScreen> createState() => _UpdateEmailScreenState();
}

class _UpdateEmailScreenState extends State<UpdateEmailScreen> {
  late TextEditingController newemail = TextEditingController();
  late TextEditingController cnfemail = TextEditingController();
  TextEditingController password = TextEditingController(text: 'HD%IS_S78DJD)');

  bool passvisible = false;
  bool create_password = true;
  @override
  void initState() {
    // TODO: implement initState
    newemail = TextEditingController(text: widget.email);
    cnfemail = TextEditingController(text: widget.email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MYColors.bgColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 20, left: 30.0, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                      padding: const EdgeInsets.only(top: 40.0),
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.black),
                            borderRadius: BorderRadius.circular(5)),
                        child: InkWell(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Icon(Icons.arrow_back)),
                      )),
                  Padding(
                      padding: const EdgeInsets.only(top: 40.0),
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.black),
                            borderRadius: BorderRadius.circular(5)),
                        child: const Icon(Icons.close),
                      )),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              const Text(
                'YOUR EMAIL ADDRESS',
                style: AppTextStyles.heading2,
              ),
              const SizedBox(
                height: 20,
              ),
              create_password==false? 
              Container(
                color: const Color.fromARGB(255, 226, 158, 153),
                height: 25,
                width: double.infinity,
                child: Center(
                  child: RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'Create Password',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold, // Bold text
                            color:
                                Color.fromARGB(255, 103, 13, 6), // Text color
                          ),
                        ),
                        // Normal part
                        TextSpan(
                          text: ' to update your email address',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(
                                255, 103, 13, 6), // Normal text color
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ) : Container(),
              const SizedBox(
                height: 5,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'YOUR CURRENT PASSWORD',
                    style: AppTextStyles.body,
                  ),
                  TextField(
                      controller: password,
                      obscureText: passvisible,
                      style: AppTextStyles.body,
                      keyboardType: TextInputType.visiblePassword,
                      decoration: InputDecoration(
                          hintStyle: AppTextStyles.body,
                          suffixIcon: InkWell(
                              onTap: () {
                                passvisible = !passvisible;
                                setState(() {});
                              },
                              child: passvisible
                                  ? const Icon(
                                      Icons.remove_red_eye,
                                      color: Colors.grey,
                                    )
                                  : const Icon(
                                      Icons.visibility_off,
                                      color: Colors.grey,
                                    )))),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'YOUR NEW EMIAL ADDRESS',
                    style: AppTextStyles.body,
                  ),
                  TextField(
                    controller: newemail,
                    keyboardType: TextInputType.visiblePassword,
                    style: AppTextStyles.body,
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'CONFIRM YOUR NEW EMAIL ADDRESS',
                    style: AppTextStyles.body,
                  ),
                  TextField(
                    controller: cnfemail,
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: true,
                    obscuringCharacter: '*',
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              CustomButton(
                name: 'Update',
                txtColor: Colors.white,
                bgcolor: MYColors.buttonColor,
                callback: () {
                  create_password = false;
                  setState(() {});
                  //Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileSettingScreen(email: newemail.toString(),),));
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
