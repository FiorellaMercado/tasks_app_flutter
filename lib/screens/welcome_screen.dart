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
          child: const Text('TasksApp',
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
            Text('Bienvenido/a! Esas tareas se van a cumplir'),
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