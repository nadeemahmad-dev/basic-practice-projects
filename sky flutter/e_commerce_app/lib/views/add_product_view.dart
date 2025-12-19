import 'dart:developer';
import 'dart:io';

import 'package:e_commerce_app/model/product.dart';
import 'package:e_commerce_app/services/product.dart';
import 'package:e_commerce_app/services/upload_file_services.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AddProductScreen extends StatefulWidget {
  AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  TextEditingController nameController= TextEditingController();
  TextEditingController descriptionController= TextEditingController();
  TextEditingController priceController= TextEditingController();
  TextEditingController stockController= TextEditingController();
  bool isLoading= false;
  File? image;
  final picker= ImagePicker();
    Future getImage() async{
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if(picked!= null){
      print(picked.path);
      image=File(picked.path);
      setState(() {
        
      });
    }
    else{
      print('no image Selected');
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Product"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
        child: Stack(children: <Widget>[
          CircleAvatar(
            radius: 40.0,
            backgroundImage: image == null
                ? AssetImage("assets/images/black.jpg")
                : FileImage(image!),
          ),
          Positioned(
            bottom: 25.0,
            right: 25.0,
            child: InkWell(
              onTap: () {
               getImage();
              },
              child: const Icon(
                Icons.camera_alt,
                color: Colors.blue,
                size: 28.0,
              ),
            ),
          ),
        ]),
            ),
            Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextFormField(
          controller: nameController,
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
           labelText: "Product Name",
          ),
        ),
            ),
            Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextFormField(
          controller: descriptionController,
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
           labelText: "Product Description",
          ),
        ),
            ),
            Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextFormField(
          controller: priceController,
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
           labelText: "Product Price",
          ),
        ),
            ),
            Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextFormField(
          controller: stockController,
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
           labelText: "Product Stock",
          ),
        ),
            ),
             ElevatedButton(onPressed: () {
                if (nameController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                           const  SnackBar(content: Text("Name cannot be empty.")));
                        return;
                      }
                      if (descriptionController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Description cannot be empty.")));
                        return;
                      }
                      if (priceController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                           const  SnackBar(content: Text("Price cannot be empty.")));
                        return;
                      }
                      if (priceController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                           const  SnackBar(content: Text("Price cannot be empty.")));
                        return;
                      }
                      if (image==null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Kindly Upload Image")));
                        return;
                      }
                try {
                  isLoading=true;
                  setState(() {
                    
                  });
                  UploadFileServices().getUrl(image).then((fileUrl) async{
                    ProductServices().createProduct(ProductModel(
                    name:nameController.text,
                    description: descriptionController.text,
                    userID: FirebaseAuth.instance.currentUser!.uid,
                    price: int.tryParse(priceController.text),
                    stock: int.tryParse(stockController.text),
                    discountPrice: 0,
                    image: fileUrl,
                    createdAt: DateTime.now().microsecondsSinceEpoch
          
                  )).then((val){
                  isLoading=false;
                  setState(() {
                    
                  });
                  showDialog(context: context, builder: (context){
                    return AlertDialog(
                    title: const Text("Message"),
                    content: Text('Product Added Successfully'),
                    actions: [
                      TextButton(onPressed: (){
                        Navigator.pop(context);
                        Navigator.pop(context);}, child: Text('OK'))
                    ],
                    );
                  });
                  });
        
                  });
                   
                }
                catch(e){
                  isLoading=false;
                  ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(e.toString())));
                }
              }, 
              child: isLoading? Center(child: CircularProgressIndicator()): const Text("Add Product"))
          ],
        ),
      ),
    );
  }
}