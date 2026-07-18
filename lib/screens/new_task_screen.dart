import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_ostad_m12/data/model/api_response.dart';
import 'package:task_manager_ostad_m12/data/model/task_count_model.dart';
import 'package:task_manager_ostad_m12/data/model/task_model.dart';
import 'package:task_manager_ostad_m12/data/service/api_caller.dart';
import 'package:task_manager_ostad_m12/provider/task_provider.dart';
import 'package:task_manager_ostad_m12/screens/add_new_task_screen.dart';
import 'package:task_manager_ostad_m12/utils/urls.dart';
import 'package:task_manager_ostad_m12/widgets/task_card_model.dart';
import 'package:task_manager_ostad_m12/widgets/task_count_by_status.dart';

class NewTaskScreen extends StatefulWidget {
  const NewTaskScreen({super.key});

  @override
  State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {
  List<TaskCountModel> totalTaskCount = [];

  @override
  void initState() {
    final taskProvider = Provider.of<TaskProvider>(context, listen: false);
    taskProvider.getAllTaskCount();

    taskProvider.getNewTask();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<String> statusOrder = ['New', 'Progress', 'Completed', 'Canceled'];

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddNewTaskScreen()),
          );
        },
        child: Icon(Icons.add, color: Colors.white, size: 25),
      ),
      body: Consumer<TaskProvider>(
        builder: (context, taskProvider, child) {
          if (taskProvider.isLoading) {
            Center(child: CircularProgressIndicator());
          }
          List<TaskModel> tasks = taskProvider.newTask;
          return Column(
            children: [
              SizedBox(
                width: double.infinity,
                height: 100,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: statusOrder.length,
                  itemBuilder: (context, index) {
                    final status = statusOrder[index];
                    final task = taskProvider.taskCountList.firstWhere(
                      (e) => e.sId == status,
                      orElse: () => TaskCountModel(sId: status, sum: 0),
                    );
                    return TaskCountByStatus(
                      title: task.sId.toString(),
                      count: task.sum!.toInt(),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(width: 10);
                  },
                ),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];

                    return TaskCardModel(
                      taskModel: task,
                      taskStatusColor: Colors.blue,
                      refreshParent: () {
                        taskProvider.getNewTask();
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
