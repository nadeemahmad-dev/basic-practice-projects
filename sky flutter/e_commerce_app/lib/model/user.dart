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
    final String? cnic;
    final String? address;
    final int? phone;
    final String? gender;
    final int? createdAt;

    UserModel({
        this.docId,
        this.name,
        this.email,
        this.cnic,
        this.address,
        this.phone,
        this.gender,
        this.createdAt,
    });

    factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        docId: json["docID"],
        name: json["name"],
        email: json["email"],
        cnic: json["cnic"],
        address: json["address"],
        phone: json["phone"],
        gender: json["gender"],
        createdAt: json["createdAt"],
    );

    Map<String, dynamic> toJson(String userID) => {
        "docID": userID,
        "name": name,
        "email": email,
        "cnic": cnic,
        "address": address,
        "phone": phone,
        "gender": gender,
        "createdAt": createdAt,
    };
}
