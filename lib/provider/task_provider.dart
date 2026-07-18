import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/data/model/api_response.dart';
import 'package:task_manager_ostad_m12/data/model/task_count_model.dart';
import 'package:task_manager_ostad_m12/data/model/task_model.dart';
import 'package:task_manager_ostad_m12/data/service/api_caller.dart';
import 'package:task_manager_ostad_m12/utils/urls.dart';

class TaskProvider extends ChangeNotifier {
  bool isLoading = false;

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  List<TaskCountModel> taskCountList = [];
  List<TaskModel> newTask = [];
  List<TaskModel> progressTask = [];
  List<TaskModel> completeTask = [];
  List<TaskModel> deletedTask = [];

  Future<void> getAllTaskCount() async {
    setLoading(true);

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.getAllTaskCountURL,
    );

    List<TaskCountModel> taskCount = [];

    if (response.isSuccess) {
      for (Map<String, dynamic> jsonData in (response.responseData['data'])) {
        taskCount.add(TaskCountModel.fromJson(jsonData));
      }
      taskCount.removeWhere((e) => e.sId == null);

      taskCountList = taskCount;
      setLoading(false);
    }
  }

  Future<void> getNewTask() async {
    setLoading(true);
    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.getAllTaskURL('New'),
    );
    List<TaskModel> task = [];

    if (response.isSuccess) {
      for (Map<String, dynamic> jsonData in (response.responseData['data'])) {
        task.add(TaskModel.fromJson(jsonData));
      }
      newTask = task;
      setLoading(false);
    }
  }

  Future<void> getProgressTask() async {
    setLoading(true);
    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.getAllTaskURL('Progress'),
    );
    List<TaskModel> task = [];

    if (response.isSuccess) {
      for (Map<String, dynamic> jsonData in (response.responseData['data'])) {
        task.add(TaskModel.fromJson(jsonData));
      }
      progressTask = task;
      setLoading(false);
    }
  }

  Future<void> getCompleteTask() async {
    setLoading(true);
    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.getAllTaskURL('Completed'),
    );
    List<TaskModel> task = [];

    if (response.isSuccess) {
      for (Map<String, dynamic> jsonData in (response.responseData['data'])) {
        task.add(TaskModel.fromJson(jsonData));
      }
      completeTask = task;
      setLoading(false);
    }
  }

  Future<void> getCanceledTask() async {
    setLoading(true);
    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.getAllTaskURL('Canceled'),
    );
    List<TaskModel> task = [];

    if (response.isSuccess) {
      for (Map<String, dynamic> jsonData in (response.responseData['data'])) {
        task.add(TaskModel.fromJson(jsonData));
      }
      deletedTask = task;
      setLoading(false);
    }
  }

  @override
  String toString() {
    return 'TaskProvider(isLoading: $isLoading, counts: ${taskCountList.length})';
  }
}
