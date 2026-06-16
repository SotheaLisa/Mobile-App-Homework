import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application/state_module/first_screen.dart';
import 'theme_logic.dart';
import 'counter_logic.dart';

class State_App extends StatelessWidget {
  const State_App({super.key});

  @override
  Widget build(BuildContext context) {
    bool dark = context.watch<ThemeLogic>().dark;
    double size = context.watch<CounterLogic>().counter.toDouble();

    return MaterialApp(
      // home: First_Screen(),
      // themeMode: ThemeMode.dark,
      // theme: ThemeData(
      //   brightness: Brightness.light,
      //   colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)
      // ),
      // darkTheme: ThemeData(
      //   brightness: Brightness.dark,
      //   colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      // ),
      home: First_Screen(),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        textTheme: TextTheme(
          bodyMedium: TextStyle(fontSize: 15.0 + size),
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        textTheme: TextTheme(
          bodyMedium: TextStyle(fontSize: 15.0 + size),
        ),
      ),
    );
  }
}