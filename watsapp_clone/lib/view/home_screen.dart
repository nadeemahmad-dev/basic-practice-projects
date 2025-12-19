import 'package:flutter/material.dart';
import 'package:watsapp_clone/utils/colors.dart';

import '../utils/reused_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Map breakfast={
   'category':['BreakFast','Lunch','Dinner','Salad','Sandwich','Pizza','fruits'],
   'name' :['EggTost','Croissant Plate','Eggs','Partha','Tea','burger',],
   'price' :['6','10','12','18','20','40',],
   'images' :['assets/images/breakfast.png', 'assets/images/lunch.png','assets/images/breakfast.png','assets/images/breakfast.png','assets/images/breakfast.png','assets/images/breakfast.png',],
  };
  List breakfastname=['EggTost','Croissant Plate','Eggs','Partha','Tea'];
  @override
  Widget build(BuildContext context) {
    return  DefaultTabController(length: 6, child: Scaffold(
      appBar: AppBar(
        toolbarHeight: 150,
        title: Text('Sofie Bakery', style: TextStyle(color: Colors.yellow),),
        centerTitle: true,
        leading: Icon(Icons.arrow_back_ios, color: Colors.black,),
        bottom:  TabBar(
            isScrollable: true,
            labelColor: AppColor.titleColor,
            indicatorColor: AppColor.titleColor,
            indicatorSize:TabBarIndicatorSize.label ,
            physics: BouncingScrollPhysics(),
            unselectedLabelColor: AppColor.textColor,
          tabs: [
              Tab( child:CategoryTab(title: 'BreakFast',img: 'assets/images/breakfast.png'),),
              Tab(child: CategoryTab(title: 'Lunch',img: 'assets/images/lunch.png'),),
              Tab(child: CategoryTab(title: 'Dinner',img: 'assets/images/dinner.png'),),
              Tab(child: CategoryTab(title: 'Salad',img: 'assets/images/salad.png'),),
              Tab(child: CategoryTab(title: 'Sandwich',img: 'assets/images/sandwich.png'),),
              Tab(child: CategoryTab(title: 'Pizza',img: 'assets/images/pizza.png'),),
        ]),
       actions: [
        Padding(
            padding: const EdgeInsets.all(9.0),
            child: CircleAvatar(backgroundColor: Color(0xFFf8f8ff), child: Icon(Icons.sort, color: Colors.black,),),
          )
       ],
      ),
          body: TabBarView(children: [
            ReuseListView(breakfast: breakfast,),
            ReuseListView(breakfast: breakfast,),
            ReuseListView(breakfast: breakfast,),
            ReuseListView(breakfast: breakfast,),
            ReuseListView(breakfast: breakfast,),
            ReuseListView(breakfast: breakfast,),
        
        ])
    ),
    );
  }
}