import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/data/model/api_response.dart';
import 'package:task_manager_ostad_m12/data/model/task_count_model.dart';
import 'package:task_manager_ostad_m12/data/model/task_model.dart';
import 'package:task_manager_ostad_m12/data/service/api_caller.dart';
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

  Future<void> getAllTaskCount() async {
    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.getAllTaskCountURL,
    );

    List<TaskCountModel> taskCount = [];

    if (response.isSuccess) {
      for (Map<String, dynamic> jsonData in (response.responseData['data'])) {
        taskCount.add(TaskCountModel.fromJson(jsonData));
      }
      taskCount.removeWhere((e) => e.sId == null);
      const statusOrder = ['New', 'Progress', 'Completed', 'Cancelled'];

      taskCount.sort((a, b) {
        final indexA = statusOrder.indexOf(a.sId ?? '');
        final indexB = statusOrder.indexOf(b.sId ?? '');

        return (indexA == -1 ? statusOrder.length : indexA).compareTo(
          indexB == -1 ? statusOrder.length : indexB,
        );
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(jsonDecode(response.responseData['data']))),
      );
    }

    setState(() {
      totalTaskCount = taskCount;
    });
  }

  /*  List<TaskModel> tasks = [];

  Future<void> getAllTask() async {
    setState(() {});

    try {
      final responses = await Future.wait([
        ApiCaller.getRequest(url: Urls.getAllTaskURL('New')),
        ApiCaller.getRequest(url: Urls.getAllTaskURL('Progress')),
        ApiCaller.getRequest(url: Urls.getAllTaskURL('Completed')),
        ApiCaller.getRequest(url: Urls.getAllTaskURL('Canceled')),
      ]);

      List<TaskModel> allFetchedTasks = [];
      bool baseSuccess = false;

      for (var response in responses) {
        if (response.isSuccess &&
            response.responseData != null &&
            response.responseData['data'] != null) {
          baseSuccess = true;
          for (Map<String, dynamic> jsonData in response.responseData['data']) {
            allFetchedTasks.add(TaskModel.fromJson(jsonData));
          }
        }
      }

      if (!baseSuccess) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to fetch tasks')));
      }

      if (mounted) {
        setState(() {
          tasks = allFetchedTasks;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {});
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('An error occurred: $e')));
      }
    }
  }

  Color _getStatusColor(String? status) {
    switch (status) {
      case 'New':
        return Colors.blue;
      case 'Progress':
        return Colors.orange;
      case 'Completed':
        return Colors.green;
      case 'Canceled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  } */
  List<TaskModel> tasks = [];
  Future<void> getAllTask() async {
    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.getAllTaskURL('New'),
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
  void initState() {
    getAllTaskCount();
    getAllTask();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<String> statusOrder = ['New', 'Progress', 'Completed', 'Cancelled'];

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
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              height: 100,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: totalTaskCount.length,
                itemBuilder: (context, index) {
                  final Tcount = totalTaskCount[index];
                  return TaskCountByStatus(
                    title: Tcount.sId.toString(),
                    count: Tcount.sum!.toInt(),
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
                      getAllTaskCount();
                      getAllTask();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
