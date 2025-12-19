import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:taxi_app/screens/select_mode_screen.dart';
import 'package:taxi_app/utilized/button.dart';

class SelectCountryScreen extends StatefulWidget {
  const SelectCountryScreen({super.key});

  @override
  State<SelectCountryScreen> createState() => _SelectCountryScreenState();
}

class _SelectCountryScreenState extends State<SelectCountryScreen> {
 bool LbizaSelected = true;
 bool sanotoriniSelected = false;
 bool dubaiSelected = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Image.asset('assets/images/logo.png',height: 40,),
            const SizedBox(height: 10,),
            RichText(text: const TextSpan(
              children: [
                TextSpan(
                  text: 'Be your own',
        
                  style: TextStyle(color: Colors.black,fontSize: 15),
                  
                ),
                TextSpan(
                  
                  text: ' Concierge.',
                  style: TextStyle(color: Color.fromARGB(255, 240, 20, 4),
                  fontSize: 15,
                  fontWeight: FontWeight.bold)
                )
              ]
            )),
            const SizedBox(height: 40,),
            const Text('Select your city', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
            const SizedBox(height: 10,),
            InkWell(
              onTap: (){
                setState(() {
                        LbizaSelected=!LbizaSelected;
                        dubaiSelected=false;
                        sanotoriniSelected=false;
                      });
              },
              child: Container(
                height: 45,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(5)
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(),
                      const Text('Lbiza'),
                     Icon(Icons.check_circle, color: LbizaSelected? Colors.red: Colors.grey,),
                    ],
                  )
                )
              ),
            ),
            const SizedBox(height: 10,),
            InkWell(
              onTap: () {
                setState(() {
                        sanotoriniSelected=!sanotoriniSelected;
                        dubaiSelected=false;
                        LbizaSelected=false;
                      });
              },
              child: Container(
                height: 45,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(5)
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(),
                      const Text('Sanotorini'),
                      Icon(Icons.check_circle, color: sanotoriniSelected? Colors.red: Colors.grey,),
                    ],
                  )
                )
              ),
            ),
            const SizedBox(height: 10,),
            InkWell(
              onTap: () {
                setState(() {
                        dubaiSelected=!dubaiSelected;
                        LbizaSelected=false;
                        sanotoriniSelected=false;
                      });
              },
              child: Container(
                height: 45,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(5)
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(),
                      const Text('Dubai'),
                      Icon(Icons.check_circle, color: dubaiSelected? Colors.red: Colors.grey,),
                    ],
                  )
                )
              ),
            ),
            const SizedBox(height: 90,),
            ButtonStyle1(title: 'Next', bgcolor: Colors.black,txtcolor: Colors.white, callback: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => SelectModeScreen(),));
            }),
           const SizedBox(height: 20,)
          ]
        ),
      ),
    );
  }
}