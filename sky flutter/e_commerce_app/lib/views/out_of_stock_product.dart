import 'package:e_commerce_app/model/product.dart';
import 'package:e_commerce_app/services/product.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OutOfStockProduct extends StatefulWidget {
  const OutOfStockProduct({super.key});

  @override
  State<OutOfStockProduct> createState() => _OutOfStockProductState();
}

class _OutOfStockProductState extends State<OutOfStockProduct> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Out of Stock Products'),
        centerTitle: true,
      ),
      body: StreamProvider.value(
        value: ProductServices().getOutOfStockProducts(),
        initialData: [ProductModel()],
        builder: (context, child) {
          List<ProductModel> productlist = context.watch<List<ProductModel>>();
          return 
          productlist.length==0? Center(child: Text('No product is out of stock')):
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
                      Text(productlist[index].description.toString() ),
                      Text(productlist[index].price.toString() + "\$"),
                    ],
                  ),
                  
                );
              });
        },
      ),
      
    );
  }
}