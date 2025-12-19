// To parse this JSON data, do
//
//     final userModel = userModelFromJson(jsonString);

import 'dart:convert';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson(data.docId.toString()));

class UserModel {
    final String? docId;
    final String? name;
    final String? email;
    final String? address;
    final String? phoneNumber;
    final int? createdAt;

    UserModel({
        this.docId,
        this.name,
        this.email,
        this.address,
        this.phoneNumber,
        this.createdAt,
    });

    factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        docId: json["docID"],
        name: json["name"],
        email: json["email"],
        address: json["address"],
        phoneNumber: json["phoneNumber"],
        createdAt: json["createdAt"],
    );

    Map<String, dynamic> toJson(String userID) => {
        "docID": userID,
        "name": name,
        "email": email,
        "address": address,
        "phoneNumber": phoneNumber,
        "createdAt": createdAt,
    };
}
