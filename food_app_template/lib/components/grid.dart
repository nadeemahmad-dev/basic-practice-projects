import 'package:flutter/material.dart';
import 'package:food_app_template/pages/productView_page.dart';
import 'package:food_app_template/provider/isLiked_Provider.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class Items extends StatelessWidget {
  final List<Map<String, dynamic>> foodItem;
  const Items({super.key, required this.foodItem});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 630,
      child: Padding(
        padding: const EdgeInsets.only(left: 15.0, right: 13),
        child: GridView.builder(
          itemCount: foodItem.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 3 / 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            final item = foodItem[index];
            final isLiked = context.watch<LikedItemsProvider>().isLiked(
              item['id'],
            );
            return Card(
              elevation: 1.0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Stack(
                  children: [
                    Positioned(
                      left: 10,
                      top: 5,
                      child: GestureDetector(
                        onTap: () {
                          context.read<LikedItemsProvider>().toggleLike(
                            item['id'],
                          );
                        },
                        child: Icon(
                          isLiked ? Icons.favorite : Icons.favorite_border,
                          color: isLiked ? Colors.red : null,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 40,
                      left: 30,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            PageRouteBuilder(
                              transitionDuration: Duration(
                                milliseconds: 700,
                              ),
                              pageBuilder:
                                  (context, animation, secondaryAnimation) =>
                                      ProductView(item: item),
                            ),
                          );
                        },
                        child: SizedBox(
                          height: 80,
                          child: Hero(
                            tag: 'product-image-${item['id']}',
                            child: Image.asset(item['image']),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 18,
                      left: 10,
                      child: Text(
                        item['title'],
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 10,
                      child: Text(
                        "\$${item['price']}",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 10,
                      child: Text(
                        "${item['rating']}",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 1,
                      right: 33,
                      child: Icon(Icons.star, color: Colors.amber, size: 18),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}