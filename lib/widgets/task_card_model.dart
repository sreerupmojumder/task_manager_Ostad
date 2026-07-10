import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/data/model/api_response.dart';
import 'package:task_manager_ostad_m12/data/model/task_model.dart';
import 'package:task_manager_ostad_m12/data/service/api_caller.dart';
import 'package:task_manager_ostad_m12/utils/urls.dart';

class TaskCardModel extends StatefulWidget {
  final TaskModel taskModel;
  final Color? taskStatusColor;
  final VoidCallback? refreshParent;

  const TaskCardModel({
    super.key,

    this.taskStatusColor,
    required this.taskModel,
    this.refreshParent,
  });

  @override
  State<TaskCardModel> createState() => _TaskCardModelState();
}

class _TaskCardModelState extends State<TaskCardModel> {
  Future<void> deleteTask() async {
    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.deleteTaskURL(widget.taskModel.sId.toString()),
    );
    if (response.isSuccess) {
      widget.refreshParent!();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Delete Succefully')));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(response.responseData['data'])));
    }
  }

  Future<void> changeStatus(String status) async {
    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.changeTaskStatusURL(widget.taskModel.sId.toString(), status),
    );
    if (response.isSuccess) {
      widget.refreshParent!();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Status Change Succefully')));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(response.responseData['data'])));
    }
    Navigator.pop(context);
  }

  void showChangeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Change Status'),
        content: Column(
          mainAxisSize: .min,
          children: [
            Card(
              color: widget.taskModel.status == 'New' ? Colors.green : null,
              child: ListTile(
                title: Text('New'),
                onTap: () {
                  changeStatus('New');
                },
                trailing: widget.taskModel.status == 'New'
                    ? Icon(Icons.check_circle, color: Colors.white)
                    : null,
              ),
            ),

            Card(
              color: widget.taskModel.status == 'Progress'
                  ? Colors.green
                  : null,
              child: ListTile(
                title: Text('Progress'),
                onTap: () {
                  changeStatus('Progress');
                },
                trailing: widget.taskModel.status == 'Progress'
                    ? Icon(Icons.check_circle, color: Colors.white)
                    : null,
              ),
            ),

            Card(
              color: widget.taskModel.status == 'Completed'
                  ? Colors.green
                  : null,
              child: ListTile(
                title: Text('Completed'),
                onTap: () {
                  changeStatus('Completed');
                },
                trailing: widget.taskModel.status == 'Completed'
                    ? Icon(Icons.check_circle, color: Colors.white)
                    : null,
              ),
            ),

            Card(
              color: widget.taskModel.status == 'Canceled'
                  ? Colors.green
                  : null,
              child: ListTile(
                title: Text('Canceled'),
                onTap: () {
                  changeStatus('Canceled');
                },
                trailing: widget.taskModel.status == 'Canceled'
                    ? Icon(Icons.check_circle, color: Colors.white)
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              widget.taskModel.title.toString(),
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              widget.taskModel.description.toString(),
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 4),
                  decoration: BoxDecoration(
                    color: widget.taskStatusColor,
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  child: Text(
                    widget.taskModel.status.toString(),
                    style: TextStyle(
                      color: Colors.white,
                      //backgroundColor: Colors.amber,
                    ),
                  ),
                ),
                Spacer(),
                IconButton(
                  onPressed: () {
                    showChangeDialog();
                  },
                  icon: Icon(Icons.edit, color: Colors.green),
                ),

                IconButton(
                  onPressed: () {
                    deleteTask();
                  },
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
