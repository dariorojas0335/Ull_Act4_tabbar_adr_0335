// lib/mis_paginas_tab/empleados.dart
import 'package:flutter/material.dart';

class PaginaEmpleados extends StatelessWidget {
  const PaginaEmpleados({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Nuestros Empleados',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
          ),
          const SizedBox(height: 20),
          // Imagen de trabajadores de construcción
          Image.network(
            'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_2.jpg',
            width: 300,
            height: 300,
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }
}