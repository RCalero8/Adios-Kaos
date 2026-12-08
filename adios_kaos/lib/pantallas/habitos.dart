import 'package:material_ui/material_ui.dart';

import '../datos/almacen.dart';
import '../modelos/registros.dart';
import '../widgets/comunes.dart';

class PantallaHabitos extends StatelessWidget {
  const PantallaHabitos({super.key});

  Future<void> _nuevo(BuildContext context) async {
    var nombre = '';
    final ok = await dialogo(
      context,
      'Nuevo hábito',
      (_) => [campo('Nombre', (v) => nombre = v)],
    );
    if (!ok || nombre.trim().isEmpty) return;
    almacen.cambiar(() => almacen.habitos.add(Habito(nombre.trim())));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hábitos')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _nuevo(context),
        child: const Icon(Icons.add),
      ),
      body: ListenableBuilder(
        listenable: almacen,
        builder: (context, _) {
          final fecha = hoy();
          final lunes = sumarDias(fecha, 1 - deClave(fecha).weekday);
          return ListView(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 90),
            children: [
              Text(
                'Racha: ${racha(almacen.habitos, fecha)}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              if (almacen.habitos.isEmpty)
                vacio('Por ejemplo: leer, dormir 8 horas, repasar'),
              for (final h in almacen.habitos)
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        title: Text(h.nombre),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () async {
                            if (await confirmar(
                              context,
                              '¿Borrar este hábito?',
                            )) {
                              almacen.cambiar(() => almacen.habitos.remove(h));
                            }
                          },
                        ),
                      ),
                      Row(
                        children: [
                          for (var i = 0; i < 7; i++)
                            Expanded(
                              child: Column(
                                children: [
                                  Text('LMXJVSD'[i]),
                                  Checkbox(
                                    value: h.dias.contains(sumarDias(lunes, i)),
                                    // Los días futuros no se pueden marcar.
                                    onChanged:
                                        diasEntre(fecha, sumarDias(lunes, i)) >
                                            0
                                        ? null
                                        : (v) => almacen.cambiar(() {
                                            final d = sumarDias(lunes, i);
                                            v == true
                                                ? h.dias.add(d)
                                                : h.dias.remove(d);
                                          }),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
