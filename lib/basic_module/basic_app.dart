import 'package:flutter/material.dart';
// import 'package:flutter_application/basic_module/testFood.dart';
import 'package:flutter_application/basic_module/login_screen.dart';

//import 'main_screen.dart';

class BasicApp extends StatelessWidget {
  const BasicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginScreen(),
    );
  }
}