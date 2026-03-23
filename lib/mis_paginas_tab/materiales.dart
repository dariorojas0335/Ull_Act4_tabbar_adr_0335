// lib/mis_paginas_tab/materiales.dart
import 'package:flutter/material.dart';

class PaginaMateriales extends StatelessWidget {
  const PaginaMateriales({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Catálogo de Materiales',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
          ),
          const SizedBox(height: 20),
          // Imagen de materiales (ladrillos/construcción)
          Image.network(
            'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_4.PNG',
            width: 300,
            height: 300,
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }
}