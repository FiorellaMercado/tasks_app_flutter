import 'package:flutter/material.dart';
import 'task_list_screen.dart';
import 'inspiration_screen.dart';
class WelcomeScreen extends StatelessWidget{

  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: EdgeInsets.all(16),          
          child: const Text('GoTasks',
            style: TextStyle(
              color: Colors.white),
          )
        ),
        backgroundColor:Color.fromARGB(190, 50, 54, 121)
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.all(24),
              child: Text('Bienvenido/a! Crea tus tareas para hoy'),
            ),
            SizedBox(height: 60,),
            ElevatedButton(
              onPressed: (){
                Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const TaskListScreen()),
                );
              }, 
              child: const Text('Lista de Tareas')
            ),
            SizedBox(height: 24,),
            ElevatedButton(
              onPressed: (){
                Navigator.push(context, 
                  MaterialPageRoute(builder: (context) => const InspirationScreen()),
                );
              }, 
              child: const Text('Inspiración diaria')
            )
          ],
        ), 
      ) 
    );
  }
}