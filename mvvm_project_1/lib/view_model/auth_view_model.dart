import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mvvm_project_1/repository/auth_respository.dart';
import 'package:mvvm_project_1/utils/routes/routes_names.dart';

import '../utils/utils.dart';

class AuthViewModel with ChangeNotifier{

  final _myRepo = AuthRepository();
  bool _loading =false;
  bool get loading =>_loading;

  bool _signuploading =false;
  bool get signuploading =>_signuploading;

  setLoading(bool value){
   _loading=value;
   notifyListeners();
  }

  setSignUpLoading(bool value){
   _loading=value;
   notifyListeners();
  }

Future<void> loginApi(dynamic data, BuildContext context)async{
 _myRepo.loginApi(data).then((value){
  print("error"+value.toString());
  if(kDebugMode){
    print(value.toString());
  }

 }).onError((error, stackTrace) {
  if(kDebugMode){
    print(error.toString());
  }

 });

}

Future<void> registerApi(dynamic data ,BuildContext context) async{
    setSignUpLoading(true);
    _myRepo.loginApi(data).then((value) {
      setSignUpLoading(false);
    Utils.flashBarErrorMsg('Register Successfully', context);
    Navigator.pushNamed(context, RoutesName.login);
    if(kDebugMode){
     print(value.toString());
     
    }
    }).onError((error, stackTrace) {
      setSignUpLoading(false);
      if(kDebugMode){
        Utils.flashBarErrorMsg(error.toString(),context);
      print(error.toString());
      }
    
    });

  }


}