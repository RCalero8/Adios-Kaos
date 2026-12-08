import 'package:material_ui/material_ui.dart';

import '../datos/almacen.dart';
import '../modelos/registros.dart';
import '../widgets/comunes.dart';

List<Examen> examenesProximos() =>
    almacen.examenes.where((e) => diasEntre(hoy(), e.fecha) >= 0).toList()
      ..sort((a, b) => a.fecha.compareTo(b.fecha));

class TarjetaExamen extends StatelessWidget {
  const TarjetaExamen(this.examen, {super.key});

  final Examen examen;

  @override
  Widget build(BuildContext context) {
    final a = almacen.asignatura(examen.asignatura);
    final faltan = diasEntre(hoy(), examen.fecha);
    final cuenta = faltan < 0
        ? 'Hecho'
        : faltan == 0
        ? '¡HOY!'
        : faltan == 1
        ? '1 día'
        : '$faltan días';

    return Card(
      child: ListTile(
        leading: CircleAvatar(backgroundColor: a.color),
        title: Text('${a.nombre} ${examen.titulo}'),
        subtitle: Text(fechaBonita(examen.fecha)),
        trailing: Text(cuenta, style: Theme.of(context).textTheme.titleMedium),
        onLongPress: () async {
          if (await confirmar(context, '¿Borrar este examen?')) {
            almacen.cambiar(() => almacen.examenes.remove(examen));
          }
        },
      ),
    );
  }
}

class PantallaExamenes extends StatelessWidget {
  const PantallaExamenes({super.key});

  Future<void> _nuevo(BuildContext context) async {
    if (!hayAsignaturas(context)) return;
    var asignatura = almacen.asignaturas.first.id;
    var titulo = '';
    var fecha = DateTime.now();

    final ok = await dialogo(
      context,
      'Nuevo examen',
      (actualizar) => [
        selectorAsignatura(asignatura, (v) => asignatura = v),
        campo('Qué entra (opcional)', (v) => titulo = v),
        ListTile(
          leading: const Icon(Icons.calendar_month),
          title: Text(fechaBonita(clave(fecha))),
          onTap: () async {
            final elegida = await showDatePicker(
              context: context,
              initialDate: fecha,
              firstDate: DateTime(2020),
              lastDate: DateTime(2100),
            );
            if (elegida != null) actualizar(() => fecha = elegida);
          },
        ),
      ],
    );
    if (!ok) return;
    almacen.cambiar(
      () =>
          almacen.examenes.add(Examen(asignatura, clave(fecha), titulo.trim())),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pasados =
        almacen.examenes.where((e) => diasEntre(hoy(), e.fecha) < 0).toList()
          ..sort((a, b) => b.fecha.compareTo(a.fecha));

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        heroTag: 'examen',
        onPressed: () => _nuevo(context),
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 90),
        children: [
          if (almacen.examenes.isEmpty) vacio('Apunta tu próximo examen'),
          for (final e in examenesProximos()) TarjetaExamen(e),
          if (pasados.isNotEmpty) vacio('Pasados'),
          for (final e in pasados) TarjetaExamen(e),
        ],
      ),
    );
  }
}
