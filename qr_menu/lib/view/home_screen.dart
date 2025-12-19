import 'package:flutter/material.dart';
import 'package:qr_menu/utils/colors.dart';
import 'package:qr_menu/utils/component_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Map breakfastdata={
    'menuitem':['Eggs Toast','Eggs','Omelet','Tea','Roast','Juice'],
    'price':['\$20','\$6','\$15','\$18','\$25','\$35'],
    'image':['assets/images/eggtoast.jpeg','assets/images/egg.jpeg','assets/images/omelet.jpeg','assets/images/tea.jpeg','assets/images/roast.png','assets/images/juice.jpeg']
  };
  Map lunchdata={
    'menuitem':['Sandwich','Biryani','Chicken Karahi',],
    'price':['\$60','\$85','\$48',],
    'image':['assets/images/sandwich.png','assets/images/biryani.png','assets/images/chickenkarahi.png',]
  };
  Map Dinnerdata={
    'menuitem':["Chapli Kebab","Chicken Karahi","Aloo Paratha","Samosa","Chana Chaat","Pakoras","Mutton Pulao","Haleem","Achar Gosht","Kunafa",],
    'price':['\$30','\$140','\$45','\$30','\$90','\$77','\$65','\$43','\$95','\$180',],
    'image':['assets/images/chaplikabab.png','assets/images/chicken.jpeg','assets/images/allopartha.jpeg','assets/images/samosa.jpeg','assets/images/chanachat.jpeg','assets/images/pakoras.jpeg','assets/images/muttonpulao.jpeg','assets/images/halim.jpeg','assets/images/achargosht.jpeg','assets/images/kunafa.jpeg',]
  };
  @override
  Widget build(BuildContext context) {
    return  DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        drawer: DrawerWidget(),
        body: SafeArea(
          child: Padding(padding: EdgeInsets.all(0),
          child: Column(
            children: [
              Padding(padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(onTap: (){
                    
                  },
                  child: Icon(Icons.arrow_back_ios_sharp,
                  color: Colors.black,
                  size: 30,),
                  ),
                  Text('Resuterent Name', style: TextStyle(color: AppColors.yellowColor,fontSize: 28,fontStyle: FontStyle.italic),),
                  InkWell(onTap: (){
                  Scaffold.of(context).openDrawer();
                  },
                  child: Icon(Icons.sort_rounded,
                  color: Colors.black,
                  size: 35,),
                  )
                ],
              ),
              ),
              SizedBox(height: 20,),
              Padding(padding: EdgeInsets.all(5),
              child: Text('Food are testy and delicious',
              style: TextStyle(color: AppColors.titleColor,fontWeight: FontWeight.bold, fontSize: 25),),
              ),
              SizedBox(height: 15,),
              TabBar(
                isScrollable: true,
                indicatorColor: Colors.yellow,
                labelColor: AppColors.yellowColor,
                unselectedLabelColor: AppColors.titleColor,
               
                tabs: [
                TabsWidget(title: 'BreakFast', img: 'assets/images/breakfast.png'),
                TabsWidget(title: 'Lunch', img: 'assets/images/lunch.png'),
                TabsWidget(title: 'Dinner',img:'assets/images/dinner.png'),
                TabsWidget(title: 'Salad', img: 'assets/images/salad.png',),
                
                ],
              ),
              Flexible(
                flex: 1,
                child: TabBarView(
                children: [
                CustomView(title: 'Breakfast', data: breakfastdata,),
                CustomView(title: 'Lunch',data: lunchdata,),
                CustomView(title: 'Dinner', data: Dinnerdata,),
                CustomView(title: 'Salad', data: breakfastdata,),
                
              ],))
            ],
          ),
          ),
        ),
      ),
    );
  }
}