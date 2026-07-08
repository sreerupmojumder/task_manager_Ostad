import 'package:flutter/material.dart';
import 'package:task_manager_ostad_m12/widgets/task_card_model.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _tasks = [
    {
      'title': 'Design mobile app wireframe',
      'description':
          'Create a clean and modern interface for the learning app dashboard.',
      'status': 'In Progress',
      'color': Colors.blue,
    },
    {
      'title': 'Design mobile app wireframe',
      'description':
          'Create a clean and modern interface for the learning app dashboard.',
      'status': 'Pending',
      'color': Colors.purple,
    },
    {
      'title': 'Design mobile app wireframe',
      'description':
          'Create a clean and modern interface for the learning app dashboard.',
      'status': 'Completed',
      'color': Colors.green,
    },
    {
      'title': 'Design mobile app wireframe',
      'description':
          'Create a clean and modern interface for the learning app dashboard.',
      'status': 'Overdue',
      'color': Colors.red,
    },
    {
      'title': 'Design mobile app wireframe',
      'description':
          'Create a clean and modern interface for the learning app dashboard.',
      'status': 'Overdue',
      'color': Colors.red,
    },
  ];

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
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              labelStyle: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
              tabs: const [
                Tab(text: 'All'),
                Tab(text: 'Pending'),
                Tab(text: 'In Progress'),
                Tab(text: 'Completed'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildTaskList(_tasks), // Shows all items matching your layout
                _buildTaskList(
                  _tasks.where((t) => t['status'] == 'Pending').toList(),
                ),
                _buildTaskList(
                  _tasks.where((t) => t['status'] == 'In Progress').toList(),
                ),
                _buildTaskList(
                  _tasks.where((t) => t['status'] == 'Completed').toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskList(List<Map<String, dynamic>> tasks) {
    if (tasks.isEmpty) {
      return const Center(child: Text('No tasks found'));
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 12),
      itemCount: tasks.length,
      separatorBuilder: (context, index) =>
          const Divider(height: 1, color: Colors.transparent),
      itemBuilder: (context, index) {
        final task = tasks[index];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  task['title'],
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  task['description'],
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: task['color'],
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      child: Text(
                        task['status'],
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
      },
    );
  }
}
