import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/data/model/api_response.dart';
import 'package:task_manager_ostad_m12/data/model/task_model.dart';
import 'package:task_manager_ostad_m12/data/service/api_caller.dart';
import 'package:task_manager_ostad_m12/utils/urls.dart';
import 'package:task_manager_ostad_m12/widgets/task_card_model.dart';

class TaskProgressScreen extends StatefulWidget {
  const TaskProgressScreen({super.key});

  @override
  State<TaskProgressScreen> createState() => _TaskProgressScreenState();
}

class _TaskProgressScreenState extends State<TaskProgressScreen> {
  @override
  void initState() {
    getAllTask();
    super.initState();
  }

  List<TaskModel> tasks = [];
  Future<void> getAllTask() async {
    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.getAllTaskURL('Progress'),
    );
    List<TaskModel> task = [];

    if (response.isSuccess) {
      for (Map<String, dynamic> jsonData in (response.responseData['data'])) {
        task.add(TaskModel.fromJson(jsonData));
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(jsonDecode(response.responseData['data']))),
      );
    }

    setState(() {
      tasks = task;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
          return TaskCardModel(
            taskModel: task,
            taskStatusColor: Colors.orange,
            refreshParent: () {
              getAllTask();
            },
          );
        },
      ),
    );
  }
}
