import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});



  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


  @override
  Widget build(BuildContext context) {
  var arrName=['Nadeem','Anees','Adeel','Faraz','Awais','Majeed','Yousif','Naeem','Asif','Zohaib'];
  var arrMsg=['Hy','Okk','Theak hai','Kb','Ajj','hmm','nahi to','kal','message has been deleted','ok','hmm'];
  var arrTime=['10:56 pm','12:03 am','09;38 pm','07:39 pm','08:23 am','05:34 pm','06:09 pm','06:40 pm','09:23 pm','11:17 pm','10:29 pm'];

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Row(
          children: [
                Text('Watsapp',style: TextStyle(fontSize: 30,fontWeight: FontWeight.w700),),
                Padding(
                  padding: const EdgeInsets.only(left: 100.0, right: 20.0),
                  child: Icon(Icons.nightlight_round,size: 30),
                ),
               Padding(
                 padding: const EdgeInsets.only(right: 10.0),
                 child: Icon(Icons.search, size: 40,),
               ),
            Icon(Icons.menu_outlined,size: 40,)

              ],
            ),
        ),
      body: ListView.separated(itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(
              backgroundImage: AssetImage('assets/images/d.jpg') ,

             ),
          trailing: Text(arrTime[index],style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
          title: Text(arrName[index],style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
          subtitle: Text(arrMsg[index],style: TextStyle(fontWeight: FontWeight.w500),),
        );
      },
      itemCount: arrName.length,
        separatorBuilder: (context, index){
        return Divider(height: 10, thickness: 2,);
        }

        ,
      )

    );
  }
}
