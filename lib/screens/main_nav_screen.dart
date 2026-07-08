import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/screens/categories_screen.dart';
import 'package:task_manager_ostad_m12/screens/new_task_screen.dart';

class MainNavScreen extends StatefulWidget {
  const MainNavScreen({super.key});

  @override
  State<MainNavScreen> createState() => _MainNavScreenState();
}

class _MainNavScreenState extends State<MainNavScreen> {
  int selectedIndex = 0;

  List screens = [
    NewTaskScreen(),
    CategoriesScreen(),
    Center(child: Text('Calendar')),
    Center(child: Text('Profile')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        titleSpacing: 5,
        foregroundColor: Colors.white,
        toolbarHeight: 90,
        leading: Icon(Icons.menu, size: 40),
        title: Text('All Tasks', style: TextStyle(fontSize: 18)),
        actions: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Icon(Icons.search, size: 26),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: [
          NavigationDestination(icon: Icon(Icons.task), label: 'Tasks'),
          NavigationDestination(icon: Icon(Icons.home), label: 'Categories'),
          NavigationDestination(
            icon: Icon(Icons.calendar_month),
            label: 'Calendar',
          ),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      body: screens[selectedIndex],
    );
  }
}
