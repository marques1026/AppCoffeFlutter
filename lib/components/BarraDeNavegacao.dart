import 'package:flutter/material.dart';

// Componente da barra do topo com o nome do café
class BarraDeNavegacao extends StatelessWidget implements PreferredSizeWidget {

  // Define a altura da barra
  @override
  Size get preferredSize => Size.fromHeight(65);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Color(0xFF4A2C2A),
      elevation: 0,
      centerTitle: true,
      title: Text(
        'Brew & Co.',
        style: TextStyle(
          color: Color(0xFFF5F0EB), 
          fontSize: 26,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
        ),
      ),
    );
  }
}