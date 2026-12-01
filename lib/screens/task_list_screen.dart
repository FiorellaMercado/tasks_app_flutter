import 'package:flutter/material.dart';
import '../models/task.dart';
import 'task_detail_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final List<Task> _tasks = [];

  final TextEditingController _controller = TextEditingController();

  static const String _storageKey = 'tasks';

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final titles = _tasks.map((task)=>task.title).toList();
    debugPrint('Guardando: $titles');
    await prefs.setStringList(_storageKey, titles);
  }

  @override 
  void initState(){
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async{
    final prefs = await SharedPreferences.getInstance();
    final titles = prefs.getStringList(_storageKey) ?? [];
    debugPrint('Cargadas: $titles');
    if (!mounted) return;
    setState(() {
      _tasks.addAll(titles.map((title)=> Task(title: title)));
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showAddTaskDialog(){
    showDialog(
      context: context, 
      builder: (context){
        return AlertDialog(
          title: const Text('Nueva tarea'),
          content: TextField(
            controller: _controller,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'Que tarea quieres lograr'
            ),
          ),
          actions: [
            TextButton(
              onPressed: (){
                _controller.clear();
                Navigator.pop(context);
              }, 
              child: const Text('Cancelar')
            ),
            ElevatedButton(
              onPressed: (){
                final text = _controller.text.trim();
                if(text.isNotEmpty){
                  setState(
                    () {
                      _tasks.add(Task(title: text));
                    }
                  );
                  _saveTasks();
                }
                _controller.clear();
                Navigator.pop(context);                
              }, 
              child: Text('Agregar')
            ),
          ],
        );
      }
    );
  }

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
                _saveTasks();
              },
            ),
            onTap: (){
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context)=> TaskDetailScreen(task: task)
                )
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        child: const Icon(Icons.add), 
      ),
    );
  }
}