import 'package:e_commerce_app/model/product.dart';
import 'package:e_commerce_app/services/product.dart';
import 'package:e_commerce_app/views/apply_discount.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DiscountProductScreen extends StatefulWidget {
  const DiscountProductScreen({super.key});

  @override
  State<DiscountProductScreen> createState() => _DiscountProductScreenState();
}

class _DiscountProductScreenState extends State<DiscountProductScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Discounted Products'),
        centerTitle: true,
      ),
      body: StreamProvider.value(
        value: ProductServices().getDiscountedProduct(),
        initialData: [ProductModel()],
        builder: (context, child) {
          List<ProductModel> productlist = context.watch<List<ProductModel>>();
          return 
          productlist.length==0? Center(child: Text('0 Product on Discount')):
          ListView.builder(
              itemCount: productlist.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 25, // Radius for the avatar
                    backgroundImage:
                        NetworkImage(productlist[index].image.toString()),
                  ),
                  title: Text(productlist[index].name.toString()),
                  subtitle: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("orignal price: "+productlist[index].price.toString() + "\$"),
                      Text("discount :"+productlist[index].discountPrice.toString() + "\$"),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          onPressed: () async {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => ApplyDiscountScreen(model: productlist[index],),));
                          },
                          icon: const Icon(Icons.edit)),
                    ],
                  ),
                );
              });
        },
      ),
      
    );
  }
}