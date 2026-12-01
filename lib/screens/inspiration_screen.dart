import 'package:flutter/material.dart';
import 'dart:math';

class InspirationScreen extends StatefulWidget{
  const InspirationScreen({super.key});

  @override
  State<InspirationScreen> createState() => _Phrase();


}

class _Phrase extends State<InspirationScreen> {
  final List<String> _phrases = [
   'Un viaje de 1000 kilometros empieza con un simple paso',
   'El futuro depende de lo que hagas hoy',
   'No tienes que ser bueno para empezar, pero tienes que empezar para ser bueno',
   'Las pequeñas acciones transforman el mundo',
   '"Algún día" no es un día de la semana'
   ];
  String _currentPhrase = '';

  @override
  void initState(){
    super.initState();
    _getPhrase();
  }
  void _getPhrase(){
    int randomIndex = Random().nextInt(_phrases.length);
    _currentPhrase= _phrases[randomIndex];
  }
  @override 
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
      title:  const Text('Inspiración diaria'),
      ),
      body:  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              margin: EdgeInsets.all(24),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(_currentPhrase),
              ), 
            ),
            SizedBox(height: 24,),
            ElevatedButton(onPressed: (){
              setState(_getPhrase);
            }, 
            child: Text('Cambiar frase'))
          ],
        ),
      )
       
    );
  }


}