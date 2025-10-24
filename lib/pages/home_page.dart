import 'package:flutter/material.dart';
import 'package:flutter_catalouge/widgets/drawer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    int days = 30;
    String name = "Code Pur";

    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text("Catalog App", style: TextStyle(color: Colors.black)),
        ),
      ),
      drawer: MyDrawer(),

      body: Center(child: Text('Welcome to $days days of flutter by $name')),
    );
  }
}
