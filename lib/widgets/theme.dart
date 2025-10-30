import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyTheme {
  static ThemeData darkTheme(BuildContext context) => ThemeData(
    brightness: Brightness.light,
    fontFamily: GoogleFonts.poppins().fontFamily,
    primaryColorLight: Colors.white,

    cardColor: const Color.fromARGB(255, 49, 49, 49),
    focusColor: const Color.fromARGB(255, 27, 145, 241),
    primaryColor: const Color.fromARGB(255, 0, 0, 0),
    canvasColor: const Color.fromARGB(255, 66, 66, 66),

    textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
    appBarTheme: AppBarTheme(color: Colors.black, elevation: 0.0),
  );

  static ThemeData lightTheme(BuildContext context) => ThemeData(
    brightness: Brightness.light,
    fontFamily: GoogleFonts.poppins().fontFamily,
    cardColor: const Color.fromARGB(255, 184, 181, 181),

    focusColor: Colors.blue,

    primaryColor: const Color.fromARGB(255, 0, 0, 0),
    canvasColor: const Color.fromARGB(255, 238, 238, 238),

    textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
    appBarTheme: AppBarTheme(
      color: Colors.white,
      elevation: 0.0,
      iconTheme: IconThemeData(color: Colors.black),
    ),
  );

  //Colors

  static Color greenaccent = Colors.greenAccent;
  static Color whitecolor = Colors.white;
  static Color black = Colors.black;
  static Color bluegrey = Colors.blueGrey;
}
