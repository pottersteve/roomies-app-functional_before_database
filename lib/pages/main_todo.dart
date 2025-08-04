import 'package:flutter/material.dart';
import 'package:roomies/main.dart';
import 'package:roomies/pages/settings.dart';
import 'package:roomies/pages/money.dart';
import 'package:roomies/pages/calendar.dart';
import 'package:roomies/pages/grocery.dart';
import 'package:roomies/pages/todo.dart';



class FirstPage extends StatefulWidget {
   const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}


class _FirstPageState extends State<FirstPage> {
  int _selectedIndex = 3;

  void _navigateBottomBar(int index){
    setState(() {
      _selectedIndex = index;
    });
  }
  final List _pages = [
    Settings(),
    Recipes(),
    ToDo(),
    Calendar(),
    Grocery()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Roomies.bgColor,
      
      body: _pages[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Roomies.bgColor,
        unselectedItemColor: Roomies.darkColor,
        selectedItemColor: Roomies.goldColor,
        
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _navigateBottomBar,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assessment),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.event),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: '',
          ),
        ]
        
      ),
    );
  }
}