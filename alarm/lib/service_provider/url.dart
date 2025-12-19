

class AppUrl {
 static DateTime today = DateTime.now();
 static  String date="${today.day}-${today.month}-${today.year}";

  static  String timeurl='https://api.aladhan.com/timingsByAddress/'+date.toString() + '?address=Pakistan&method=1';
  
}