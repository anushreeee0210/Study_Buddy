import 'package:flutter/material.dart';
import 'package:my_first_project/screens/me_screen.dart';
import 'package:my_first_project/screens/notes_screen.dart';
import 'package:my_first_project/screens/progress_screen.dart';
import 'package:my_first_project/screens/tasks_screen.dart';

import 'home_screen.dart';


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}
class _MainScreenState extends State<MainScreen> {
  int myIndex = 0;
  List<Widget> myScreens = [
    HomeScreen(),
    TasksScreen(),
    NotesScreen(),
    ProgressScreen(),
    MeScreen()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: myScreens[myIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: myIndex,
          onTap: (index){
          setState(() {
            myIndex = index;
          });
          },
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.task),label: 'Task'),
            BottomNavigationBarItem(icon: Icon(Icons.notes),label: 'Notes'),
            BottomNavigationBarItem(icon: Icon(Icons.bar_chart),label: 'Progress'),
            BottomNavigationBarItem(icon: Icon(Icons.circle),label: 'Me'),
          ]),
    );
  }
}