import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/widgets/custom_icon_button.dart';
import 'package:task_manager_ostad_m12/widgets/custom_text_field.dart';

class AddNewTaskScreen extends StatefulWidget {
  const AddNewTaskScreen({super.key});

  @override
  State<AddNewTaskScreen> createState() => _AddNewTaskScreenState();
}

class _AddNewTaskScreenState extends State<AddNewTaskScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        titleSpacing: 5,
        foregroundColor: Colors.white,
        toolbarHeight: 90,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(left: 30, right: 30, top: 50),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                'Add New Task',
                style: Theme.of(context).textTheme.headlineLarge,
              ),

              SizedBox(height: 15),
              CustomTextField(hintText: 'Assign to'),
              SizedBox(height: 10),
              CustomTextField(hintText: 'Description', maxLine: 5),
              SizedBox(height: 15),
              CustomIconButton(onTap: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
