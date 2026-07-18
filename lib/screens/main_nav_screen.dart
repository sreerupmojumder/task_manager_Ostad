import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/controller/auth_controller.dart';
import 'package:task_manager_ostad_m12/pinter/test_print.dart';

import 'package:task_manager_ostad_m12/screens/categories_screen.dart';
import 'package:task_manager_ostad_m12/screens/login_screen.dart';
import 'package:task_manager_ostad_m12/screens/new_task_screen.dart';
import 'package:task_manager_ostad_m12/screens/profile_screen.dart';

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
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        titleSpacing: 5,
        foregroundColor: Colors.white,
        toolbarHeight: 90,

        title: Text('All Tasks', style: TextStyle(fontSize: 18)),
        actions: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.search, size: 26),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: IconButton(
              onPressed: () {
                
              },
              icon: Icon(Icons.print, size: 26),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.green),
              child: Text('Task Manager', style: TextStyle(fontSize: 22)),
            ),

            ListTile(
              leading: Icon(Icons.logout_outlined),
              title: const Text('Logout'),
              onTap: () {
                AuthController.logOut(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
            ),
          ],
        ),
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
