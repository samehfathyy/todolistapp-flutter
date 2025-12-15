import 'package:todolistapp_flutter/models/task.dart';

class TasksRepository {
  List<Task> tasks = [];
  
  static final TasksRepository _instance = TasksRepository._internal();
  factory TasksRepository() => _instance;
  TasksRepository._internal();

  void addTask(String title, DateTime dateTime) {
    tasks.add(Task(title: title, dateTime: dateTime, id: tasks.length));
  }
  List<Task> getAllTasks() {
    return tasks;
  }
  void deleteTask(Task task) {
    tasks.removeWhere((task) => task.id == task.id);
  }
  void toggleIsCompleted(Task task) {
    final repoTask = tasks.firstWhere((t) => t.id ==task.id);
    repoTask.isCompleted = task.isCompleted;
  }
}
