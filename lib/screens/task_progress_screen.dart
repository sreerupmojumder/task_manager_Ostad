import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_ostad_m12/data/model/task_model.dart';
import 'package:task_manager_ostad_m12/provider/task_provider.dart';
import 'package:task_manager_ostad_m12/widgets/task_card_model.dart';

class TaskProgressScreen extends StatefulWidget {
  const TaskProgressScreen({super.key});

  @override
  State<TaskProgressScreen> createState() => _TaskProgressScreenState();
}

class _TaskProgressScreenState extends State<TaskProgressScreen> {
  @override
  void initState() {
    final taskProvider = Provider.of<TaskProvider>(context, listen: false);
    taskProvider.getProgressTask();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<TaskProvider>(
        builder: (context, taskProvider, child) {
          if (taskProvider.isLoading) {
            Center(child: CircularProgressIndicator());
          }
          List<TaskModel> tasks = taskProvider.progressTask;
          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return TaskCardModel(
                taskModel: task,
                taskStatusColor: Colors.orange,
                refreshParent: () {},
              );
            },
          );
        },
      ),
    );
  }
}
