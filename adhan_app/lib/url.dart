
import 'dart:convert';

import 'package:http/http.dart'as http;
import 'package:adhan_app/Home_pagr.dart';

class AppUrl {
 static DateTime today = DateTime.now();
 static  String date="${today.day}-${today.month}-${today.year}";
 static String adds='';
 
 static  String timeurl='https://api.aladhan.com/timingsByAddress/'+date.toString()+'?address=';
 static var data;
 static Future<void> getApi()async{
  if(adds==''){

 final response=await http.get(Uri.parse(timeurl+'Pakistan'));
 if(response.statusCode==200){
    
    print(timeurl);
    data=jsonDecode(response.body.toString());
   }
   else{
    print('Somethine Else');
   }
  }
  else{
    final response=await http.get(Uri.parse(timeurl+adds));
 if(response.statusCode==200){
    
    print(timeurl);
    data=jsonDecode(response.body.toString());
   }
   else{
    print('Somethine Else');
   }
  }
   
   
    }
}