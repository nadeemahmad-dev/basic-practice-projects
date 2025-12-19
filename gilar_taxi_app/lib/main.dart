import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:gilar_taxi_app/firebase_options.dart';
import 'package:gilar_taxi_app/provider/country_provider.dart';
import 'package:gilar_taxi_app/provider/loader_provider.dart';
import 'package:gilar_taxi_app/provider/password_toggle_provider.dart';
import 'package:gilar_taxi_app/screens/login_screen.dart';
import 'package:gilar_taxi_app/screens/mode_select_screen.dart';
import 'package:gilar_taxi_app/screens/phone_verification_screen.dart';
import 'package:gilar_taxi_app/screens/registration_done_screen.dart';
import 'package:provider/provider.dart';
import 'package:device_preview/device_preview.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // 👈 Add this line
  );
  runApp(
    DevicePreview(
      enabled: true, 
      builder: (context) => MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => CountryProvider()),
          ChangeNotifierProvider(create: (_) => PasswordVisibilityProvider()),
          ChangeNotifierProvider(create: (_) => LoaderProvider()),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true,
      builder: DevicePreview.appBuilder,
      locale: DevicePreview.locale(context),
      debugShowCheckedModeBanner: false,
      title: 'Gilar Taxi App',
      home: LoginScreen(),
    );
  }
}
