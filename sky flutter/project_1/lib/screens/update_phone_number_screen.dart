import 'package:flutter/material.dart';
import 'package:project_1/screens/profile_screen.dart';
import 'package:project_1/utils/button.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class UpdatePhoneNumberScreen extends StatefulWidget {
  final String formattedPhoneNumber;
  const UpdatePhoneNumberScreen({super.key , required this.formattedPhoneNumber});

  @override
  State<UpdatePhoneNumberScreen> createState() => _UpdatePhoneNumberScreenState();
}

class _UpdatePhoneNumberScreenState extends State<UpdatePhoneNumberScreen> {
  TextEditingController phoneController = TextEditingController();
  TextEditingController codeController = TextEditingController();
  String formattedPhoneNumber = '';
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _parseFormattedPhoneNumber(widget.formattedPhoneNumber);
  }

  void _parseFormattedPhoneNumber(String formattedNumber) {
    
    List<String> parts = formattedNumber.split('-');
    if (parts.length == 2) {
      setState(() {
        codeController.text = parts[0]; 
        phoneController.text = parts[1]; 
        formattedPhoneNumber = formattedNumber; 
      });
    }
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
              'Your mobile\nnumber',
              style: AppTextStyles.title,
            ),
            const SizedBox(
              height: 20,
            ),
           const Text('YOUR MOBILE NUMBER', style: AppTextStyles.body,),
           const  SizedBox(height: 20,),
            Row(children: [
              Expanded(
              flex: 1,
                child: TextField(
                controller: codeController,
                style: AppTextStyles.body,
                keyboardType: TextInputType.phone,
                )),
            const SizedBox(
                height: 50,
                child: VerticalDivider(thickness: 1,color: Colors.black,),
               ),
              Expanded(
                flex: 4,
                child: TextField(
                controller: phoneController,
                style: AppTextStyles.body,
                keyboardType: TextInputType.phone,
                ))
            ],),
            
           
            const SizedBox(
              height: 20,
            ),
            CustomButton(
              name: 'Update',
              txtColor: Colors.white,
              bgcolor: MYColors.buttonColor,
              callback: () {
                formattedPhoneNumber = '${codeController.text}-${phoneController.text}';
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProfileSettingScreen(phoneNumber: formattedPhoneNumber,
                        
                      ),
                    ));
              },
            )
          ],
        ),
      ),
    );
  }
}


