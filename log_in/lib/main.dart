import 'package:animate_do/animate_do.dart';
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
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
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
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
      	child: Column(
      	  children: <Widget>[
      	    Container(
      	      height: 400,
      	      decoration: BoxDecoration(
      	        image: DecorationImage(
      	          image: AssetImage('assets/images/background.png'),
      	          fit: BoxFit.fill
      	        )
      	      ),
      	      child: Stack(
      	        children: <Widget>[
      	          Positioned(
      	            left: 30,
      	            width: 80,
      	            height: 200,
      	            child: FadeInUp(duration: Duration(seconds: 1), child: Container(
      	              decoration: BoxDecoration(
      	                image: DecorationImage(
      	                  image: AssetImage('assets/images/light-1.png')
      	                )
      	              ),
      	            )),
      	          ),
      	          Positioned(
      	            left: 140,
      	            width: 80,
      	            height: 150,
      	            child: FadeInUp(duration: Duration(milliseconds: 1200), child: Container(
      	              decoration: BoxDecoration(
      	                image: DecorationImage(
      	                  image: AssetImage('assets/images/light-2.png')
      	                )
      	              ),
      	            )),
      	          ),
      	          Positioned(
      	            right: 40,
      	            top: 40,
      	            width: 80,
      	            height: 150,
      	            child: FadeInUp(duration: Duration(milliseconds: 1300), child: Container(
      	              decoration: BoxDecoration(
      	                image: DecorationImage(
      	                  image: AssetImage('assets/images/clock.png')
      	                )
      	              ),
      	            )),
      	          ),
      	          Positioned(
      	            child: FadeInUp(duration: Duration(milliseconds: 1600), child: Container(
      	              margin: EdgeInsets.only(top: 50),
      	              child: Center(
      	                child: Text("Login", style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),),
      	              ),
      	            )),
      	          )
      	        ],
      	      ),
      	    ),
      	    Padding(
      	      padding: EdgeInsets.all(30.0),
      	      child: Column(
      	        children: <Widget>[
      	          FadeInUp(duration: Duration(milliseconds: 1800), child: Container(
      	            padding: EdgeInsets.all(5),
      	            decoration: BoxDecoration(
      	              color: Colors.white,
      	              borderRadius: BorderRadius.circular(10),
      	                        border: Border.all(color: Color.fromRGBO(143, 148, 251, 1)),
      	              boxShadow: [
      	                BoxShadow(
      	                  color: Color.fromRGBO(143, 148, 251, .2),
      	                  blurRadius: 20.0,
      	                  offset: Offset(0, 10)
      	                )
      	              ]
      	            ),
      	            child: Column(
      	              children: <Widget>[
      	                Container(
      	                  padding: EdgeInsets.all(8.0),
      	                  decoration: BoxDecoration(
      	                    border: Border(bottom: BorderSide(color:  Color.fromRGBO(143, 148, 251, 1)))
      	                  ),
      	                  child: TextField(
      	                    decoration: InputDecoration(
      	                      border: InputBorder.none,
      	                      hintText: "Email or Phone number",
      	                      hintStyle: TextStyle(color: Colors.grey[700])
      	                    ),
      	                  ),
      	                ),
      	                Container(
      	                  padding: EdgeInsets.all(8.0),
      	                  child: TextField(
      	                              obscureText: true,
      	                    decoration: InputDecoration(
      	                      border: InputBorder.none,
      	                      hintText: "Password",
      	                      hintStyle: TextStyle(color: Colors.grey[700])
      	                    ),
      	                  ),
      	                )
      	              ],
      	            ),
      	          )),
      	          SizedBox(height: 30,),
      	          FadeInUp(duration: Duration(milliseconds: 1900), child: Container(
      	            height: 50,
      	            decoration: BoxDecoration(
      	              borderRadius: BorderRadius.circular(10),
      	              gradient: LinearGradient(
      	                colors: [
      	                  Color.fromRGBO(143, 148, 251, 1),
      	                  Color.fromRGBO(143, 148, 251, .6),
      	                ]
      	              )
      	            ),
      	            child: Center(
      	              child: Text("Login", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
      	            ),
      	          )),
      	          SizedBox(height: 70,),
      	          FadeInUp(duration: Duration(milliseconds: 2000), child: Text("Forgot Password?", style: TextStyle(color: Color.fromRGBO(143, 148, 251, 1)),)),
      	        ],
      	      ),
      	    )
      	  ],
      	),
      )
    );
  }
}
