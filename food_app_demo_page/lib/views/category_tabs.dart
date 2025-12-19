import 'package:flutter/material.dart';

import 'componnets.dart';

class CategoryTabs extends StatefulWidget {
  const CategoryTabs({super.key});

  @override
  State<CategoryTabs> createState() => _CategoryTabsState();
}

class _CategoryTabsState extends State<CategoryTabs> with SingleTickerProviderStateMixin {
 late TabController _tabController;
  @override
  void initState() {
    _tabController = new TabController(length: 6, vsync: this);
    super.initState();
  }
  
  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        DefaultTabController(length: 6, child: 
          TabBar(
            isScrollable: true,
            controller: _tabController,  
            labelColor: Colors.yellow,
            labelStyle: TextStyle(fontSize: 15),
            indicatorColor: Colors.yellow,
            indicatorSize:TabBarIndicatorSize.label ,
            physics: BouncingScrollPhysics(),
            unselectedLabelColor: Colors.black,
            tabs: [
              Tab(child: CategoryTab(title: 'BreakFast',img: 'assets/images/breakfast.png'),),
              Tab(child: CategoryTab(title: 'Lunch',img: 'assets/images/lunch.png'),),
              Tab(child: CategoryTab(title: 'Dinner',img: 'assets/images/dinner.png'),),
              Tab(child: CategoryTab(title: 'Salad',img: 'assets/images/salad.png'),),
              Tab(child: CategoryTab(title: 'Sandwich',img: 'assets/images/sandwich.png'),),
              Tab(child: CategoryTab(title: 'Pizza',img: 'assets/images/pizza.png'),),
        
          ],
          ),
         ),
        
         
         
      ],
    );
  }
}

  
class CategoryTab extends StatelessWidget {
  String title;
final  String img;
   CategoryTab({required this.title,required this.img, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      width: 90,

      child: Stack(  
        children: [
          Positioned(
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage(img),fit: BoxFit.fill),
                borderRadius: BorderRadius.circular(10)
              ),
             ),
          ),
           Positioned(
            left: 10,
            bottom: 5,
            child: Text(title , style: TextStyle(fontWeight: FontWeight.bold),))
    
        ],
      
      ),
    );
  }
}