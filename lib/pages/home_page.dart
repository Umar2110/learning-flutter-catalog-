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

      body: Center(
        child: Container(
          constraints: BoxConstraints(
            minHeight: 20,
            minWidth: 40,
            maxHeight: 60,
            maxWidth: 80,
          ),
          // height: 200,
          // width: 200,
          color: Colors.green,
          child: Container(height: 100, width: 90),
        ),
      ),
    );
  }
}
