import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gilar_taxi_app/model/user.dart';

class UserServices{
   ///Create User
  Future createUser(UserModel model) async {
    await FirebaseFirestore.instance
        .collection('userCollection')
        .doc(model.docId)
        .set(model.toJson(model.docId.toString()));
  }
   ///Update User
  Future updateUserCarDetail(UserModel model) async {
    await FirebaseFirestore.instance
        .collection('userCollection')
        .doc(model.docId)
        .update(
          {
            "carModel": model.carModel,
            "carPlateNo": model.carPlateNo,
            "makingYear": model.makingYear,
            "createdAt": model.createdAt,
          }
        );
  }
  Future updateUserPhone(UserModel model) async {
    await FirebaseFirestore.instance
        .collection('userCollection')
        .doc(model.docId)
        .update(
          {
            "phone": model.phone,
            
          }
        );
  }
}