
import 'package:flutter/material.dart';

class TaskCardModel extends StatelessWidget {
  final String taskTitle;
  final String taskDescription;
  final String taskStatus;
  final Color? taskStatusColor;
  const TaskCardModel({
    super.key,
    required this.taskTitle,
    required this.taskDescription,
    required this.taskStatus,
    this.taskStatusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              taskTitle,
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              taskDescription,
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 4),
                  decoration: BoxDecoration(
                    color: taskStatusColor,
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  child: Text(
                    taskStatus,
                    style: TextStyle(
                      color: Colors.white,
                      //backgroundColor: Colors.amber,
                    ),
                  ),
                ),
                Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.edit, color: Colors.green),
                ),

                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.delete, color: Colors.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
