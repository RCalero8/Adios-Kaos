import 'package:flutter/material.dart';
import 'pantallas/pantalla_principal.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Adios Kaos',
      home: PantallaPrincipal(),
    );
  }
}