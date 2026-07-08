import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/screens/add_new_task_screen.dart';
import 'package:task_manager_ostad_m12/widgets/task_card_model.dart';
import 'package:task_manager_ostad_m12/widgets/task_count_by_status.dart';

class NewTaskScreen extends StatelessWidget {
  const NewTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
              height: 90,
              child: ListView.builder(
                itemCount: 4,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) =>
                    TaskCountByStatus(title: 'Completed', count: 20),
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: 6,
                itemBuilder: (context, index) => TaskCardModel(
                  taskTitle: 'Task Title',
                  taskDescription: 'Task Description',
                  taskStatus: 'In Progress',
                  taskStatusColor: Colors.blue,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
