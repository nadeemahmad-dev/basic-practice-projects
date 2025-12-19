import 'dart:convert';

import 'package:api_project_1/model/register.dart';
import 'package:api_project_1/model/token.dart';
import 'package:api_project_1/model/user.dart';
import 'package:http/http.dart'as http;
class AuthServices{
   String baseurl='https://todo-nu-plum-19.vercel.app';
 
   // Register User
   Future <RegisterModel> registerUser({required String email, required String name, required String password}) async{
    http.Response response = await http.post(Uri.parse('$baseurl/users/register'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({"email":email, "name":name, "password":password}));

    if(response.statusCode==200 || response.statusCode==201){
      return RegisterModel.fromJson(jsonDecode(response.body));
    }
    else{
      return RegisterModel();
    }
   }


  //loginUser
  Future <TokenModel> loginUser({required String email, required String password}) async{
   http.Response response= await http.post(Uri.parse('$baseurl/users/login'),
   headers: {'Content-Type': 'application/json'},
   body: jsonEncode({"email":email, "password":password}));
   if (response.statusCode==200 || response.statusCode==201){
    return TokenModel.fromJson(jsonDecode(response.body));
   }
   else{
    return TokenModel();
   }
   
  }
  

 // update Profile
 Future updateProfile({required String token, required String name}) async {
    http.Response response = await http.post(Uri.parse('$baseurl/users/login'),
        body: jsonEncode({"name": name}));
    return;
  }

  ///Get User Profile
  Future<UserModel> getUserProfile(String token) async {
    http.Response response = await http.get(Uri.parse('$baseurl/users/profile'),
        headers: {'Authorization': token});

    if (response.statusCode == 200 || response.statusCode == 201) {
      return UserModel.fromJson(jsonDecode(response.body));
    } else {
      return UserModel();
    }
  }
} 