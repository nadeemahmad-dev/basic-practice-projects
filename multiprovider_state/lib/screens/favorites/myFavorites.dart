import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/favoriteProvider.dart';

class Myfavorites extends StatefulWidget {
  const Myfavorites({super.key});

  @override
  State<Myfavorites> createState() => _MyfavoritesState();
}

class _MyfavoritesState extends State<Myfavorites> {
  @override
  Widget build(BuildContext context) {
    final favorite=Provider.of<FavoriteItem>(context);
    return Scaffold(
      appBar: AppBar(title: Text("My Favorites"),
      centerTitle: true,
      
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(itemCount: favorite.selectedItem.length,itemBuilder: (context,index){
          
                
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