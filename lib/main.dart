import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:learn_music/controller/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light().copyWith(
        appBarTheme: AppBarTheme(
          titleTextStyle: GoogleFonts.signika(fontSize: 18, color: Colors.black),
          iconTheme: IconThemeData(color: Colors.black),
        )
      ),
      // darkTheme: ThemeData.dark(), // Se mets en noir si le thème de mon smartphone est en mode sombre
      home: Home(),
    );
  }
}