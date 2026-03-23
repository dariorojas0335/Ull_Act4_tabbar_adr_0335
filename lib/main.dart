// lib/main.dart
import 'package:flutter/material.dart';
import 'mis_paginas_tab/inicio.dart';
import 'mis_paginas_tab/empleados.dart';
import 'mis_paginas_tab/clientes.dart';
import 'mis_paginas_tab/materiales.dart';
import 'mis_paginas_tab/proyectos.dart';

void main() {
  runApp(const DariosBuildingsApp());
}

class DariosBuildingsApp extends StatelessWidget {
  const DariosBuildingsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dario´s Buildings',
      theme: ThemeData(
        primarySwatch: Colors.green,
        // Configuración para que el color principal de la app sea verde
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const NavegacionPrincipal(),
    );
  }
}

class NavegacionPrincipal extends StatefulWidget {
  const NavegacionPrincipal({super.key});

  @override
  State<NavegacionPrincipal> createState() => _NavegacionPrincipalState();
}

class _NavegacionPrincipalState extends State<NavegacionPrincipal> {
  int _indiceSeleccionado = 0;

  // Lista de las páginas que se mostrarán en cada Tab
  final List<Widget> _paginas = [
    const PaginaInicio(),
    const PaginaEmpleados(),
    const PaginaClientes(),
    const PaginaMateriales(),
    const PaginaProyectos(),
  ];

  void _alTocarTab(int index) {
    setState(() {
      _indiceSeleccionado = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dario´s Buildings',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green, // Color verde solicitado
        centerTitle: true,
      ),
      body: _paginas[_indiceSeleccionado],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // Mantiene todos los íconos visibles
        backgroundColor: Colors.green,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white60,
        currentIndex: _indiceSeleccionado,
        onTap: _alTocarTab,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.engineering),
            label: 'Empleados',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.handshake),
            label: 'Clientes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.construction),
            label: 'Materiales',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.apartment),
            label: 'Proyectos',
          ),
        ],
      ),
    );
  }
}