import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_ostad_m12/data/model/task_model.dart';
import 'package:task_manager_ostad_m12/provider/task_provider.dart';
import 'package:task_manager_ostad_m12/widgets/task_card_model.dart';

class TaskNewScreen extends StatefulWidget {
  const TaskNewScreen({super.key});

  @override
  State<TaskNewScreen> createState() => _TaskNewScreenState();
}

class _TaskNewScreenState extends State<TaskNewScreen> {
  @override
  void initState() {
    final newTaskProvider = Provider.of<TaskProvider>(context, listen: false);
    newTaskProvider.newTask;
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
          List<TaskModel> tasks = taskProvider.newTask;
          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];

              return TaskCardModel(
                taskModel: task,
                taskStatusColor: Colors.blue,
                refreshParent: () {},
              );
            },
          );
        },
      ),
    );
  }
}
