import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'counter_logic.dart';
import 'second_screen.dart';
import 'theme_logic.dart';

class First_Screen extends StatelessWidget {
  const First_Screen({super.key});

  Future hi(String name) async{
    debugPrint("Hi $name");
  }

  Future<int> add(int a, int b){
    return Future.value(a + b);
  }

  void hello(String name){
    debugPrint("Hell $name");
  }

  int sum(int a, int b){
    return a + b;
  }


  @override
  Widget build(BuildContext context) {

    hi("Sok");
    hello("Sao");

    add(10, 20).then((value){
      debugPrint("value = $value");  
    });
    int s = sum(10, 20);
    debugPrint("s = $s");


    final counter = context.watch<CounterLogic>().counter;
    final dark = context.watch<ThemeLogic>().dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("First Screen"),
        backgroundColor:
            Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            onPressed: () {
              context.read<ThemeLogic>().toggleTheme();
            },
            icon: Icon(
              dark ? Icons.dark_mode : Icons.light_mode,
            ),
          ),
          IconButton(
            onPressed: () {
              context.read<CounterLogic>().increment();
            },
            icon: const Icon(Icons.add),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) =>
                      const Second_Screen(),
                ),
              );
            },
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: Center(
        child: Text(
          "Flutter State Management is Awesome! Counter that can be incremented",
          style: TextStyle(
            fontSize: 20 + counter.toDouble(),
          ),
        ),
      ),
    );
  }
}