import 'package:flutter/material.dart';
import 'package:flutter_app/models/constants.dart';
import 'package:flutter_app/ui/screens/home.dart';
import 'package:google_fonts/google_fonts.dart';

class Application extends StatelessWidget {
  const Application({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: Brightness.light,
        iconTheme: IconThemeData(color: UPConstants.dark),
        textTheme: GoogleFonts.nunitoTextTheme(
          ThemeData.light().textTheme.apply(
            bodyColor: Colors.black,
            displayColor: Colors.black,
          ),
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        iconTheme: IconThemeData(color: UPConstants.light),
        textTheme: GoogleFonts.nunitoTextTheme(
          ThemeData.light().textTheme.apply(
            bodyColor: Colors.white,
            displayColor: Colors.white,
          ),
        ),
      ),

      home: Home(),
      themeMode: ThemeMode.system,
    );
  }
}
