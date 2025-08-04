import 'package:flutter/material.dart';
import 'package:roomies/main.dart';


class ToDo extends StatefulWidget {
  const ToDo({super.key});

  @override
  State<ToDo> createState() => _ToDoState();
}

class _ToDoState extends State<ToDo> {
  

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: Roomies.bgColor,
      body: SafeArea(child: Column(

      )),
    );
  }
}