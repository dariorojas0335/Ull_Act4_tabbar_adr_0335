// lib/mis_paginas_tab/proyectos.dart
import 'package:flutter/material.dart';

class PaginaProyectos extends StatelessWidget {
  const PaginaProyectos({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Proyectos Destacados',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
          ),
          const SizedBox(height: 20),
          // Imagen de edificios o arquitectura finalizada
          Image.network(
            'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_7.PNG',
            width: 300,
            height: 300,
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }
}