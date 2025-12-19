
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taxi_app/screens/login_screen.dart';
import 'package:taxi_app/utilized/button.dart';

class SelectModeScreen extends StatelessWidget {
  const SelectModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: 
        const  Icon(Icons.arrow_back_rounded, color: Colors.white,)),
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: PopupMenuButton(
          icon: const Icon(Icons.more_vert_outlined,color: Colors.white,),
          itemBuilder: (context)=>[
           const PopupMenuItem(child: Text('English')),
           const PopupMenuItem(child: Text('Spanish')),       
          ]),
        )
      ],
      ),
      extendBodyBehindAppBar: true,
      body:Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/car.jpg'), 
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Colors.black.withOpacity(0.4), 
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('assets/images/logo2.png',height: 40,),
                const SizedBox(height: 16),
                const Text(
                  'Welcome to GILAR',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'The best taxi booking app of the century to make your day great',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 32),
                ButtonStyle1(title: 'I\'m a Passenger', callback: ()async{
                  var paref= await SharedPreferences.getInstance();
                  paref.setString('usertype', "passenger");
                  Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                }, txtcolor: Colors.black, bgcolor: Colors.white),
                const SizedBox(height: 16),
                ButtonStyle1(title: 'I\'m a Driver', callback: ()async{
                  var paref= await SharedPreferences.getInstance();
                  paref.setString('usertype', "driver");
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen(),));
                }, txtcolor: Colors.white, bgcolor: Colors.black),
                const SizedBox(height: 20,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}