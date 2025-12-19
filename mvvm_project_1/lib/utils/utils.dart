import 'package:another_flushbar/flushbar.dart';
import 'package:another_flushbar/flushbar_route.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Utils{
static void fieldFocusChange(BuildContext context, FocusNode current, FocusNode nextFocus){
  current.unfocus();
  FocusScope.of(context).requestFocus(nextFocus);
}


 static toastMessage (String message){
    Fluttertoast.showToast(
      backgroundColor: Colors.yellow,
      textColor: Colors.black,
      toastLength: Toast.LENGTH_LONG,
      msg:message);

  }


  static void flashBarErrorMsg(String msg, BuildContext context){
    showFlushbar(context: context, 
    flushbar: Flushbar(
      message:msg,
      backgroundColor: Colors.black,
      maxWidth: MediaQuery.of(context).size.height*0.5,
    
      forwardAnimationCurve: Curves.decelerate,
      margin: EdgeInsets.symmetric(horizontal: 20,vertical: 20),
      duration: Duration(seconds: 3),
      flushbarPosition: FlushbarPosition.TOP,
      borderRadius: BorderRadius.circular(20),
      positionOffset: 20,
      icon: Icon(Icons.error, color: Colors.white,),
    )..show(context),
    );
  }

  static snakBar(String Message, BuildContext context){
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(Message),backgroundColor: Colors.red,)
    );
  }
}