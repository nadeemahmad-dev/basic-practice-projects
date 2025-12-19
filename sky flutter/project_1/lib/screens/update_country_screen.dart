import 'package:flutter/material.dart';
import 'package:project_1/screens/profile_screen.dart';
import 'package:project_1/utils/button.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class UpdateCountryScreen extends StatefulWidget {
  final String country;
  const UpdateCountryScreen({super.key, required this.country});

  @override
  State<UpdateCountryScreen> createState() => _UpdateountryScreenState();
}

class _UpdateountryScreenState extends State<UpdateCountryScreen> {
  String? selectedCountry;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    selectedCountry=widget.country;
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
              'Your country',
              style: AppTextStyles.title,
            ),
            const SizedBox(
              height: 20,
            ),
           const Text('YOUR COUNTRY', style: AppTextStyles.body,),
           const  SizedBox(height: 20,),
           Row(
            children: [
              Expanded(child: DropdownButtonFormField<String>(
                value: selectedCountry,
                 icon: const Icon(Icons.keyboard_arrow_down_outlined),
                items: <String>[
                  'Pakistan (اردو)',
                  'India (हिन्दी)',
                  'China (中文)',
                  'Germany (Deutsch)',
                  'France (Français)',
                  'Spain (Español)',
                  'Japan (日本語)',
                  'Russia (Русский)',
                  'Brazil (Português)',
                  'Turkey (Türkçe)', 
                ].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(), 
              
              
              
              onChanged: (String? newValue){
                setState(() {
                  selectedCountry=newValue;
                });
              }))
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
                      builder: (context) => ProfileSettingScreen(country: selectedCountry,)
                        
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