import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../widgets/task_list_item.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Schedule'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Today'),
              Tab(text: 'Upcoming'),
            ],
          ),
        ),
        body: Consumer<TaskProvider>(
          builder: (context, taskProvider, child) {
            final todayTasks = taskProvider.todayTasks;
            final upcomingTasks = taskProvider.upcomingTasks;

            return TabBarView(
              children: [
                _buildTaskList(todayTasks, 'No tasks for today.'),
                _buildTaskList(upcomingTasks, 'No upcoming tasks.'),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildTaskList(List tasks, String emptyMessage) {
    if (tasks.isEmpty) {
      return Center(child: Text(emptyMessage));
    }
    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (ctx, i) => TaskListItem(task: tasks[i]),
    );
  }
}
