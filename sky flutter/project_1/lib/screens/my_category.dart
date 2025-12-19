import 'package:flutter/material.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class MyCategory extends StatefulWidget {
  const MyCategory({super.key});

  @override
  State<MyCategory> createState() => _MyCategoryState();
}

class _MyCategoryState extends State<MyCategory> {
  final List<String> categories = [
    'All', 'Weather', 'Business', 'Entmt', 'General', 'Health', 'Lifestyle', 'Science', 
    'Sports', 'Tech', 'World', 'Food', 'Travel', 'Gaming', 'Agricultr', 'Weird'
  ];

  
  final List<IconData> icons = [
    Icons.window_rounded, Icons.wb_sunny, Icons.business, Icons.movie, Icons.public,
    Icons.local_hospital, Icons.style, Icons.science, Icons.sports, Icons.computer,
    Icons.language, Icons.fastfood, Icons.flight, Icons.videogame_asset, Icons.agriculture, Icons.bug_report
  ];

 late  List<bool> isSelected;

  @override
  void initState() {
    super.initState();
    // Initialize the selected list to false (nothing is selected initially)
    isSelected = List<bool>.filled(categories.length, false);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MYColors.bgColor,
      appBar: AppBar(
        title: const Text('My Category',style: AppTextStyles.heading2,),
        centerTitle: true,
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios_new)),
        
        ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
              padding: EdgeInsets.only(left: 15.0),
              child: Text('Customize "My News" categories',style: AppTextStyles.body,),
            ),
          Expanded(
            child: Padding(
                padding: const EdgeInsets.only(top:5, right: 10, left: 5),
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // 2 cards per row
                    childAspectRatio: 3 / 0.9, // Adjust the height-to-width ratio of the cards
                    crossAxisSpacing: 2, // Space between cards horizontally
                    mainAxisSpacing: 2, // Space between cards vertically
                  ),
                  itemCount: categories.length, // Number of cards
                  itemBuilder: (context, index) {
                    return Card(
                    
                      child: ListTile(
                        leading: Icon(
                        icons[index],
                        color: isSelected[index] ? MYColors.buttonColor : Colors.black,),                       
                         title: Text(categories[index],style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                        color: isSelected[index] ? MYColors.buttonColor : Colors.black, // Change text color if selected
                    ),),
                        trailing: IconButton(
                    icon: Icon(
                      Icons.star ,
                      color: isSelected[index] ? MYColors.buttonColor : Colors.grey,
                       // Change icon color if selected
                    ),
                    onPressed: () {
                      setState(() {
                        isSelected[index] = !isSelected[index]; // Toggle selection state
                      });
                    },
                      )),
                    );
                  },
                ),
              ),
          ),
        ],
      ),
    
    );
  }
}