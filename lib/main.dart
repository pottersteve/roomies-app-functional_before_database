import 'package:flutter/material.dart';
import 'package:roomies/pages/main_todo.dart';


void main() {
  runApp(const Roomies());
}

class Roomies extends StatelessWidget {
  const Roomies({super.key});

  static const bgColor =  Color(0xFFF5F0EA);
  static const darkColor =  Color(0xFF3C434D);
  static const goldColor =  Color(0xFFD4A438);
  static const pinkColor =  Color(0xFF9F7E99);
  static const purpleDefaultDartColor =  Color(0xFF6750A4);
  static const importance0Color =  Color(0xFF787EA9);
  static const importance1Color =  Color(0xFF4C527D);
  static const importance2Color =  Color(0xFF404988);


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FirstPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}