import 'package:flutter/material.dart';
import 'package:flutter_catalouge/widgets/theme.dart';
import 'package:velocity_x/velocity_x.dart';

class MyCart extends StatelessWidget {
  const MyCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.cardColor,
      appBar: AppBar(
        title: "Cart".text.color(context.primaryColor).make().centered(),
        backgroundColor: Colors.transparent,
        foregroundColor: context.primaryColor,
      ),
    );
  }
}
