import 'package:flutter/material.dart';
import 'package:project_1/screens/more_screen.dart';
import 'package:project_1/screens/trending_screen.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  int myIndex=0;
  List<Widget> widgetList=[
    const Text('Home'),
    const TrendingScreen(),
    const Text('Videos'),
    const Text('Search'),
    const MoreScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MYColors.bgColor,
      
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: myIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 0,
      
        onTap: (index){
          setState(() {
            myIndex=index;
          });
        },
        items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.black), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.trending_up_outlined, color: Colors.black),label: 'Trending'),
        BottomNavigationBarItem(icon: Icon(Icons.slow_motion_video_rounded, color: Colors.black,), label: 'Videos'),
        BottomNavigationBarItem(icon: Icon(Icons.search_outlined, color: Colors.black,), label: 'Search'),
        BottomNavigationBarItem(icon: Icon(Icons.more_horiz_rounded,color: Colors.black,), label: 'More', ),
      ]),
      body: Center(
        child: widgetList[myIndex],
      ),
    );
  }
}