import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gilar_taxi_app/screens/phone_Otp.dart';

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
  Future phoneAuthentication(String phoneNumber, BuildContext context, String userid){
    return FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phoneNumber, 
      verificationCompleted: (PhoneAuthCredential credential) {}, 
      verificationFailed: (FirebaseAuthException e) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message!)));
      }, 
      codeSent: (String verificationId, int? resendToken, ) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PhoneOtpScreen(verificationId: verificationId, uid: userid,phone: phoneNumber, ),
          ),
        );
      }, 
      codeAutoRetrievalTimeout: (String verificationId) {});
  }
}