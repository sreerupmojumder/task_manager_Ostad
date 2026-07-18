import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_ostad_m12/data/model/api_response.dart';
import 'package:task_manager_ostad_m12/data/model/task_model.dart';
import 'package:task_manager_ostad_m12/data/service/api_caller.dart';
import 'package:task_manager_ostad_m12/provider/task_provider.dart';
import 'package:task_manager_ostad_m12/utils/urls.dart';
import 'package:task_manager_ostad_m12/widgets/task_card_model.dart';

class TaskCanceledScreen extends StatefulWidget {
  const TaskCanceledScreen({super.key});

  @override
  State<TaskCanceledScreen> createState() => _TaskCanceledScreenState();
}

class _TaskCanceledScreenState extends State<TaskCanceledScreen> {
  @override
  void initState() {
    final taskProvider = Provider.of<TaskProvider>(context, listen: false);
    taskProvider.getCanceledTask();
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
          List<TaskModel> tasks = taskProvider.deletedTask;
          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return TaskCardModel(
                taskModel: task,
                taskStatusColor: Colors.red,
                refreshParent: () {},
              );
            },
          );
        },
      ),
    );
  }
}
