import 'package:material_ui/material_ui.dart';

import '../datos/almacen.dart';
import 'examenes.dart';
import 'horario.dart';
import 'hoy.dart';
import 'mas.dart';
import 'temas/pantalla_temas.dart';

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  int _actual = 0;

  static const _titulos = [
    '🎀 Hoy',
    '🌸 Horario',
    '💌 Exámenes',
    '📚 Temas',
    '✨ Más',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titulos[_actual])),
      body: ListenableBuilder(
        listenable: almacen,
        // Sin const a propósito: así las pantallas se redibujan con los cambios.
        builder: (context, _) => almacen.cargando
            ? const Center(child: CircularProgressIndicator())
            : IndexedStack(
                index: _actual,
                children: [
                  PantallaHoy(),
                  PantallaHorario(),
                  PantallaExamenes(),
                  PantallaTemas(),
                  PantallaMas(),
                ],
              ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _actual,
        onDestinationSelected: (i) => setState(() => _actual = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.favorite), label: 'Hoy'),
          NavigationDestination(
            icon: Icon(Icons.calendar_view_week),
            label: 'Horario',
          ),
          NavigationDestination(icon: Icon(Icons.event), label: 'Exámenes'),
          NavigationDestination(icon: Icon(Icons.menu_book), label: 'Temas'),
          NavigationDestination(icon: Icon(Icons.more_horiz), label: 'Más'),
        ],
      ),
    );
  }
}
