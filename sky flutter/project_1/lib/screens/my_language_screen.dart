import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:project_1/screens/select_lanaguge_screen.dart';
import 'package:project_1/utils/button.dart';
import 'package:project_1/utils/buttons.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class MyLanguge extends StatefulWidget {
  bool? frommore;
   MyLanguge({super.key, this.frommore});

  @override
  State<MyLanguge> createState() => _MYLangugaeState();
}

class _MYLangugaeState extends State<MyLanguge> {
  var search =TextEditingController();
  int selected=0;
  final List<String> languages = [
    'English',
    'Spanish',
    'Chinese (Mandarin)',
    'Hindi',
    'Arabic',
    'French',
    'Bengali',
    'Portuguese',
    'Russian',
    'Japanese',
    'Punjabi',
    'German',
    'Korean',
    'Vietnamese',
    'Turkish',
    'Italian',
    'Thai',
    'Swahili',
    'Dutch',
    'Polish',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MYColors.bgColor,
      appBar: AppBar(
        title: const Text('My Language',style: AppTextStyles.heading2,),
        centerTitle: true,
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios_new)),
        actions: [
          widget.frommore==false ?Padding(
            padding: const EdgeInsets.all(8.0),
            child: MYButton(name: 'Done', callback: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => LanguageScreen(language: languages[selected!],),));
                  }),
          ): Container()
        ],
        ),
      body: Padding(
        padding: const EdgeInsets.only(top:10, left: 10, right: 10,bottom: 30),
        child: Column(
          children: [
            TextField(
              controller: search,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                ),
                hintText: 'Search',
                hintStyle: const TextStyle(fontSize: 12),
                prefixIcon: const Icon(Icons.search, size: 18,),
                suffixIcon: const Icon(Icons.cancel, size: 18,)
              ),
            ),
            const SizedBox(height: 20,),
            Expanded(child: ListView.builder(itemBuilder: (context, index) {
              return InkWell(
                onTap: (){
                 
                  setState(() {
                     selected=index;
                  });
                },
                child: ListTile(
                  title: Text(languages[index], style: TextStyle(color: selected==index? MYColors.buttonColor:Colors.black,)),
                  trailing:Icon(Icons.check_circle, color: selected==index ? MYColors.buttonColor:Colors.black  )
              ));
            },itemCount: languages.length,))
            
            
          ],
        ),
      ),
    );
  }
}