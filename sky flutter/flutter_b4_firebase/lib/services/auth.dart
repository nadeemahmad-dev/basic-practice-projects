import 'package:firebase_auth/firebase_auth.dart';

class AuthServices{
  
  Future<User?> registerUser({required String email, required String password }) async{
     UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);
     userCredential.user!.sendEmailVerification();
     return userCredential.user;

  }

  Future<User?> signInUser({required String email, required String password})async{
    UserCredential userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);
    return userCredential.user;
  }

  Future forgotPassword(String email){
    return FirebaseAuth.instance.sendPasswordResetEmail(email: email);
  }
}