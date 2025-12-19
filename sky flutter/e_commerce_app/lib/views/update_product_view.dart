import 'dart:io';

import 'package:e_commerce_app/model/product.dart';
import 'package:e_commerce_app/services/product.dart';
import 'package:e_commerce_app/services/upload_file_services.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UpdateProductScreen extends StatefulWidget {
   ProductModel model; 
  UpdateProductScreen({super.key, required this.model});
 
  @override
  State<UpdateProductScreen> createState() => _UpdateProductScreenState();
}

class _UpdateProductScreenState extends State<UpdateProductScreen> {
  TextEditingController nameController= TextEditingController();
  TextEditingController descriptionController= TextEditingController();
  TextEditingController priceController= TextEditingController();
  TextEditingController stockController= TextEditingController();
  TextEditingController discountController= TextEditingController();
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
  void initState() {
    super.initState();

    // Set initial values in the initState method
    nameController.text = widget.model.name.toString();
    descriptionController.text = widget.model.description.toString();
    priceController.text = widget.model.price.toString();
    stockController.text = widget.model.stock.toString();
    discountController.text = widget.model.discountPrice.toString();
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Update Product"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
        child: Stack(children: <Widget>[
          CircleAvatar(
            radius: 40.0,
            backgroundImage: image == null
                ? NetworkImage(widget.model.image.toString())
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
                      if (int.tryParse(discountController.text)!>int.tryParse(priceController.text)!) {
                        ScaffoldMessenger.of(context).showSnackBar(
                           const  SnackBar(content: Text("Discount Price cannot be greater then Product Price.")));
                        return;
                      }
                      if (priceController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                           const  SnackBar(content: Text("Price cannot be empty.")));
                        return;
                      }
                      
                      
                try {
                  isLoading=true;
                  setState(() {
                    
                  });
                    UploadFileServices().getUrl(image).then((fileUrl) async{
                    ProductServices().updateProduct(ProductModel(
                    name:nameController.text,
                    description: descriptionController.text,
                    price: int.tryParse(priceController.text),
                    stock: int.tryParse(stockController.text),
                    discountPrice: int.tryParse(discountController.text),
                    image:fileUrl == ""?widget.model.image.toString(): fileUrl,
                    createdAt: DateTime.now().microsecondsSinceEpoch,
                    docId: widget.model.docId.toString()
          
                  )).then((val){
                  isLoading=false;
                  setState(() {
                    
                  });
                  showDialog(context: context, builder: (context){
                    return AlertDialog(
                    title: const Text("Message"),
                    content: Text('Product Successfully'),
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
              child: isLoading? Center(child: CircularProgressIndicator()): const Text("Update Product"))
          ],
        ),
      ),
    );
  }
}