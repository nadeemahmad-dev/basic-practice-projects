import 'package:flutter/material.dart';

class WatsappTabs extends StatefulWidget {
  const WatsappTabs({super.key});

  @override
  State<WatsappTabs> createState() => _WatsappTabsState();
}

class _WatsappTabsState extends State<WatsappTabs> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(length: 4, child: Scaffold(appBar: AppBar(
      title: const Text('Watsapp'),
      backgroundColor: Colors.teal,
      actions: [
        
       const Icon(Icons.search),
       const SizedBox(width: 10,),
       PopupMenuButton(
        icon: const Icon(Icons.more_horiz_outlined),
        itemBuilder: (context)=>[
         const PopupMenuItem(child: Text('New Contact')),
         const PopupMenuItem(child: Text('New Group')),
         const PopupMenuItem(child: Text('Setting')),
         const PopupMenuItem(child: Text('Logout')),

        ])

      ],
      bottom: const TabBar(tabs: [
        Tab(
          child :Icon(Icons.camera_alt)
        ),
        Tab(
          child: Text('Chat'),
        ),
        Tab(
          child: Text('Status'),
        ),
        Tab(
          child: Text('Calls'),
        ),
        
       
      ]),
    ),
    body:  TabBarView(children: [
      const Text('Camera'),
      ListView.builder(itemBuilder: (context, index){
        return const Card(
            child: ListTile(
              leading:  CircleAvatar(backgroundImage: NetworkImage('https://images.pexels.com/photos/1080243/pexels-photo-1080243.png?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2'),),
              title: Text('LifeLine'),
              subtitle: Text('Love You'),
              trailing: Text('12:38'),
            ),
          );
      },
      itemCount: 10,),
       ListView.builder(itemBuilder: (context, index){
        return  Card(
            child: ListTile(
              leading:  Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border:Border.all(
                    color: Colors.green,
                    width: 3
                  )
                ),
                child: CircleAvatar(backgroundImage: NetworkImage('https://images.pexels.com/photos/1080243/pexels-photo-1080243.png?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2'),)),
              title: Text('LifeLine'),
              subtitle: Text('12:30 pm'),
              
            ),
          );
      },
      itemCount: 10,),
      ListView.builder(
        itemCount: 30,
        itemBuilder: (context, index){
        return  Card(
            child: ListTile(
              leading: const CircleAvatar(backgroundImage: NetworkImage('https://images.pexels.com/photos/2304113/pexels-photo-2304113.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2'),),
              title: const Text('Ahmad'),
              subtitle: Text(index%2==0 ?'You Missed Audio Call': 'You Missed Video Call'),
              trailing: Icon( index%2==0 ? Icons.phone_enabled_outlined : Icons.video_call_rounded)
            ),
          );
      },
      
      ),
    ]),
    
    )
    );
  }
}