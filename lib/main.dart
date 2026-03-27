import 'package:coffeflutter/pages/TelaInicial.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(AplicativoCafe());
}

// configura o tema e a tela de início
class AplicativoCafe extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Brew & Co.',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFF5F0EB), 
      ),
      home: TelaInicial(),
    );
  }
}