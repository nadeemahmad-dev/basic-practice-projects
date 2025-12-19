import 'package:flutter/material.dart';

class CustomTopBar extends StatelessWidget {
  const CustomTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.search, size: 28),

            // Center text with location label
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "location:",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Text(
                  "New York",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            // Profile image
            Stack(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundImage: AssetImage('assets/images/profile.jpg'),
                ),
                
              ],
            ),
          ],
        ),
      ),
    );
  }
}

 SeeAll(){
  return Container(
    padding: EdgeInsets.only(left: 20.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Popular Food', style: TextStyle(color: Colors.black, fontSize: 28, )),
        Padding(
               padding: const EdgeInsets.only(right: 20.0),
              child: Text('view all', style: TextStyle(color: Colors.grey.shade700, fontSize: 14, )),
        ),
      ],
    ),
    
  );
 }
 class Poster extends StatelessWidget {
  const Poster({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
    height: 130,
    margin: EdgeInsets.only(left: 20, right: 10, top: 10),
    width: double.infinity,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      image: DecorationImage(
        image: AssetImage('assets/images/banner.png'),
        fit: BoxFit.fill,
      ),
      
    ),
    
  );
  }
 }

 