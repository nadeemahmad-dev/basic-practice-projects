import 'package:e_commerce_app/model/product.dart';
import 'package:e_commerce_app/services/product.dart';
import 'package:e_commerce_app/views/all_products_view.dart';
import 'package:e_commerce_app/views/discount_product_view.dart';
import 'package:e_commerce_app/views/out_of_stock_product.dart';
import 'package:e_commerce_app/views/without_discount_product.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('Product Dashboard'),),
    body: StreamProvider.value(
      value:ProductServices().getAllProducts() , 
      initialData: [ProductModel()],
      builder: (context, child){
        List<ProductModel> allproductlist=context.watch<List<ProductModel>>();
        return StreamProvider.value(
          value: ProductServices().getDiscountProducts(), 
          initialData: [ProductModel()],
          builder: (context, child){
            List<ProductModel> discountproducts= context.watch<List<ProductModel>>();
            return StreamProvider.value(
              value: ProductServices().getProductWithoutDiscount(), 
              initialData: [ProductModel()],
              builder: (context, child){
                List<ProductModel> withoutdiscountlist=context.watch<List<ProductModel>>();
                return StreamProvider.value(
                  value: ProductServices().getOutOfStockProducts(), 
                  initialData: [ProductModel()],
                  builder: (context, child){
                    List<ProductModel> outofstocklist= context.watch<List<ProductModel>>();
                    return Column(
                          children: [
                            ListTile(
                              title: InkWell(
                                onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context) => AllProductsScreen(),));},
                                child: const Text('All Products'),
                              ),
                              subtitle: Text(allproductlist.length.toString()),
                            ),
                            ListTile(
                              title: InkWell(
                                onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context) => DiscountProductScreen(),));},
                                child: const Text('Discount Products'),
                              ),
                              subtitle:
                                  Text(discountproducts.length.toString()),
                            ),
                            ListTile(
                              title: InkWell(
                                onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context) => WithoutDiscountProductScreen(),));},
                                child: const Text('Without Discount Products'),
                              ),
                              subtitle:
                                  Text(withoutdiscountlist.length.toString()),
                            ),
                            ListTile(
                              title: InkWell(
                                onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context) => OutOfStockProduct(),));},
                                child: const Text('Out Of Stock Products'),
                              ),
                              subtitle: Text(outofstocklist.length.toString()),
                            )
                          ],
                        );
                  },);
              },
              );
          },
          );
      },
      ),);
  }
}