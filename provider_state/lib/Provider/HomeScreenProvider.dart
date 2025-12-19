import 'package:flutter/foundation.dart';
class CountProvider with ChangeNotifier{
  var count;
  int get _count => count;
  void setCount (){
  count= DateTime.now().hour.toString()+':'+DateTime.now().minute.toString()+':'+DateTime.now().second.toString();
    notifyListeners();
  }
}