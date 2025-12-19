import 'package:flutter/material.dart';
import 'package:project_1/utils/buttons.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class MyPublisher extends StatefulWidget {
  const MyPublisher({super.key});

  @override
  State<MyPublisher> createState() => _MyPublisherState();
}

class _MyPublisherState extends State<MyPublisher> {
  var search =TextEditingController();
  bool allpublisher= false;
  bool newsnation= false;
  bool timeofindia= false;
  bool indiatv= false;
  bool bolnews=false;
  bool geonews=false;
  bool ajjtv=false;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: MYColors.bgColor,
      appBar: AppBar(
        title: const Text('My Publisher',style: AppTextStyles.heading2,),
        centerTitle: true,
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios_new)),
        
        ),
      body: Padding(
        padding: const EdgeInsets.only(top:10, left: 10, right: 10,bottom: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: search,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                ),
                hintText: 'Search',
                hintStyle: const TextStyle(fontSize: 12),
                prefixIcon: const Icon(Icons.search, size: 18,),
                suffixIcon: const Icon(Icons.cancel, size: 18,)
              ),
            ),
          const Padding(
             padding:  EdgeInsets.only(top: 10.0),
             child:   Divider(thickness: 0.5,),
           ),
            const SizedBox(height: 0,),
            const Padding(
              padding: EdgeInsets.only(left: 15.0),
              child: Text('Customize news accross all categories',style: AppTextStyles.body,),
            ),
            const SizedBox(height: 10,),
              InkWell(
                onTap: (){
                  setState(() {
                    allpublisher=!allpublisher;
                  });
                },
                child: ListTile(
                leading: const CircleAvatar(
                  radius: 25,
                  backgroundColor: Color.fromARGB(255, 234, 230, 230),
                  
                  child: Icon(Icons.window_rounded)
                ),
                title: const Text('All Publishers',style: AppTextStyles.heading3,),
                trailing: allpublisher? const Icon(Icons.check_circle_outline_rounded,color: MYColors.buttonColor,):const Icon(Icons.check_circle_outline_rounded,),
                            ),),
              const SizedBox(height: 10,
              child: Divider(thickness: 0.3,),),  
              InkWell(
                onTap: (){
                  setState(() {
                    newsnation=!newsnation;
                  });
                },
                child: ListTile(
                leading: const CircleAvatar(
                  radius: 25,
                  backgroundColor:  Color.fromARGB(255, 221, 17, 13),
                  
                  child: Text('NEWS\nNATION',style: TextStyle(fontSize: 10,color: Colors.white,fontWeight: FontWeight.bold),textAlign: TextAlign.center,)
                ),
                title: const Text('News Nation',style: AppTextStyles.heading3,),
                trailing: newsnation? const Icon(Icons.check_circle_outline_rounded,color: MYColors.buttonColor,):const Icon(Icons.check_circle_outline_rounded,),
                            ),
              ),  
              const SizedBox(height: 10,
              child: Divider(thickness: 0.3,),),           
              InkWell(
                onTap: (){
                  setState(() {
                    timeofindia=!timeofindia;
                  });
                },
                child: ListTile(
                leading: const CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.red,
                  
                  child: const Text('TOI',style: TextStyle(fontSize: 15,color: Colors.white,fontWeight: FontWeight.bold),textAlign: TextAlign.center,)
                ),
                title: const Text('Times Of India',style: AppTextStyles.heading3,),
                trailing: timeofindia? const Icon(Icons.check_circle_outline_rounded,color: MYColors.buttonColor,):const Icon(Icons.check_circle_outline_rounded,),
                            ),),           
              const SizedBox(height: 10,
              child: Divider(thickness: 0.3,),),  
              InkWell(
                onTap: (){
                  setState(() {
                    indiatv=!indiatv;
                  });
                },
                child: ListTile(
                leading: const CircleAvatar(
                  radius: 25,
                  backgroundColor: Color.fromARGB(255, 234, 230, 230),
                  
                  child: Text('IND TV',style: TextStyle(fontSize: 12,color: Colors.black,fontWeight: FontWeight.bold),textAlign: TextAlign.center,)
                ),
                title: const Text('India TV',style: AppTextStyles.heading3,),
                trailing: indiatv? const Icon(Icons.check_circle_outline_rounded,color: MYColors.buttonColor,):const Icon(Icons.check_circle_outline_rounded,),
                            ),),           
              const SizedBox(height: 10,
              child: Divider(thickness: 0.3,),),  
              InkWell(
                onTap: (){
                  setState(() {
                    bolnews=!bolnews;
                  });
                },
                child: ListTile(
                leading:  const CircleAvatar(
                  radius: 25,
                  backgroundImage: AssetImage('assets/images/bolnews.png')
                  
                ),
                title: const Text('Bol News',style: AppTextStyles.heading3,),
                trailing:Icon(Icons.check_circle_outline_rounded,color: bolnews? MYColors.buttonColor:Colors.grey),
                            ),),           
              const SizedBox(height: 10,
              child: Divider(thickness: 0.3,),),  
              InkWell(
                onTap: (){
                  setState(() {
                    geonews=!geonews;
                  });
                },
                child: ListTile(
                leading:  CircleAvatar(
                  radius: 25,
                  child: Image.asset('assets/images/geonews.png',fit: BoxFit.fill,)
                ),
                title: const Text('Geo News',style: AppTextStyles.heading3,),
                trailing: geonews? const Icon(Icons.check_circle_outline_rounded,color: MYColors.buttonColor,):const Icon(Icons.check_circle_outline_rounded,),
                            ),),    
              const SizedBox(height: 10,
              child: Divider(thickness: 0.3,),),       
              InkWell(
                onTap: (){
                  setState(() {
                    ajjtv=!ajjtv;
                  });
                },
                child: ListTile(
                leading: const CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.amber,
                  
                  child: Text('AJJ TV',style: TextStyle(fontSize: 12,color: Colors.black,fontWeight: FontWeight.bold),textAlign: TextAlign.center,)
                ),
                title: const Text('Ajj TV',style: AppTextStyles.heading3,),
                trailing: ajjtv? const Icon(Icons.check_circle_outline_rounded,color: MYColors.buttonColor,):const Icon(Icons.check_circle_outline_rounded,),
                            ),) ,                                
              const SizedBox(height: 0,
              child: Divider(thickness: 0.3,),),  
            
          ],
        ),
      ),
    );
  }
}