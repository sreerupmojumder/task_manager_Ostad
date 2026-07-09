import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/data/model/task_model.dart';
import 'package:task_manager_ostad_m12/data/service/api_caller.dart';
import 'package:task_manager_ostad_m12/utils/urls.dart';
import 'package:task_manager_ostad_m12/widgets/task_card_model.dart';

class TaskAllScreen extends StatefulWidget {
  const TaskAllScreen({super.key});

  @override
  State<TaskAllScreen> createState() => _TaskAllScreenState();
}

class _TaskAllScreenState extends State<TaskAllScreen> {
  @override
  void initState() {
    getAllTask();
    super.initState();
  }

  List<TaskModel> tasks = [];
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
            taskStatusColor: _getStatusColor(task.status),
            refreshParent: () {
              getAllTask();
            },
          );
        },
      ),
    );
  }
}
