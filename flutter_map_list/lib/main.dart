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
      title: 'Map list',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),

      ),
      home: const MyHomePage(title: 'Map List'),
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
  var arrData=[
    {
      'name':'Nadeem',
      'mob': '03087636617',
      'unread' :'2'
    },
    {
      'name':'Hamza',
      'mob': '03043460758',
      'unread' :''
    },
    {
      'name':'Sohail',
      'mob': '030876902345',
      'unread' :'5'
    },
    {
      'name':'Zohaib',
      'mob': '03091278235',
      'unread' :'7'
    },
    {
      'name':'Faraz',
      'mob': '03009812784',
      'unread' :'4'
    },
    {
      'name':'Adeel',
      'mob': '0308409123',
      'unread' :'6'
    },
    {
      'name':'Anees',
      'mob': '03004598213',
      'unread' :'8'
    },
    {
      'name':'Yousaf',
      'mob': '03083762148',
      'unread' :'5'
    },
    {
      'name':'Irfan',
      'mob': '03042198020',
      'unread' :'3'
    },
    {
      'name':'Waseem',
      'mob': '03087732909',
      'unread' :'2'
    },
    {
      'name':'Faheem',
      'mob': '03007634909',
      'unread' :'9'
    },
    {
      'name':'Naeem',
      'mob': '03033232957',
      'unread' :'1'
    },

  ];
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: ListView(
        children:arrData.map((value) {
          return ListTile(
            leading: Icon(Icons.account_circle),
            title: Text('${value['name']}'),
            subtitle: Text('${value['mob']}'),
            trailing: CircleAvatar( radius:15 ,backgroundColor: Colors.green ,child: Text('${value['unread']}'))

          );
        }).toList(),
        itemExtent: 80,



      )
    );
  }
}
