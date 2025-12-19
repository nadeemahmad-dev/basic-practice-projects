import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:watsapp_clone/utils/colors.dart';

class CategoryTab extends StatelessWidget {
  String title;
final  String img;
   CategoryTab({required this.title,required this.img, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      width: 100,

      child: Stack(  
        children: [
          Positioned(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage('assets/images/dinner1.jpeg'),fit: BoxFit.fill),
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

class ReuseListView extends StatelessWidget {
  Map breakfast;
  ReuseListView({required this.breakfast, super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(itemCount:breakfast["name"].length,itemBuilder: (context, index) {
              return index==0? Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                    Padding(
                      padding:  EdgeInsets.only(top: 8.0,left: 15),
                      child: Container(
                      child:Text('${breakfast["category"][index].toString()}',style: TextStyle(fontSize: 20),) ),),
                  ],),
                  Divider(color: Colors.black12,),
                 Column(
                  children: [
                    ListTile(
                      leading: Image.asset('assets/images/breakfast.png'),
                      title: Text('${breakfast["name"][index]}'),
                      subtitle: Text("\$6"),
                      trailing: Icon(Icons.add , color: AppColor.iconColor,)
                      
                    ),
                    Divider(color: Colors.black12,),
                  ],
                ),
                ],
              ):Column(
                  children: [
                    ListTile(
                      leading: Image.asset('${breakfast["images"][index]}'),
                      title: Text('${breakfast["name"][index]}'),
                      subtitle: Text('${breakfast["price"][index]}'),
                      trailing: Icon(Icons.add , color: AppColor.iconColor,)
                      
                    ),
                    Divider(color: Colors.black12,),
                  ],
                );
              },);
  }
}