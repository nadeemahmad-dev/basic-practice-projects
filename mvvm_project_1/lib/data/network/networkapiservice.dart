import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:mvvm_project_1/data/network/baseapiservice.dart';

import 'package:mvvm_project_1/data/network/response/app_exceptions.dart';

class NetworkApiService extends BaseApiService{

  
  @override
  Future getGetApiResponse(String url) async{
    dynamic responsejson;
    try{
      final response= await http.get(Uri.parse(url)).timeout(const Duration(seconds: 10));
      return responsejson= returnResponse(response);
    }on SocketException{
      throw FetchDataExpection('No Internet Connection');
    }
    
    return responsejson;
  }

  @override
  Future getPostApiResponse(String url,dynamic data) async {
    dynamic responsejson;
    try{
     Response response =await post(
      Uri.parse(url),
      body : data
     ).timeout(const Duration(seconds: 10));
    }on SocketException{
      throw FetchDataExpection('No Internet Connection');
    }
    
    return responsejson;
  }

  dynamic returnResponse(http.Response response){
    switch(response.statusCode){
      case 200:
        dynamic responsejson= jsonDecode(response.body);
        return responsejson;
      case 400:
        throw BadRequestExpection(response.body.toString());
      case 404:
        throw UnauthorizedExpection(response.body.toString());
      default :
        throw FetchDataExpection('Error Accred While Communication With Server with Status Code'+response.statusCode.toString());
      
    }

  }

}