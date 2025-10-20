import 'package:flutter/material.dart';
import 'package:flutter_catalouge/home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // double pi = 3.14;
    // bool isMale = true;
    // num temprature = 30.5;

    // var user = "Umar";
    // var roll = "678";
    // const circle = 50;
    // final radius = circle / 2;

    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}
