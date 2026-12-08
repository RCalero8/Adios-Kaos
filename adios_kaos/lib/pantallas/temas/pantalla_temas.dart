import 'package:material_ui/material_ui.dart';

import '../../datos/almacen.dart';
import '../../modelos/asignatura.dart';
import '../../modelos/registros.dart';
import '../../widgets/comunes.dart';

class PantallaTemas extends StatelessWidget {
  const PantallaTemas({super.key});

  static const _colores = [
    Color(0xFFE85D9E),
    Color(0xFFB388EB),
    Colors.blue,
    Colors.red,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.teal,
    Colors.pink,
  ];

  Future<void> _nuevaAsignatura(BuildContext context) async {
    var nombre = '';
    var profesor = '';
    Color color = _colores.first;

    final ok = await dialogo(
      context,
      'Nueva asignatura',
      (actualizar) => [
        campo('Nombre', (v) => nombre = v),
        campo('Profesor (opcional)', (v) => profesor = v),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final opcion in _colores)
              GestureDetector(
                onTap: () => actualizar(() => color = opcion),
                child: CircleAvatar(
                  backgroundColor: opcion,
                  child: color == opcion
                      ? const Icon(Icons.check, color: Colors.white)
                      : null,
                ),
              ),
          ],
        ),
      ],
    );
    if (!ok || nombre.trim().isEmpty) return;
    almacen.cambiar(
      () => almacen.asignaturas.add(
        Asignatura(
          nombre.trim(),
          color,
          id: nuevoId(),
          profesor: profesor.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        heroTag: 'asignatura',
        onPressed: () => _nuevaAsignatura(context),
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 90),
        children: [
          if (almacen.asignaturas.isEmpty) vacio('Añade tu primera asignatura'),
          for (final a in almacen.asignaturas)
            Card(
              child: ListTile(
                leading: CircleAvatar(backgroundColor: a.color),
                title: Text(a.nombre),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () async {
                    if (await confirmar(
                      context,
                      '¿Borrar ${a.nombre} con sus clases, exámenes y notas?',
                    )) {
                      almacen.borrarAsignatura(a);
                    }
                  },
                ),
                subtitle: Wrap(
                  spacing: 6,
                  children: [
                    for (final tema in a.temas)
                      InputChip(
                        label: Text('T${tema.numero}'),
                        selected: tema.estudiado,
                        selectedColor: a.color.withValues(alpha: 0.3),
                        onSelected: (v) =>
                            almacen.cambiar(() => tema.estudiado = v),
                        onDeleted: () =>
                            almacen.cambiar(() => a.temas.remove(tema)),
                      ),
                    ActionChip(
                      label: const Text('+ Tema'),
                      onPressed: () => almacen.cambiar(a.agregarTema),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
