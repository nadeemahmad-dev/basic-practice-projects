import 'package:flutter/material.dart';
import 'package:multiprovider_state/provider/favoriteProvider.dart';
import 'package:multiprovider_state/screens/favorites/myFavorites.dart';
import 'package:provider/provider.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Items"),
      centerTitle: true,
      actions: [
        InkWell(onTap: (){
          Navigator.push(context,MaterialPageRoute(builder: (context)=>Myfavorites()));
      
        },
        child: Icon(Icons.favorite),),
        SizedBox(width: 20,)
        ],
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(itemCount: 50,itemBuilder: (context,index){
          
                
                return  Consumer<FavoriteItem>(builder: (context,value,child){
                return ListTile(
                   onTap: (){
                if(value.selectedItem.contains(index)){
                   value.removeItem(index);
                }
                else{
                  value.addItem(index);
                }
                   
                   },
                    title: Text('item '+index.toString()),
                    trailing:value.selectedItem.contains(index)?Icon(Icons.favorite): Icon(Icons.favorite_border_outlined),
                  );
                },);
                
                
              }),
          ),
        ],
      ),
    );
  }
}