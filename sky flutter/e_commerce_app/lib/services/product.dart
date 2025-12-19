import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_app/model/product.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProductServices{
  DocumentReference docRef= FirebaseFirestore.instance.collection('productCollection').doc();
  Future createProduct(ProductModel model)async{
    FirebaseFirestore.instance
    .collection('productCollection').doc(docRef.id).set(model.toJson(docRef.id));
    

  }

  Future updateProduct(ProductModel model)async{
    FirebaseFirestore.instance
    .collection('productCollection')
    .doc(model.docId).update({
      "name":model.name,
      "description":model.description,
      "price":model.price,
      "image":model.image,
      "discountPrice":model.discountPrice,
      "stock":model.stock,
      "createdAt":model.createdAt,
      
    });

  }
  Future deleteProduct(String productID)async{
     FirebaseFirestore.instance
     .collection('productCollection')
     .doc(productID)
     .delete();
  }

  Stream<List<ProductModel>> getAllProducts(){
    return FirebaseFirestore.instance
    .collection('productCollection')
    .where('userID', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
    .snapshots()
    .map((productList) => productList.docs
    .map( (productModel)=> ProductModel.fromJson(productModel.data())).toList());
  } 
   Stream <List<ProductModel>> getDiscountedProduct(){
    return FirebaseFirestore.instance
    .collection('productCollection')
    .where('discountPrice', isGreaterThan: 0)
    .where('userID', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
    .snapshots()
    .map((discountList)=> discountList.docs
    .map((productModel)=> ProductModel
    .fromJson(productModel.data()))
    .toList());
  }
  Stream <List<ProductModel>> getDiscountProducts(){
    return FirebaseFirestore.instance
    .collection('productCollection')
    .where('discountPrice', isGreaterThan: 0)
    .where('userID', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
    .snapshots()
    .map((withoutDiscountList)=> withoutDiscountList.docs
    .map((productModel)=> ProductModel.fromJson(productModel.data())).toList());
  }
  Stream <List<ProductModel>> getProductWithoutDiscount(){
    return FirebaseFirestore.instance
    .collection('productCollection')
    .where('discountPrice', isEqualTo: 0)
    .where('userID', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
    .snapshots()
    .map((withoutDiscountList)=> withoutDiscountList.docs
    .map((productModel)=> ProductModel.fromJson(productModel.data())).toList());
  }
  
  
  Stream <List<ProductModel>> getOutOfStockProducts(){
    return FirebaseFirestore.instance
    .collection('productCollection')
    .where('stock', isEqualTo: 0)
    .where('userID', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
    .snapshots()
    .map((outOfStockList) => outOfStockList.docs.
    map((productModel)=> ProductModel.fromJson(productModel.data())).toList());
  }

  Future ApplyDiscount(ProductModel model) async {
    await FirebaseFirestore.instance
        .collection('productCollection')
        .doc(model.docId)
        .update({
      "discountPrice": model.discountPrice,
    });
  }

}