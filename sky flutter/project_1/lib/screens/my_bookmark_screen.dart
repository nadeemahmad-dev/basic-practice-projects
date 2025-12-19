import 'package:flutter/material.dart';
import 'package:project_1/screens/sign_in_screen.dart';
import 'package:project_1/screens/sign_up_screen.dart';
import 'package:project_1/utils/button.dart';
import 'package:project_1/utils/buttons.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class MyBookmarkScreen extends StatefulWidget {
  const MyBookmarkScreen({super.key});

  @override
  State<MyBookmarkScreen> createState() => _MyBookmarkScreenState();
}

class _MyBookmarkScreenState extends State<MyBookmarkScreen> {
  List<Map<String, String>> newsList = [
    {
      'title':
          "Covid: Dr Scott Atlas - Trump's controversial coronavirus adviser resigns",
      'time': '4 minutes ago',
      'category': 'US & Canada',
      'image': 'assets/images/image 1.jpg',
    },
    {
      'title': 'UNS 1st December 1945 - Singer Bette Midler',
      'time': '4 minutes ago',
      'category': 'US & Canada',
      'image': 'assets/images/image 2.jpg',
    },
  ];
  bool login=false;
  List<bool> isSelected = [];
  bool isSelecting = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    isSelected = List<bool>.filled(newsList.length, false);
  }

  void _deleteSelectedItems() {
    setState(() {
      // Remove the selected items from the news list
      newsList = newsList
          .asMap()
          .entries
          .where((entry) => !isSelected[entry.key])
          .map((entry) => entry.value)
          .toList();
      // Reset isSelected list
      isSelected = List<bool>.filled(newsList.length, false);
      isSelecting = false;
    });
  }
  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          
          content: const Padding(
            padding:  EdgeInsets.all(8.0),
            child: Text('Are you sure you want to delete\n from your Bookmark?',style: AppTextStyles.body,textAlign: TextAlign.center,),
          ),
          actions: [
             const Divider(thickness: 0.3,) ,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
              TextButton(
              child: Text('Delete', style: TextStyle(color: Colors.red),),
              onPressed: () {
                Navigator.of(context).pop();
                _deleteSelectedItems();  
              },
            ),
             TextButton(
              child: const Text('Cancel',style: TextStyle(color: Colors.grey),),
              onPressed: () {
                Navigator.of(context).pop(); 
                
              },
            ),

              ],
            )
            
           
          ],
          
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: isSelecting == false
                    ? InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: const Icon(Icons.arrow_back_ios_new_rounded))
                    : InkWell(
                        onTap: () {
                          setState(() {
                            isSelected =
                                List<bool>.filled(newsList.length, false);
                                isSelecting = false;
                          });
                        },
                        child: const Icon(
                          Icons.close,
                          color: MYColors.buttonColor,
                          
                        )),
                      title: const Text(
                  'My Bookmark',
                  style: AppTextStyles.heading3,
                ),
                actions: [
                  isSelecting == true
                    ? IconButton(
                        icon: Icon(Icons.delete, color: Colors.red[400]),
                        onPressed: _confirmDelete,
                      )
                    : Container(),

                ],
      ),
      backgroundColor: MYColors.bgColor,
      body: 
      login==false? Column(
            children: [
              Image.asset('assets/images/Work scene illustration Pack-03 1.png'),
              const SizedBox(height: 20,),
              const Text('Create an account or login in to Newzler \n to continue.',style: AppTextStyles.heading3,textAlign: TextAlign.center,),
              const SizedBox(height: 20,),
              Row(
                children: [
                  Expanded(child:
                  CustomButton(name: 'login',txtColor: Colors.white,bgcolor: MYColors.buttonColor,callback: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const SignInScreen(),));
                  },) 
                  ),
                  Expanded(child:
                  CustomButton(name: 'Sign up',callback: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const SignUpScreen(),));
                  },) 
                  ),
                ],
              )
            ],
          ):
      newsList.isEmpty
          ? Column(
            children: [
              Image.asset('assets/images/Work scene illustration Pack-08 1.png'),
              const SizedBox(height: 20,),
              Text('Your bookshelf has no news',style: AppTextStyles.heading3,)
            ],
          )
          : Padding(
        padding: const EdgeInsets.only(top: 10, left: 20.0, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 20,
            ),
            Row(
              children: [
                Image.asset('assets/images/document 1.png'),
                const SizedBox(
                  width: 5,
                ),
                const Text(
                  'News',
                  style: AppTextStyles.heading3,
                )
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  itemCount: newsList.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                        onLongPress: () {
                          setState(() {
                            isSelecting = true;
                            isSelected[index] = true;
                          });
                        },
                        child: Row(
                          children: [
                            isSelecting == true
                                ? Checkbox(
                                    value: isSelected[index],
                                    shape: CircleBorder(),
                                    checkColor: Colors.white,
                                    activeColor: MYColors.buttonColor,
                                    onChanged: (bool? value) {
                                      setState(() {
                                        isSelected[index] = value!;
                                      });
                                    },
                                  )
                                : Container(),
                            Container(
                              width: 100,
                              height: 70,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                    10), // Set this value to adjust the corner roundness
                                image: DecorationImage(
                                  image: AssetImage(newsList[index]['image']!),
                                  fit: BoxFit
                                      .fill, // Ensures the image fits inside the container
                                ),
                              ),
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  ListTile(
                                    title: Text(
                                      newsList[index]['title']!,
                                      style: AppTextStyles.body,
                                    ),
                                    subtitle: Row(
                                      children: [
                                        Text(
                                          newsList[index]['time']!,
                                          style: AppTextStyles.body,
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          newsList[index]['category']!,
                                          style: AppTextStyles.body,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )

                        );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

