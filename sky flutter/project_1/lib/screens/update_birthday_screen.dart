import 'package:flutter/material.dart';
import 'package:project_1/screens/profile_screen.dart';
import 'package:project_1/utils/button.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class UpdateBirthdayScreen extends StatefulWidget {
  final int day;
  final String month;
  final int year;
  const UpdateBirthdayScreen({super.key, required this.day, required this.month, required this.year});

  @override
  State<UpdateBirthdayScreen> createState() => _UpdateBirthdayScreenState();
}

class _UpdateBirthdayScreenState extends State<UpdateBirthdayScreen> {
  int? selectedDay;
  String? selectedMonth;
  int? selectedYear;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    selectedDay = widget.day;
    selectedMonth = widget.month;
    selectedYear = widget.year;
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
              'Your birthday',
              style: AppTextStyles.title,
            ),
            const SizedBox(
              height: 20,
            ),
           const Text('YOUR BIRTHDAY', style: AppTextStyles.body,),
           const  SizedBox(height: 20,),
           Row(
          children: [
            Expanded(
              flex: 1,
              child: DropdownButtonFormField<int>(
                value: selectedDay,
                icon: const Icon(Icons.keyboard_arrow_down_outlined),
                items: List.generate(31, (index) {
                  return DropdownMenuItem<int>(
                    value: index + 1,
                    child: Text('${index + 1}'),
                  );
                }),
                onChanged: (int? newValue) {
                  setState(() {
                    selectedDay = newValue;
                  });
                },
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: DropdownButtonFormField<String>(
                icon: const Icon(Icons.keyboard_arrow_down_outlined),
                value: selectedMonth,
                items: <String>[
                  'January', 'February', 'March', 'April', 'May', 'June', 
                  'July', 'August', 'September', 'October', 'November', 'December'
                ].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    selectedMonth = newValue;
                  });
                },
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: DropdownButtonFormField<int>(
                value: selectedYear,
                icon: const Icon(Icons.keyboard_arrow_down_outlined),
                items: List.generate(101, (index) {
                  return DropdownMenuItem<int>(
                    value: 2024 - index, // From current year to 100 years ago
                    child: Text('${2024 - index}'),
                  );
                }),
                onChanged: (int? newValue) {
                  setState(() {
                    selectedYear = newValue;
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
                      builder: (context) => ProfileSettingScreen(dobday: selectedDay,dobmonth: selectedMonth,dobyear: selectedYear,
                        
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