import 'dart:convert';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:adhan_app/url.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;
import 'package:slide_digital_clock/slide_digital_clock.dart';
import 'package:country_picker/country_picker.dart';
import 'package:timezone/browser.dart'as tz;
class MyHomePage extends StatefulWidget{
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> scheduleAlarmNotification(DateTime alarmTime) async {
  const AndroidNotificationDetails androidPlatformChannelSpecifics =
      AndroidNotificationDetails(
    'alarm_channel_id',
    'Alarm Channel',
  
    importance: Importance.high,
    priority: Priority.high,
  );
  const NotificationDetails platformChannelSpecifics =
      NotificationDetails(android: androidPlatformChannelSpecifics);

  await flutterLocalNotificationsPlugin.zonedSchedule(
    0, // Notification ID
    'Alarm',
    'Wake up!', // Notification content
    platformChannelSpecifics,
    uiLocalNotificationDateInterpretation:
        UILocalNotificationDateInterpretation.absoluteTime,
    androidAllowWhileIdle: true,
  );
}
Future<void> setAlarmUsingAPITime() async {
  try {
    final apiTime = AppUrl.data['data']['timings']['Fajr'];
    await scheduleAlarmNotification(tz.TZDateTime(apiTime));
  } catch (e) {
    print('Failed to set alarm: $e');
  }
}






  @override
  Widget build(BuildContext context) {

    var address='Pakistan';
   return  Scaffold (
    backgroundColor: Colors.teal,
    body: Column(children: [
      
      Padding(
        padding: const EdgeInsets.only(top: 130,bottom: 50),
        child: Container(
          height: 50,
          width: 170,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.3),
            border: Border.all(),
            borderRadius: BorderRadius.circular(40)
          ),
      
          child:Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: (){
              showCountryPicker(
              context: context,
              showPhoneCode: false,
              onSelect: (Country country) {
                
                setState(() {
                  AppUrl.adds=country.name.toString();
                });
                
              },
              countryListTheme: CountryListThemeData(
                // Optional. Sets the border radius for the bottomsheet.
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40.0),
                  topRight: Radius.circular(40.0),
                ),
                inputDecoration: InputDecoration(
                  labelText: 'Search',
                  hintText: 'Start typing to search',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                  ),
                ),),
                );

                },
                child: Icon(Icons.location_on_rounded,
                color: Colors.white,
                size:32
                ),
              ),
              SizedBox(width: 10,),
               (AppUrl.adds=='')?Text('Pakistan',style:
                
                 TextStyle(fontWeight: FontWeight.w500,
                 color: Colors.white,
                 fontSize: 18
                 )):Text('${AppUrl.adds}',style:
                
                 TextStyle(fontWeight: FontWeight.w500,
                 color: Colors.white,
                 fontSize: 18
                 ),),
              
            ],
          )
        ),
      ),
      Expanded(
        flex: 1,
        child: Container(
          width: double.infinity,
          
          decoration:const BoxDecoration(
            color:Colors.white,
            borderRadius: BorderRadius.only
            
            (topLeft: Radius.circular(50),
            topRight: Radius.circular(50)
            )
          ),
      
         child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
           children: [
           const SizedBox(height: 10,),
             DigitalClock(
              
              is24HourTimeFormat: false,
              areaDecoration:const BoxDecoration(
                color: Colors.transparent
              ),
              
             digitAnimationStyle:Curves.easeInToLinear,
             
              secondDigitTextStyle:const TextStyle(fontSize: 20,color: Colors.blueGrey),
              hourMinuteDigitTextStyle:const TextStyle(fontSize: 50,color: Colors.blueGrey,fontWeight: FontWeight.bold),
      
             ),
             SizedBox(height: 40,),
              FutureBuilder(
                future: AppUrl.getApi(),
                builder: ((context, snapshot) {
                if(snapshot.connectionState==ConnectionState.waiting){
                  return Center(
                    child: Text('Loading...',style: TextStyle(fontSize: 30,color: Colors.blue),),
                  );
                }
                else{
                  return Column(
                    children: [
              ReuseableTile(title: 'Fajr', value: '${AppUrl.data['data']['timings']['Fajr']}',icon: Icon(Icons.sunny),), 
              ReuseableTile(title: 'Dhuhr', value: '${AppUrl.data['data']['timings']['Dhuhr']}',icon: Icon(Icons.abc_outlined),), 
              ReuseableTile(title: 'Asar', value: '${AppUrl.data['data']['timings']['Asr']}',icon: Icon(Icons.sunny),), 
              ReuseableTile(title: 'Mughrib', value: '${AppUrl.data['data']['timings']['Maghrib']}',icon: Icon(Icons.abc_rounded),), 
              ReuseableTile(title: 'Ishaa', value: '${AppUrl.data['data']['timings']['Isha']}',icon: Icon(Icons.nightlight),), 
                    ],
              
          
                  );
                }
              }))
            ],
           ),
         
          ),
      ),  
      ],
     ),
   );
  }
}

class ReuseableTile extends StatelessWidget {
  String title ,value;
  Icon icon;
  ReuseableTile({Key? key, required this.title,required this.value,required this.icon}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
ListTile(leading: icon,
        title: Text(title,style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.blueGrey),),
        trailing: Text(value,style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.blueGrey),),
        ),
        const Divider(thickness: 3,)
      ],
    );
        
  }
}
