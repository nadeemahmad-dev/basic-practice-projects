import 'package:mvvm_project_1/data/network/baseapiservice.dart';
import 'package:mvvm_project_1/data/network/networkapiservice.dart';
import 'package:mvvm_project_1/res/components/app_url.dart';

class AuthRepository{
  BaseApiService _apiServices= NetworkApiService();

  Future<dynamic> loginApi(dynamic data)async{
    try{
      dynamic response = await _apiServices.getPostApiResponse(AppUrl.loginUrl, data);
      return response;
    }catch(e){
      throw e;
    }

  }

  Future<dynamic> registerApi(dynamic data)async{
    try{
      dynamic response = await _apiServices.getPostApiResponse(AppUrl.resigterUrl, data);
      return response;
    }catch(e){
      throw e;
    }

  }
}