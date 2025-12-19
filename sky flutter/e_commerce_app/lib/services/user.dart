import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_app/model/user.dart';

class UserServices{
  
   ///Create User
  Future createUser(UserModel model) async {
    await FirebaseFirestore.instance
        .collection('userCollection')
        .doc(model.docId)
        .set(model.toJson(model.docId.toString()));
}
}