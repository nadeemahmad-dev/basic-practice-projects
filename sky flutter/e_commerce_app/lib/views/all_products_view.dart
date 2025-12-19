import 'package:e_commerce_app/model/product.dart';
import 'package:e_commerce_app/services/product.dart';
import 'package:e_commerce_app/views/add_product_view.dart';
import 'package:e_commerce_app/views/update_product_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AllProductsScreen extends StatefulWidget {
  const AllProductsScreen({super.key});

  @override
  State<AllProductsScreen> createState() => _AllProductsScreenState();
}

class _AllProductsScreenState extends State<AllProductsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        centerTitle: true,
      ),
      body: StreamProvider.value(
        value: ProductServices().getAllProducts(),
        initialData: [ProductModel()],
        builder: (context, child) {
          List<ProductModel> productlist = context.watch<List<ProductModel>>();
          return ListView.builder(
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
                      Text(productlist[index].description.toString()),
                      Text('${(productlist[index].price ?? 0) - (productlist[index].discountPrice ?? 0)}'),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          onPressed: () async {
                            await ProductServices().deleteProduct(
                                productlist[index].docId.toString());
                          },
                          icon: const Icon(Icons.delete)),
                      IconButton(
                          onPressed: () async {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateProductScreen(model: productlist[index],),));
                          },
                          icon: const Icon(Icons.edit)),
                    ],
                  ),
                );
              });
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => AddProductScreen()));
        },
        label: const Text('Add Product'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
