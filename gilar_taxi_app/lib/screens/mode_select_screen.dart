import 'package:flutter/material.dart';
import 'package:gilar_taxi_app/components/button.dart';
import 'package:gilar_taxi_app/screens/login_screen.dart';
import 'package:gilar_taxi_app/screens/registration_done_screen.dart';
import 'package:gilar_taxi_app/style/style.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/car.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('assets/images/logo2.png',height: 40,),
                const SizedBox(height: 16),
                Text(
                  'Welcome to GILAR',
                  style: AppTextStyles.Title.copyWith(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'The best taxi booking app of the century to make your day great',
                  textAlign: TextAlign.start,
                  style: AppTextStyles.description.copyWith(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 32),
                CustomButton1(
                  title: 'I\'m a Passenger',
                  callback: () {
                    saveRole('passenger');
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) => const LoginScreen()));
                  }, bgColor: Colors.grey,
                ),
                const SizedBox(height: 20),
                CustomButton1(
                  title: 'I\'m a Driver',
                  callback: () {
                    saveRole('driver');
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) => const LoginScreen()));
                  }, border: Colors.white,
                ),
                const SizedBox(height: 40),
              ]
      ),
    )));
  }
}

saveRole(String role) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('user_role', role);
}