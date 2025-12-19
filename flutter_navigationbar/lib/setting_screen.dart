import 'package:flutter/material.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({Key? key}) : super(key: key);

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        title: Text('Setting'),
        centerTitle: true,
      ),
      drawer: Drawer(
          child: ListView(
            children: [
              UserAccountsDrawerHeader(
                accountName: Text("Nadeem Ahmad"),
                accountEmail: Text('nadeemahmadmaitla@gmail.com'),
                currentAccountPicture: InkWell(
                  onTap: (){Navigator.pushNamed(context, 'image');},
                  child: Hero(
                    tag: 'detail',
                    child: CircleAvatar(
                        backgroundImage: AssetImage('assets/images/my.png')),
                  ),
                ),
              ),
              ListTile(
                leading: CircleAvatar(
                  child: Icon(Icons.home),
                ),
                title: Text('Home'),
                onTap: () {Navigator.pushReplacementNamed(context, 'home');},
              ),
              ListTile(
                leading: CircleAvatar(
                  child: Icon(Icons.account_circle),
                ),
                title: Text('Profile'),
                onTap: () {
                  Navigator.pushReplacementNamed(context, 'profile');
                },
              ),
              ListTile(
                leading: CircleAvatar(
                  child: Icon(Icons.inbox),
                ),
                title: Text('Inbox'),
                onTap: () {
                  Navigator.pushReplacementNamed(context, 'inbox');
                },
              ),
              ListTile(
                leading: CircleAvatar(
                  child: Icon(Icons.favorite),
                ),
                title: Text('Favorites'),
                onTap: () {
                  Navigator.pushReplacementNamed(context, 'favorites');
                },
              ),
              ListTile(
                leading: CircleAvatar(
                  child: Icon(Icons.archive_outlined),
                ),
                title: Text('Archive'),
                onTap: () {
                  Navigator.pushReplacementNamed(context, 'archive');
                },
              ),
              ListTile(
                leading: CircleAvatar(
                  child: Icon(Icons.settings),
                ),
                title: Text('Setting'),
                onTap: () {
                  Navigator.pushReplacementNamed(context, 'setting');
                },
              ),
            ],
          )),
    );
  }
}
