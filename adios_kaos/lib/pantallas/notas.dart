import 'package:material_ui/material_ui.dart';

import '../datos/almacen.dart';
import '../modelos/registros.dart';
import '../widgets/comunes.dart';

class PantallaNotas extends StatefulWidget {
  const PantallaNotas({super.key});

  @override
  State<PantallaNotas> createState() => _PantallaNotasState();
}

class _PantallaNotasState extends State<PantallaNotas> {
  int _evaluacion = 1;

  Future<void> _nueva() async {
    if (!hayAsignaturas(context)) return;
    var asignatura = almacen.asignaturas.first.id;
    var texto = '';
    final ok = await dialogo(
      context,
      'Nota ($_evaluacionª evaluación)',
      (_) => [
        selectorAsignatura(asignatura, (v) => asignatura = v),
        campo(
          'Nota (0 a 10)',
          (v) => texto = v,
          teclado: const TextInputType.numberWithOptions(decimal: true),
        ),
      ],
    );
    if (!ok || !mounted) return;
    final valor = leerNumero(texto);
    if (valor == null || valor < 0 || valor > 10) {
      aviso(context, 'La nota debe estar entre 0 y 10');
      return;
    }
    almacen.cambiar(
      () => almacen.notas.add(Nota(asignatura, _evaluacion, valor)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notas')),
      floatingActionButton: FloatingActionButton(
        onPressed: _nueva,
        child: const Icon(Icons.add),
      ),
      body: ListenableBuilder(
        listenable: almacen,
        builder: (context, _) {
          final notas = almacen.notas
              .where((n) => n.evaluacion == _evaluacion)
              .toList();
          final media = mediaEvaluacion(almacen.notas, _evaluacion);
          return ListView(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 90),
            children: [
              Wrap(
                spacing: 8,
                children: [
                  for (var i = 1; i <= 3; i++)
                    ChoiceChip(
                      label: Text('$iª evaluación'),
                      selected: _evaluacion == i,
                      onSelected: (_) => setState(() => _evaluacion = i),
                    ),
                ],
              ),
              Card(
                child: ListTile(
                  title: const Text('Media'),
                  trailing: Text(
                    media == null ? '-' : numero(media),
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
              ),
              for (final n in notas)
                Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: almacen.asignatura(n.asignatura).color,
                    ),
                    title: Text(almacen.asignatura(n.asignatura).nombre),
                    trailing: Text(numero(n.valor)),
                    onLongPress: () async {
                      if (await confirmar(context, '¿Borrar esta nota?')) {
                        almacen.cambiar(() => almacen.notas.remove(n));
                      }
                    },
                  ),
                ),
              if (notas.isEmpty) vacio('Sin notas en esta evaluación'),
            ],
          );
        },
      ),
    );
  }
}
