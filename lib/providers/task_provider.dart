import 'package:flutter/foundation.dart';
import '../models/task.dart';

class TaskProvider with ChangeNotifier {
  final List<Task> _tasks = [];

  List<Task> get tasks => [..._tasks];

  List<Task> get todayTasks {
    final now = DateTime.now();
    return _tasks.where((task) {
      return task.dateTime.year == now.year &&
          task.dateTime.month == now.month &&
          task.dateTime.day == now.day;
    }).toList();
  }

  List<Task> get upcomingTasks {
    final today = DateTime.now();
    final startOfTomorrow = DateTime(today.year, today.month, today.day + 1);
    return _tasks.where((task) {
      return task.dateTime.isAfter(startOfTomorrow) || 
             (task.dateTime.year == startOfTomorrow.year &&
              task.dateTime.month == startOfTomorrow.month &&
              task.dateTime.day == startOfTomorrow.day);
    }).toList();
  }

  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }

  void toggleTaskStatus(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      _tasks[index].isCompleted = !_tasks[index].isCompleted;
      notifyListeners();
    }
  }
}
