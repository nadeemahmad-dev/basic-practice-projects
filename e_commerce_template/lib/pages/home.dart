import 'dart:convert';

import 'package:e_commerce_template/model/product.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<dynamic> productList=[];
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Container(
            height: 200,
            color: Colors.blue,
            child: Center(
              child: Text(
                'Welcome to E-commerce App',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
          ),
        ),
        SliverAppBar(
          pinned: true,
          title:  Row(
              children: [
                Expanded(
                  child: Container(
                    height: 50,
                    child: TextField(
                      readOnly: true,
                      cursorColor: Colors.grey,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                        filled: true,
                        fillColor: Colors.white,
                        prefixIcon: Icon(Icons.search, color: Colors.black),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none
                        ),
                        hintText: "Search e.g Cotton Sweatshirt",
                        hintStyle: TextStyle(fontSize: 14, color: Colors.black),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: IconButton(
                    onPressed: () {
                    // showFilterModal();
                    },
                    icon: Icon(Icons.filter_list, color: Colors.black, size: 30,),
                  ),
                )
              ],
            ),

        ),
        SliverList(
          delegate: SliverChildListDelegate([
            Container(
              height: 200,
              padding: EdgeInsets.only(top: 20,left: 10),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [  
                      Text('Papolur Products', style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
                      Padding(
                        padding: const EdgeInsets.only(right: 20.0),
                        child: Text('See All', style: TextStyle(color: Colors.black, fontSize: 14, )),
                      ),
                    ],
                    
                  ),
                  SizedBox(height: 10,),
                   Expanded(
                    child: ListView.builder(
                      reverse: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: productList.length,
                      itemBuilder: (context, index) {
                        return _buildContainer(productList[index]);
                      }
                    )
                  )
                ],
              ),
              ),
            Container(
              height: 200,
              padding: EdgeInsets.only(top: 20,left: 10),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      
                      Text('For You', style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
                      Padding(
                        padding: const EdgeInsets.only(right: 20.0),
                        child: Text('See All', style: TextStyle(color: Colors.black, fontSize: 14, )),
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),
                   Expanded(
                    child: ListView.builder(
                      reverse: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: 8,
                      itemBuilder: (context, index) {
                        return forYou(productList[index]);
                      }
                    )
                  )
                ],
              ),
              ),
            Container(
              height: 300,
              padding: EdgeInsets.only(top: 20,left: 10),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      
                      Text('Summer Collection', style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
                      Padding(
                        padding: const EdgeInsets.only(right: 20.0),
                        child: Text('See All', style: TextStyle(color: Colors.black, fontSize: 14, )),
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),
                   Expanded(
                    child: ListView.builder(
                      
                      scrollDirection: Axis.horizontal,
                      itemCount: 8,
                      itemBuilder: (context, index) {
                        return Container(
                          color: Colors.black,
                          width: 100,
                          height: 100,
                          child: Text('data', style: TextStyle(color: Colors.white),),
                        );
                      }
                    )
                  )
                ],
              ),
              ),


          ]
        )),

      ],);
  }
  Future<void> products() async {
    final String response = await rootBundle.loadString('assets/products.json');
    final data = await json.decode(response);

    setState(() {
      productList = data['products']
        .map((data) => Product.fromJson(data)).toList();
    });
  }
}

_buildContainer(Product product){
  print(product.price);
  return AspectRatio(
    aspectRatio: 2/1,
    child: Container(
      margin: EdgeInsets.only(right: 20, bottom: 25),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        boxShadow: [BoxShadow(
                offset: Offset(5, 10),
                blurRadius: 15,
                color: Colors.grey.shade200,
              )],
      ),
      padding: EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
                height: 150,
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.network(product.imageURL, fit: BoxFit.cover)
                      ),
                    ),
                    // Add to cart button
                    Positioned(
                      right: 5,
                      bottom: 5,
                      child: MaterialButton(
                        color: Colors.black,
                        minWidth: 45,
                        height: 45,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50)
                        ),
                        onPressed: () {
                          //addToCartModal();
                        },
                        padding: EdgeInsets.all(5),
                        child: Center(child: Icon(Icons.shopping_cart, color: Colors.white, size: 20,)),
                      ),
                    )
                  ],
                ),
              )
        ],
      ),
    ),
  );
}
forYou(Product product) {
    return AspectRatio(
      aspectRatio: 2/ 1,
      child: Container(
        margin: EdgeInsets.only(right: 20, bottom: 25),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
          boxShadow: [BoxShadow(
            offset: Offset(5, 10),
            blurRadius: 15,
            color: Colors.grey.shade200,
          )],
        ),
        padding: EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 100,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(product.imageURL, fit: BoxFit.cover)),
            ),
            SizedBox(width: 10,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(product.name,
                    style: TextStyle(color: Colors.black, fontSize: 18,),
                  ),
                  SizedBox(height: 5,),
                  Text(product.brand, style: TextStyle(color: Colors.orange.shade400, fontSize: 13,),),
                  SizedBox(height: 10,),
                  // ignore: prefer_interpolation_to_compose_strings
                  Text("\$ " +product.price.toString() + '.00',
                    style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                ]
              ),
            )
          ],
        ),
      ),
    );
  }

