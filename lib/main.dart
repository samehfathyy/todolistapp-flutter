import 'package:flutter/material.dart';
import 'package:todolistapp_flutter/home_screen.dart';
import 'package:todolistapp_flutter/models/task.dart';
import 'package:todolistapp_flutter/repo.dart';

void main() async {
  await WidgetsFlutterBinding.ensureInitialized();
  TasksRepository tasksRepository = TasksRepository();
  tasksRepository.addTask("Task 1", DateTime.now());
  tasksRepository.addTask("Task 2", DateTime.now());
  tasksRepository.addTask("Task 3", DateTime.now());
  tasksRepository.addTask("Task 4", DateTime.now());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomeScreen(),
    );
  }
}
