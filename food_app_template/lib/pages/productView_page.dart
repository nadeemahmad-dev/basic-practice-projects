import 'package:flutter/material.dart';
import 'package:food_app_template/provider/isLiked_Provider.dart';
import 'package:provider/provider.dart';

class ProductView extends StatefulWidget {
  // ignore: prefer_typing_uninitialized_variables
   var item;
   ProductView({super.key , required this.item});

  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView> {
  @override
  Widget build(BuildContext context) {
    final isLiked = context.watch<LikedItemsProvider>().isLiked(widget.item['id']);
    return Scaffold(
      body: SafeArea(child: 
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                  IconButton(
                    icon: Icon(isLiked ? Icons.favorite : Icons.favorite_border,
                            color: isLiked ? Colors.red : null,),
                    onPressed: () {
                      context.read<LikedItemsProvider>().toggleLike(widget.item['id']);
                    },
                  ),
                ],
              ),
            ),
            Center(
              child: Hero(
              tag: 'product-image-${widget.item['id']}',
              child: Image.asset(
                     widget.item['image'],
                     height: 200, // or any size you want
  ),
),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20.0,right: 20.0, top: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.item['title'],
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                '\$${widget.item['price']}',
                style: TextStyle(fontSize: 20, color: Colors.green),
              ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left:20.0, right: 16.0),
              child: Text(
                widget.item['description'],
                style: TextStyle(fontSize: 18, color: Colors.grey.shade700 ),
              ),
            ),
        
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment:  MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Rating: ${widget.item['rating']}',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  TextButton(
                    onPressed: () {
                      // Add to cart functionality can be implemented here
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${widget.item['title']} added to cart')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                    child: Text('Add to Cart', style: TextStyle(fontSize: 18, color: Colors.white)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}