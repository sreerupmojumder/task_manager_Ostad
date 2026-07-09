import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/data/model/api_response.dart';
import 'package:task_manager_ostad_m12/data/model/task_model.dart';
import 'package:task_manager_ostad_m12/data/service/api_caller.dart';
import 'package:task_manager_ostad_m12/screens/task_all_screen.dart';
import 'package:task_manager_ostad_m12/screens/task_canceled_screen.dart';
import 'package:task_manager_ostad_m12/screens/task_completed_screen.dart';
import 'package:task_manager_ostad_m12/screens/task_new_screen.dart';
import 'package:task_manager_ostad_m12/screens/task_progress_screen.dart';
import 'package:task_manager_ostad_m12/utils/urls.dart';
import 'package:task_manager_ostad_m12/widgets/task_card_model.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  List<TaskModel> totalTasks = [];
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
      totalTasks = task;
    });
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            child: TabBar(
              controller: _tabController,
              indicatorColor: const Color(
                0xFF10B981,
              ), // Teal/Green accent indicator
              indicatorSize: TabBarIndicatorSize.label,
              labelColor: Colors.green,
              unselectedLabelColor: Colors.grey,
              labelStyle: const TextStyle(fontSize: 10),
              tabs: const [
                //Tab(text: 'All'),
                Tab(text: 'New'),
                Tab(text: 'Progress'),
                Tab(text: 'Completed'),
                Tab(text: 'Canceled'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                //TaskAllScreen(),
                TaskNewScreen(),
                TaskProgressScreen(),
                TaskCompletedScreen(),
                TaskCanceledScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
