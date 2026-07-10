import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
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
    );
  }
}