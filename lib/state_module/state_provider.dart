import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'counter_logic.dart'; // Add this import for CounterLogic
import 'state_app.dart'; // Add this import for State_App
import 'theme_logic.dart'; // Add this import for ThemeLogic

Widget StateProvider(){
  return MultiProvider(
    providers: [ChangeNotifierProvider(create: (context) => CounterLogic()),
      ChangeNotifierProvider(create: (context) => ThemeLogic()),
    ],
    child: State_App(),
  );
}