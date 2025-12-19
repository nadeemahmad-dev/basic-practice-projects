import 'package:flutter/material.dart';
import 'package:multiprovider_state/provider/themeProvider.dart';
import 'package:provider/provider.dart';

class DarkTheme extends StatefulWidget {
  const DarkTheme({super.key});

  @override
  State<DarkTheme> createState() => _DarkThemeState();
}

class _DarkThemeState extends State<DarkTheme> {
  @override
  Widget build(BuildContext context) {
    final themeChanger=Provider.of<ThemeChanger>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Theme'),
        centerTitle: true,
      ),
      body: Column(children: [
        RadioListTile(
          title: Text('Light Mode'),
          value: ThemeMode.light, groupValue: themeChanger.themeMode, onChanged: themeChanger.setTheme
        ),
        RadioListTile(
          title: Text('Dark Mode'),
          value: ThemeMode.dark, groupValue: themeChanger.themeMode, onChanged: themeChanger.setTheme
        ),
        RadioListTile(
          title: Text('System Mode'),
          value: ThemeMode.system, groupValue: themeChanger.themeMode, onChanged: themeChanger.setTheme
        ),
        Icon(Icons.favorite),
       

      ]),
    );
  }
}