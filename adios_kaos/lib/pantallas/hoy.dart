import 'package:material_ui/material_ui.dart';

import '../datos/almacen.dart';
import '../modelos/registros.dart';
import '../widgets/comunes.dart';
import 'examenes.dart';

class PantallaHoy extends StatelessWidget {
  const PantallaHoy({super.key});

  @override
  Widget build(BuildContext context) {
    final fecha = hoy();
    final dia = DateTime.now().weekday - 1;
    final clases = almacen.clases.where((c) => c.dia == dia).toList()
      ..sort((a, b) => a.inicio.compareTo(b.inicio));
    final examenes = examenesProximos().take(3);
    final titulo = Theme.of(context).textTheme.titleLarge;

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Text(fechaBonita(fecha)),
        const SizedBox(height: 12),
        Text('Clases', style: titulo),
        if (clases.isEmpty) vacio('Hoy no tienes clases'),
        for (final c in clases)
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: almacen.asignatura(c.asignatura).color,
              ),
              title: Text(almacen.asignatura(c.asignatura).nombre),
              subtitle: Text('${hora(c.inicio)} - ${hora(c.fin)}'),
            ),
          ),
        const SizedBox(height: 12),
        Text('Próximos exámenes', style: titulo),
        if (examenes.isEmpty) vacio('Ningún examen a la vista'),
        for (final e in examenes) TarjetaExamen(e),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.local_fire_department),
            title: Text('Racha: ${racha(almacen.habitos, fecha)}'),
            subtitle: Text(
              'Hábitos hoy: '
              '${almacen.habitos.where((h) => h.dias.contains(fecha)).length}'
              '/${almacen.habitos.length}',
            ),
          ),
        ),
      ],
    );
  }
}
