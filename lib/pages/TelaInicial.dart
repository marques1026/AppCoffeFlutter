import 'package:coffeflutter/components/BarraDeNavegacao.dart';
import 'package:coffeflutter/components/CardCafe.dart';
import 'package:flutter/material.dart';

class TelaInicial extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: BarraDeNavegacao(),

      body: ListView(
        padding: EdgeInsets.symmetric(vertical: 20),
        children: [

          // Título do menu
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Text(
              'Nosso Menu ☕',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4A2C2A),
              ),
            ),
          ),

          CardDeCafe(
            nome: 'Cappuccino Clássico',
            urlDaFoto: 'https://images.unsplash.com/photo-1572442388796-11668a67e53d?w=600',
            ingredientes: ['Espresso', 'Leite vaporizado', 'Espuma'],
            preco: 14.90,
          ),

          CardDeCafe(
            nome: 'Latte de Baunilha',
            urlDaFoto: 'https://images.unsplash.com/photo-1561882468-9110e03e0f78?w=600',
            ingredientes: ['Espresso', 'Leite', 'Xarope de baunilha'],
            preco: 16.90,
          ),

          CardDeCafe(
            nome: 'Cold Brew',
            urlDaFoto: 'https://images.unsplash.com/photo-1517701550927-30cf4ba1dba5?w=600',
            ingredientes: ['Café coado a frio', 'Gelo', 'Água filtrada'],
            preco: 18.00,
          ),

          CardDeCafe(
            nome: 'Mocha Escuro',
            urlDaFoto: 'https://images.unsplash.com/photo-1578314675249-a6910f80cc4e?w=600',
            ingredientes: ['Espresso', 'Chocolate', 'Chantilly'],
            preco: 19.50,
          ),

        ],
      ),
    );
  }
}