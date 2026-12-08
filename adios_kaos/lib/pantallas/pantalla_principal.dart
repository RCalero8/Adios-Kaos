import 'package:flutter/material.dart';

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  int _actual = 0; // pestaña seleccionada

  static const _titulos = ['Hoy', 'Horario', 'Exámenes', 'Temas'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titulos[_actual])),
      body: Center(
        child: Text(
          _titulos[_actual],
          style: const TextStyle(fontSize: 32),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _actual,
        onDestinationSelected: (indice) {
          setState(() {
            _actual = indice;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.today), label: 'Hoy'),
          NavigationDestination(icon: Icon(Icons.calendar_view_week), label: 'Horario'),
          NavigationDestination(icon: Icon(Icons.event), label: 'Exámenes'),
          NavigationDestination(icon: Icon(Icons.menu_book), label: 'Temas'),
        ],
      ),
    );
  }
}