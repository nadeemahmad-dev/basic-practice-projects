import 'dart:convert';

import 'package:covid_19_app/Services/Utilities/app_url.dart';
import 'package:http/http.dart' as http;
import 'package:covid_19_app/Model/WorldStatesModel.dart';
class StateServices{
  Future<WorldStatesModel> fecthWorkStateRecords() async{
    var response= await http.get(Uri.parse(AppUrl.worldStateApi));
   if(response.statusCode==200) {
     var data = jsonDecode(response.body);
     return WorldStatesModel.fromJson(data);
   }
   else{
     throw Exception('Error');
   }

  }
  Future<List<dynamic>> countriesListApi() async{
    var data;
    var response= await http.get(Uri.parse(AppUrl.countriesList));
    if(response.statusCode==200) {
      data =jsonDecode(response.body);
      return data;
    }
    else{
      throw Exception('Error');
    }

  }
}