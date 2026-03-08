import 'package:flutter/material.dart';
import '../pages/home.dart';
import '../pages/create.dart';
import '../pages/read.dart';
import '../pages/delete.dart';

class BottomNav extends StatelessWidget {

  final int currentIndex;

  const BottomNav({super.key, required this.currentIndex});

  void navigate(BuildContext context, int index) {

    if(index == currentIndex) return;

    Widget page;

    switch(index){
      case 0:
        page = const Home();
        break;

      case 1:
        page = const Create();
        break;

      case 2:
        page = const Read();
        break;

      default:
        page = const Delete();
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {

    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) => navigate(context,index),

      type: BottomNavigationBarType.fixed,

      backgroundColor: Colors.white,     // navbar background
      selectedItemColor: Colors.blue,    // selected icon color
      unselectedItemColor: Colors.grey,  // unselected icon color

      elevation: 10,

      items: const [

        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: "Home",
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.person_add),
          label: "Add",
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.list),
          label: "Students",
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.delete),
          label: "Deleted",
        ),
      ],
    );
  }
}