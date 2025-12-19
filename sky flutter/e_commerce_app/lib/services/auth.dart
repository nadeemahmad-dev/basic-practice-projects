import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
class AuthServices{
  //registerUser
  Future<User?> registerUser( {required String email, required String password})async{
    UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);
    userCredential.user!.sendEmailVerification();
    return userCredential.user;
  }

  // loginUser
  Future<User?> loginUser({required String email, required String password})async{
    UserCredential userCredential= await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);
    return userCredential.user;
  }

  //forgotPassword 
  Future forgotPassword(String email)async{
    return await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
  }
}