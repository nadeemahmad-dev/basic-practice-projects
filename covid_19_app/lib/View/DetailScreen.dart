import 'package:flutter/material.dart';

import 'HomeScreen.dart';

class DetailScreen extends StatefulWidget {
  String image;
  String name;
  int totalCases,totalDeaths,totalRecovered,active,critical,test;


  DetailScreen({
      required this.image,
      required this.name,
      required this.totalCases,
      required this.totalDeaths,
      required this.totalRecovered,
      required this.active,
      required this.critical,
      required this.test});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(widget.name),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Padding(
              padding: const EdgeInsets.only(top:55.0,left: 8.0,right: 8.0),
              child: Container(
                height: MediaQuery.of(context).size.height *0.5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade900,
                  borderRadius: BorderRadius.circular(30)
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ReuseableRow(title: 'Total Cases', value: widget.totalCases.toString()),
                    ReuseableRow(title: 'Total Deaths', value: widget.totalDeaths.toString()),
                    ReuseableRow(title: 'Total Recovered', value:widget.totalRecovered.toString()),
                    ReuseableRow(title: 'Active', value: widget.active.toString(),),
                    ReuseableRow(title: 'Critical', value: widget.critical.toString(),),
                    ReuseableRow(title: 'Tests', value:widget.test.toString(),),

                  ],
                ),
              ),
            ),
            CircleAvatar(backgroundImage: NetworkImage(widget.image),radius: 50,),
          ],
        ),
      ),
    );
  }
}
