import 'package:flutter/material.dart';
import 'package:flutter_catalouge/pages/home_page.dart';
import 'package:flutter_catalouge/pages/login_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // double pi = 3.14;
    // bool isMale = true;
    // num temprature = 30.5;

    // var user = "Umar";
    // var roll = "678";
    // const circle = 50;
    // final radius = circle / 2;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: HomePage(), //define home as / in below
      themeMode: ThemeMode.light,
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      darkTheme: ThemeData(brightness: Brightness.dark),

      initialRoute: "home",

      routes: {
        '/': (context) => LoginPage(),
        'home': (context) => HomePage(),
        'login': (context) => LoginPage(),
      },
    );
  }
}
