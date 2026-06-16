import 'package:flutter/material.dart';
import 'package:flutter_application/basic_module/home_screen.dart';


class MyMenu extends StatelessWidget {
  const MyMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
      return _buildListView();
  }

  Widget _buildListView() {
    return SizedBox(
      height: 300,
      child: GridView.builder(
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: westernFoods.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 2/3,
        ),
      itemBuilder: (context, index) {
      Food item = westernFoods[index];
      return Card(
        child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    item.image,
                    width: double.maxFinite,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(item.title),
              ),
            ]         
          ),
      );
    },
    ),
    );
  }
}