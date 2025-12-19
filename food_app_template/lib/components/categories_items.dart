import 'package:flutter/material.dart';
import 'package:food_app_template/components/grid.dart';

class CategoryItems extends StatelessWidget {
  List<Map<String, dynamic>> foodItems=[];
   CategoryItems({super.key, required this.foodItems});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    Text("Category Items", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(width: 48), // Placeholder for the right side
                  ],
                ),
              ),
              Items(foodItem: foodItems,),
            ],
          )),
      )
    );
  }
}