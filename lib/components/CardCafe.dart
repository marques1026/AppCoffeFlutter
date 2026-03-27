import 'package:flutter/material.dart';

// exibe as informações do café
class CardDeCafe extends StatelessWidget {
  final String nome;
  final String urlDaFoto;
  final List<String> ingredientes;
  final double preco;

  CardDeCafe({
    required this.nome,
    required this.urlDaFoto,
    required this.ingredientes,
    required this.preco,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF4A2C2A).withOpacity(0.12),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          //foto do café no topo do card
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.network(
              urlDaFoto,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // info embaixo da foto
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Nome do café
                Text(
                  nome,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4A2C2A),
                  ),
                ),

                SizedBox(height: 8),

                // título
                Text(
                  'Ingredientes:',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF8D6E63),
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),

                SizedBox(height: 4),

                //lista de ingredientes separados por ponto
                Text(
                  ingredientes.join(' • '),
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6D4C41),
                  ),
                ),

                SizedBox(height: 12),

                //preço e botão 
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    // Preço
                    Text(
                      'R\$ ${preco.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4A2C2A),
                      ),
                    ),

                    // Botão de pedir
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF4A2C2A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                      ),
                      child: Text(
                        'Pedir',
                        style: TextStyle(
                          color: Color(0xFFF5F0EB),
                          fontSize: 14,
                        ),
                      ),
                    ),

                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}