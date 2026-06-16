import 'package:flutter/material.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  Widget build(BuildContext context) {
    final profile =
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRAa5feWGju95NLmf97imfDRjqJ1OhbK7DZEg&s";
    return Scaffold(appBar: AppBar(
      title: Text("Menu Screen"),
      backgroundColor: Colors.lime,
    ),
      body: SingleChildScrollView(
        child: Center(child: Column(
          children: [
            ClipOval(
              child: Image.network(
                profile,
                width: 150,
                height: 150,
                fit: BoxFit.cover,
              )),
            Card (
              child: ListTile(
                leading: Icon(Icons.dark_mode),
                title: Text("Change Theme"),
              ),
            ),
              Card (
                child: ListTile(
                  leading: Icon(Icons.language),
                  title: Text("Change Language"),
                ),
              ),
              Card (
                child: ListTile(
                  leading: Icon(Icons.developer_mode),
                  title: Text("Developer"),
                ),
              )
          ],
        ),)
      ));
  }
}
