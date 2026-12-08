import 'package:material_ui/material_ui.dart';

import '../datos/almacen.dart';
import '../modelos/registros.dart';
import '../widgets/comunes.dart';

class PantallaGastos extends StatelessWidget {
  const PantallaGastos({super.key});

  Future<void> _nuevo(BuildContext context) async {
    var concepto = '';
    var texto = '';
    final ok = await dialogo(
      context,
      'Nuevo gasto',
      (_) => [
        campo('Concepto', (v) => concepto = v),
        campo(
          'Importe (€)',
          (v) => texto = v,
          teclado: const TextInputType.numberWithOptions(decimal: true),
        ),
      ],
    );
    if (!ok || !context.mounted) return;
    final importe = leerNumero(texto);
    if (concepto.trim().isEmpty || importe == null || importe <= 0) {
      aviso(context, 'Escribe un concepto y un importe válido');
      return;
    }
    almacen.cambiar(
      () => almacen.gastos.add(Gasto(concepto.trim(), importe, hoy())),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gastos')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _nuevo(context),
        child: const Icon(Icons.add),
      ),
      body: ListenableBuilder(
        listenable: almacen,
        builder: (context, _) {
          final mes = hoy().substring(0, 7);
          final total = almacen.gastos
              .where((g) => g.fecha.startsWith(mes))
              .fold(0.0, (suma, g) => suma + g.importe);
          return ListView(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 90),
            children: [
              Card(
                child: ListTile(
                  title: const Text('Este mes'),
                  trailing: Text(
                    '${numero(total)} €',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
              ),
              for (final g in almacen.gastos.reversed)
                Card(
                  child: ListTile(
                    title: Text(g.concepto),
                    subtitle: Text(fechaBonita(g.fecha)),
                    trailing: Text('${numero(g.importe)} €'),
                    onLongPress: () async {
                      if (await confirmar(context, '¿Borrar este gasto?')) {
                        almacen.cambiar(() => almacen.gastos.remove(g));
                      }
                    },
                  ),
                ),
              if (almacen.gastos.isEmpty) vacio('Nada apuntado'),
            ],
          );
        },
      ),
    );
  }
}
