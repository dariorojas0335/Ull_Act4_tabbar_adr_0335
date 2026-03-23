// lib/mis_paginas_tab/clientes.dart
import 'package:flutter/material.dart';

class PaginaClientes extends StatelessWidget {
  const PaginaClientes({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Nuestros Clientes',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
          ),
          const SizedBox(height: 20),
          // Imagen representando un trato o reunión con clientes
          Image.network(
            'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_3.jpg',
            width: 300,
            height: 300,
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }
}