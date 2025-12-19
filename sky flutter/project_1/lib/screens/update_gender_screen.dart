import 'package:flutter/material.dart';
import 'package:project_1/screens/profile_screen.dart';
import 'package:project_1/utils/button.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class UpdateGenderScreen extends StatefulWidget {
  final String gender;
  const UpdateGenderScreen({super.key, required this.gender});

  @override
  State<UpdateGenderScreen> createState() => _UpdateGenderScreenState();
}

class _UpdateGenderScreenState extends State<UpdateGenderScreen> {
  
  String? selectedGender;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    selectedGender= widget.gender;
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MYColors.bgColor,
      body: Padding(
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
              'Your gender',
              style: AppTextStyles.title,
            ),
            const SizedBox(
              height: 20,
            ),
           const Text('YOUR GENDER', style: AppTextStyles.body,),
           const  SizedBox(height: 20,),
           Row(
          children: [
            Expanded(
              flex: 2,
              child: DropdownButtonFormField<String>(
                icon: const Icon(Icons.keyboard_arrow_down_outlined),
                value: selectedGender,
                items: <String>[
                  'Male', 'Female', 'Transgender', 
                ].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    selectedGender = newValue;
                  });
                },
              ),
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
                
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProfileSettingScreen(gender: selectedGender,)
                        
                      ),
                    );
              },
            )
          ],
        ),
      ),
    );
  }
}