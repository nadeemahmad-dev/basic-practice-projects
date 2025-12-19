import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:food_app_template/appbar.dart' ;
import 'package:food_app_template/components/categories.dart';
import 'package:food_app_template/components/grid.dart';
import 'package:device_preview/device_preview.dart';
import 'package:food_app_template/provider/isLiked_Provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true, // Set to false for release builds
      builder: (context) => ChangeNotifierProvider(
        create: (_) => LikedItemsProvider(),
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
   const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Our Resturanat App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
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
   final List<Map<String, dynamic>> foodItems = [
    {
      "id": 1,
      "title": "Margherita Pizza",
      "price": 8.99,
      "image": "assets/images/item2.png",
      "rating": 4.5,
      "description":
          "Classic Margherita pizza with a delicious tomato base, fresh mozzarella, and hand-picked basil leaves. Baked to perfection with a crispy crust. A timeless favorite for all ages.",
    },
    {
      "id": 2,
      "title": "Chicken Pasta",
      "price": 7.49,
      "image": "assets/images/item3.webp",
      "rating": 4.8,
      "description":
          "Creamy chicken pasta tossed in a rich Alfredo sauce with tender grilled chicken. Blended with garlic, herbs, and parmesan cheese. Perfectly cooked penne adds a hearty texture.",
    },
    {
      "id": 3,
      "title": "Chicken Biryani",
      "price": 9.25,
      "image": "assets/images/item4.png",
      "rating": 5.0,
      "description":
          "Aromatic basmati rice layered with spicy marinated chicken, herbs, and saffron. Traditional Indian biryani bursting with bold flavors. Served with raita or salad for a complete meal.",
    },
    {
      "id": 4,
      "title": "Samosa",
      "price": 6.75,
      "image": "assets/images/item5.png",
      "rating": 4.2,
      "description":
          "Crispy golden pastry filled with spiced potatoes and peas. Deep-fried to perfection, served hot with mint and tamarind chutney. Ideal as a snack or starter.",
    },
    {
      "id": 5,
      "title": "Chocolate Cake",
      "price": 5.50,
      "image": "assets/images/item6.png",
      "rating": 4.3,
      "description":
          "Rich and moist chocolate cake layered with creamy chocolate ganache. Topped with a swirl of frosting and chocolate shavings. A heavenly dessert for every chocolate lover.",
    },
    {
      "id": 6,
      "title": "Ice Cream Sundae",
      "price": 4.80,
      "image": "assets/images/item7.webp",
      "rating": 4.5,
      "description":
          "Scoops of creamy vanilla and chocolate ice cream topped with chocolate syrup, nuts, and a cherry. Served in a chilled glass for a cool treat on warm days.",
    },
  ];
  List<String> categories = [
    "Pizza",
    "Burger",
    "Pasta",
    "Salad",
    "Dessert",
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:SingleChildScrollView(
        child: Column(
          children: [
            SlideInLeft(
              duration: Duration(milliseconds: 900),
              child: CustomTopBar()),
            SizedBox(height: 30,),
            SeeAll(),
            SizedBox(height: 20,),
            SlideInLeft(
              duration: Duration(milliseconds: 1200),
              child: Categories()),
            SlideInRight(
              duration: Duration(milliseconds: 2000),
              child: Poster()),
            SlideInUp(
              duration: Duration(milliseconds: 1500),
               child: Items(foodItem: foodItems,))
            
            
          ],
        ),
      ) 
      );
  }
}