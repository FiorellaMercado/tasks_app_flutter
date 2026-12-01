import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final List<Task> _tasks = [
    Task(title: 'Tomar agua'),
    Task(title: 'Estudiar')
  ];
  @override Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis tareas'),
      ),
      body: ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index){
          final task = _tasks[index];
          return ListTile(
            title: Text(task.title),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: (){
                setState(() {
                  _tasks.removeAt(index);
                });
              }
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          setState(() {
          _tasks.add(Task(title: 'Nueva tarea'));
          });
        },
        child: const Icon(Icons.add), 
      ),
    );
  }
}