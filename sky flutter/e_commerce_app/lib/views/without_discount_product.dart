import 'package:e_commerce_app/model/product.dart';
import 'package:e_commerce_app/services/product.dart';
import 'package:e_commerce_app/views/apply_discount.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WithoutDiscountProductScreen extends StatefulWidget {
  const WithoutDiscountProductScreen({super.key});

  @override
  State<WithoutDiscountProductScreen> createState() => _WithoutDiscountProductScreenState();
}

class _WithoutDiscountProductScreenState extends State<WithoutDiscountProductScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Without Discounted Products'),
        centerTitle: true,
      ),
      body: StreamProvider.value(
        value: ProductServices().getProductWithoutDiscount(),
        initialData: [ProductModel()],
        builder: (context, child) {
          List<ProductModel> productlist = context.watch<List<ProductModel>>();
          return ListView.builder(
              itemCount: productlist.length,
              itemBuilder: (context, index) {
                return 
                productlist.length==0? Center(child: Text('No product is WithOut Discount Price')):
                ListTile(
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