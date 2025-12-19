import 'package:flutter/material.dart';
import 'package:food_app_demo_page/views/category_tabs.dart';
import 'package:food_app_demo_page/views/componnets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
 

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return 
    Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        leading: Icon(Icons.arrow_back_ios, color: Colors.black,),
        actions:const [
           Padding(
            padding: const EdgeInsets.all(9.0),
            child: CircleAvatar(backgroundColor: Color(0xFFf8f8ff), child: Icon(Icons.sort, color: Colors.black,),),
          )
        ],
      ),
      body:Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Center(child: Text('Fresh, healthy and delicius!',style: TextStyle(fontSize: 20,color: Colors.black))),
          ),
          SizedBox(height: 15,),
          CategoryTabs(),
        /*  Flexible(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(20),
            itemCount: 6,
            itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: CategoryTab(title: 'Breakfast', img: 'assets/images/breakfast.png'),
            );
            }    
                ),
          ),*/
        
         
         
    
      ]),
    );
  }
}