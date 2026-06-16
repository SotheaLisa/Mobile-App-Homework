import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'home_screen.dart';

class DetailScreen extends StatelessWidget {
  //const DetailScreen({super.key});
  Food item;
  DetailScreen(this.item, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Screen"),
      ),
      body: ListView(
          children: [
            Image.network(item.image, width: double.maxFinite, fit: BoxFit.cover),
            Card(
              child: ListTile(
                leading: FaIcon(FontAwesomeIcons.burger),
                title: Text(item.title),
              )
            ),
            Card(
              child: ListTile(
                leading: FaIcon(FontAwesomeIcons.dollarSign),
                title: Text("USD ${item.price}"),
              )
            )
          ],
        ),
    );
  }
}
