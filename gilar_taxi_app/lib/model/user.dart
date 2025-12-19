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
    final String? phone;
    final int? makingYear;
    final String? carModel;
    final String? carPlateNo;
    final int? createdAt;

    UserModel({
        this.docId,
        this.name,
        this.email,
        this.carModel,
        this.carPlateNo,
        this.phone,
        this.makingYear,
        this.createdAt,
    });

    factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        docId: json["docID"],
        name: json["name"],
        email: json["email"],
        carModel: json["carModel"],
        carPlateNo: json["carPlateNo"],
        phone: json["phone"],
        makingYear: json["makingYear"],
        createdAt: json["createdAt"],
    );

    Map<String, dynamic> toJson(String userID) => {
        "docID": userID,
        "name": name,
        "email": email,
        "carModel": carModel,
        "carPlateNo": carPlateNo,
        "phone": phone,
        "makingYear": makingYear,
        "createdAt": createdAt,
    };
}
