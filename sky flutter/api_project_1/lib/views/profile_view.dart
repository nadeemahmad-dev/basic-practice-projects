import 'package:api_project_1/model/user.dart';
import 'package:flutter/material.dart';

class ProfileView extends StatefulWidget {
    final UserModel model;
    ProfileView({super.key, required this.model});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
      ),
      body: Column(
        children: [
          Text(
            "Name: ${widget.model.user!.name.toString()}",
            style: TextStyle(fontSize: 40),
          ),
          Text(
            "Email: ${widget.model.user!.email.toString()}",
            style: TextStyle(fontSize: 40),
          ),
        ],
      ),
    );
  }
}