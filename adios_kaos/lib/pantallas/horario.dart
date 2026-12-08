import 'package:material_ui/material_ui.dart';

import '../datos/almacen.dart';
import '../modelos/registros.dart';
import '../tema_girly.dart';
import '../widgets/comunes.dart';

class PantallaHorario extends StatelessWidget {
  const PantallaHorario({super.key});

  Future<void> _nuevaClase(BuildContext context) async {
    if (!hayAsignaturas(context)) return;
    var asignatura = almacen.asignaturas.first.id;
    var dia = 0;
    var inicio = const TimeOfDay(hour: 8, minute: 0);
    var duracion = 60;

    final ok = await dialogo(
      context,
      'Nueva clase',
      (actualizar) => [
        selectorAsignatura(asignatura, (v) => asignatura = v),
        DropdownButtonFormField<int>(
          initialValue: dia,
          decoration: const InputDecoration(labelText: 'Día'),
          items: [
            for (var i = 0; i < 5; i++)
              DropdownMenuItem(value: i, child: Text(diasSemana[i])),
          ],
          onChanged: (v) => dia = v!,
        ),
        ListTile(
          title: const Text('Empieza'),
          trailing: Text(hora(inicio.hour * 60 + inicio.minute)),
          onTap: () async {
            final elegida = await showTimePicker(
              context: context,
              initialTime: inicio,
            );
            if (elegida != null) actualizar(() => inicio = elegida);
          },
        ),
        DropdownButtonFormField<int>(
          initialValue: duracion,
          decoration: const InputDecoration(labelText: 'Duración'),
          items: [
            for (final m in [30, 45, 55, 60, 90, 120])
              DropdownMenuItem(value: m, child: Text('$m minutos')),
          ],
          onChanged: (v) => duracion = v!,
        ),
      ],
    );
    if (!ok) return;
    final minutos = inicio.hour * 60 + inicio.minute;
    almacen.cambiar(
      () => almacen.clases.add(
        Clase(asignatura, dia, minutos, minutos + duracion),
      ),
    );
  }

  Widget _celda(BuildContext context, List<Clase> clases) {
    return Expanded(
      child: Column(
        children: [
          for (final c in clases)
            GestureDetector(
              onLongPress: () async {
                if (await confirmar(context, '¿Borrar esta clase?')) {
                  almacen.cambiar(() => almacen.clases.remove(c));
                }
              },
              child: Container(
                width: double.infinity,
                height: 62,
                margin: const EdgeInsets.all(1.5),
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  // Versión pastel del color de la asignatura.
                  color: Color.lerp(
                    almacen.asignatura(c.asignatura).color,
                    Colors.white,
                    0.55,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      almacen.asignatura(c.asignatura).nombre,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: ciruela,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      almacen.asignatura(c.asignatura).profesor,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: ciruela, fontSize: 9),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final horas = almacen.clases.map((c) => c.inicio).toSet().toList()..sort();

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        heroTag: 'clase',
        onPressed: () => _nuevaClase(context),
        child: const Icon(Icons.add),
      ),
      body: almacen.clases.isEmpty
          ? Center(
              child: FilledButton(
                onPressed: almacen.cargarHorarioInicial,
                child: const Text('Cargar mi horario'),
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(4, 4, 4, 90),
              children: [
                Row(
                  children: [
                    const SizedBox(width: 40),
                    for (final d in ['LUN', 'MAR', 'MIÉ', 'JUE', 'VIE'])
                      Expanded(child: Center(child: Text(d))),
                  ],
                ),
                for (final h in horas)
                  Row(
                    children: [
                      SizedBox(
                        width: 40,
                        child: Text(
                          hora(h),
                          style: const TextStyle(fontSize: 11),
                        ),
                      ),
                      for (var dia = 0; dia < 5; dia++)
                        _celda(
                          context,
                          almacen.clases
                              .where((c) => c.dia == dia && c.inicio == h)
                              .toList(),
                        ),
                    ],
                  ),
                vacio('Mantén pulsada una clase para borrarla'),
              ],
            ),
    );
  }
}
