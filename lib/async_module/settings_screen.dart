import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dark_logic.dart';
import 'gridstyle_logic.dart';

class SettingScreen extends StatefulWidget{
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  Widget build(BuildContext context) {
    final pic = 
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ4iXLchGdKahSkwezKxe7ZNm2cKCWjIjzf2Q&s";

    bool dark = context.watch<DarkLogic>().dark;
    bool isGridStyle = context.watch<GridStyleLogic>().isGridStyle;

    return Scaffold(
      appBar: AppBar(title: Text("Settings"),),
      body: ListView(
        padding: EdgeInsets.all(8.0),
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0), 
            child: CircleAvatar(radius: 100, backgroundImage: NetworkImage(pic),),
            ),
            Divider(),
            Card(
              child: ListTile(
                leading: Icon(Icons.lightbulb),
                title: Text("Switch to ${dark ? "Dark" : "Light"} Mode"),
                trailing: Icon(dark ? Icons.dark_mode : Icons.light_mode),
                onTap: (){
                  context.read<DarkLogic>().toggleDark();
                },     
              ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.style),
                  title: Text("Switch to ${isGridStyle ? "Grid" : "List"} Style"),
                  trailing: Icon(isGridStyle ? Icons.grid_view : Icons.list),
                  onTap: (){
                    context.read<GridStyleLogic>().toggleStyle();
                  },
                ),
              ),
        ],
      ),
    );
  }
}