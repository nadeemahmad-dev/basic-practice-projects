import 'package:e_commerce_template/pages/cart.dart';
import 'package:e_commerce_template/pages/home.dart';
import 'package:e_commerce_template/pages/profile.dart';
import 'package:flashy_tab_bar2/flashy_tab_bar2.dart';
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
      title: 'E-commerce',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 141, 180, 67)),
      ),
      home: const MyHomePage(title: 'E-commerce App'),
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
  late PageController _pageController;
  int _selectedPage=0;
  List<Widget> pages=[
    HomePage(),
    CartPage(),
    ProfilePage()
  ];
  _onTappedItem(int index){
    
    setState(() {
      _selectedPage=index;
      _pageController.jumpToPage(index);
    });

  }
  @override
  void initState() {
    super.initState();
    _pageController=PageController(initialPage: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) => setState(() {
          _onTappedItem(index);
        }),
        children: [
          ...pages
        ],
      ),
      bottomNavigationBar: FlashyTabBar(
        selectedIndex: _selectedPage,
        onItemSelected: (index) => _onTappedItem(index),
        showElevation: true,
        items: [
          FlashyTabBarItem(icon: Icon(Icons.home), title: Text('Home')),
          FlashyTabBarItem(icon: Icon(Icons.shopping_bag_outlined), title: Text('Cart')),
          FlashyTabBarItem(icon: Icon(Icons.account_circle_outlined), title: Text('Profile')),
        ],
      ),
    );
  }
}
