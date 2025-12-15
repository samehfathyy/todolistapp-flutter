import 'package:flutter/material.dart';
import 'package:todolistapp_flutter/add_task_screen.dart';
import 'package:todolistapp_flutter/models/task.dart';
import 'package:todolistapp_flutter/repo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TasksRepository tasksRepository = TasksRepository();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          "To-Do List",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListView.builder(
          itemCount: tasksRepository.getAllTasks().length,
          itemBuilder: (context, index) {
            final task = tasksRepository.getAllTasks()[index];
            return TaskWidget(task: task);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => AddTaskScreen()),
          );
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
    );
  }
}

class TaskWidget extends StatefulWidget {
  final Task task;
  const TaskWidget({super.key, required this.task});

  @override
  State<TaskWidget> createState() => _TaskWidgetState();
}

class _TaskWidgetState extends State<TaskWidget> {
  TasksRepository tasksRepository = TasksRepository();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      margin: EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[300],
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${widget.task.title}",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  decoration: widget.task.isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
              Text(
                "${widget.task.dateTime.day}/${widget.task.dateTime.month}/${widget.task.dateTime.year}",
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ],
          ),
          IconButton(
            onPressed: () {
              setState(() {
                widget.task.isCompleted = !widget.task.isCompleted;
              });
              tasksRepository.toggleIsCompleted(widget.task);
            },
            icon: Icon(
              widget.task.isCompleted
                  ? Icons.check_circle
                  : Icons.circle_outlined,
            ),
          ),
        ],
      ),
    );
  }
}
