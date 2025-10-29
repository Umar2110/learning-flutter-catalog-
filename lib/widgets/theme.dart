import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyTheme {
  static ThemeData lightTheme(BuildContext context) => ThemeData(
    primarySwatch: Colors.deepPurple,
    fontFamily: GoogleFonts.poppins().fontFamily,

    textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
    appBarTheme: AppBarTheme(
      color: Colors.white,
      elevation: 0.0,
      iconTheme: IconThemeData(color: Colors.black),
    ),
  );

  static ThemeData darkTheme(BuildContext context) =>
      ThemeData(brightness: Brightness.dark);

  //Colors

  static Color creamColor = Color.fromARGB(252, 74, 60, 60);
  static Color darkBluish = Color.fromARGB(255, 3, 11, 88);
  static Color grey = Color.fromARGB(255, 243, 243, 239);
  static Color darkgrey = Color.fromARGB(255, 122, 122, 117);
}
