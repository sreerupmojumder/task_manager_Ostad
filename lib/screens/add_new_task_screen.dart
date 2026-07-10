import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/data/model/api_response.dart';
import 'package:task_manager_ostad_m12/data/service/api_caller.dart';
import 'package:task_manager_ostad_m12/screens/main_nav_screen.dart';
import 'package:task_manager_ostad_m12/utils/urls.dart';
import 'package:task_manager_ostad_m12/widgets/custom_icon_button.dart';
import 'package:task_manager_ostad_m12/widgets/custom_text_field.dart';

class AddNewTaskScreen extends StatefulWidget {
  const AddNewTaskScreen({super.key});

  @override
  State<AddNewTaskScreen> createState() => _AddNewTaskScreenState();
}

class _AddNewTaskScreenState extends State<AddNewTaskScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  Future<void> _addNewTask() async {
    final ApiResponse response = await ApiCaller.postRequest(
      url: Urls.addTaskURL,
      body: {
        "title": _titleController.text,
        "description": _descriptionController.text,
        "status": "New",
      },
    );

    if (response.isSuccess) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MainNavScreen()),
      );
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Task Add success....!')));
    }else{
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(response.responseData['data'])));
    }
  }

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
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Add New Task',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),

                SizedBox(height: 15),
                CustomTextField(
                  hintText: 'Title',
                  controller: _titleController,
                ),
                SizedBox(height: 10),
                CustomTextField(
                  hintText: 'Description',
                  controller: _descriptionController,
                  maxLine: 5,
                ),
                SizedBox(height: 15),
                CustomIconButton(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      _addNewTask();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
