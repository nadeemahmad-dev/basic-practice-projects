import 'package:e_commerce_app/model/product.dart';
import 'package:e_commerce_app/services/product.dart';
import 'package:flutter/material.dart';

class ApplyDiscountScreen extends StatefulWidget {
  ProductModel model;
  ApplyDiscountScreen({super.key, required this.model});

  @override
  State<ApplyDiscountScreen> createState() => _ApplyDiscountScreenState();
}

class _ApplyDiscountScreenState extends State<ApplyDiscountScreen> {
  TextEditingController discountController = TextEditingController();
  bool isLoading = false;
  void initState() {
    super.initState();
    discountController.text = widget.model.discountPrice.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Apply Discount on Product"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: discountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(
                      borderSide: BorderSide(
                    color: Colors.black,
                  )),
                  focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                    color: Colors.blue,
                    width: 2,
                  )),
                  labelText: "Discount on Product",
                ),
              ),
            ),
            ElevatedButton(
                onPressed: () {
                  if (int.tryParse(discountController.text)! >
                      widget.model.price!) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Discount Price cannot be Greater then the Product Price")));
                    return;
                  }
                  try {
                    isLoading = true;
                    setState(() {});
                    ProductServices()
                        .ApplyDiscount(ProductModel(
                            discountPrice:
                                int.tryParse(discountController.text),
                            createdAt: DateTime.now().microsecondsSinceEpoch,
                            docId: widget.model.docId.toString()))
                        .then((val) {
                      isLoading = false;
                      setState(() {});
                      showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: const Text("Message"),
                              content: Text('Apply Discount Successfully'),
                              actions: [
                                TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                      Navigator.pop(context);
                                    },
                                    child: Text('OK'))
                              ],
                            );
                          });
                    });
                  } catch (e) {
                    isLoading = false;
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(e.toString())));
                  }
                },
                child: isLoading
                    ? Center(child: CircularProgressIndicator())
                    : const Text("Apply Discount Product"))
          ],
        ),
      ),
    );
  }
}
