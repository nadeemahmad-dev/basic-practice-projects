// To parse this JSON data, do
//
//     final productModel = productModelFromJson(jsonString);

import 'dart:convert';

ProductModel productModelFromJson(String str) => ProductModel.fromJson(json.decode(str));

String productModelToJson(ProductModel data) => json.encode(data.toJson(data.docId.toString()));

class ProductModel {
    final String? docId;
    final String? name;
    final String? description;
    final String? image;
    final String? userID;
    final int? price;
    final int? discountPrice;
    final int? stock;
    final int? createdAt;

    ProductModel({
        this.docId,
        this.name,
        this.description,
        this.image,
        this.userID,
        this.price,
        this.discountPrice,
        this.stock,
        this.createdAt,
    });

    factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
        docId: json["docID"],
        name: json["name"],
        description: json["description"],
        image: json["image"],
        userID: json["userID"],
        price: json["price"],
        discountPrice: json["discountPrice"],
        stock: json["stock"],
        createdAt: json["createdAt"],
    );

    Map<String, dynamic> toJson(String docID) => {
        "docID": docID,
        "name": name,
        "description": description,
        "image": image,
        "userID": userID,
        "price": price,
        "discountPrice": discountPrice,
        "stock": stock,
        "createdAt": createdAt,
    };
}
