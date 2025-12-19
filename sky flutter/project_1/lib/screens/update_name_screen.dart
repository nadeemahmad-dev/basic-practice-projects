import 'package:flutter/material.dart';
import 'package:project_1/screens/profile_screen.dart';
import 'package:project_1/utils/button.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class UpdateNameScreen extends StatefulWidget {
  final String fname;
  final String lname;
  UpdateNameScreen({super.key, required this.fname, required this.lname});

  @override
  State<UpdateNameScreen> createState() => _UpdateNameScreenState();
}

class _UpdateNameScreenState extends State<UpdateNameScreen> {
  late TextEditingController fname;
  late TextEditingController lname;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fname = TextEditingController(text: widget.fname);
    lname = TextEditingController(text: widget.lname);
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
                'Your Name',
                style: AppTextStyles.title,
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'YOUR FIRST NAME',
                          style: AppTextStyles.body,
                        ),
                        TextField(
                          controller: fname,
                          style: AppTextStyles.body,
                          keyboardType: TextInputType.name,
                          
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: 30,
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'YOUR LAST NAME',
                          style: AppTextStyles.body,
                        ),
                        TextField(
                          controller: lname,
                          style: AppTextStyles.body,
                          keyboardType: TextInputType.name,
                          
                        ),
                      ],
                    ),
                  )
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
                  String fullName = '${fname.text} ${lname.text}';
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProfileSettingScreen(
                          fname: '${fname.text}',
                          lname: '${lname.text}',
                        ),
                      ));
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
