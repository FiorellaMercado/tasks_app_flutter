import 'package:flutter/material.dart';

class InspirationScreen extends StatelessWidget{
  const InspirationScreen({super.key});

  @override 
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
      title:  const Text('Inspiración diaria'),
      ),
      body: const Center(
        child: Text('frases'),
      )
    );
  }
}