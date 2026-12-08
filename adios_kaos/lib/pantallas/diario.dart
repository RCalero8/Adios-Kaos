import 'package:material_ui/material_ui.dart';

import '../datos/almacen.dart';
import '../modelos/registros.dart';

class PantallaDiario extends StatefulWidget {
  const PantallaDiario({super.key});

  @override
  State<PantallaDiario> createState() => _PantallaDiarioState();
}

class _PantallaDiarioState extends State<PantallaDiario> {
  String _dia = hoy();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Diario')),
      body: ListenableBuilder(
        listenable: almacen,
        builder: (context, _) {
          final otros = almacen.diario.keys.where((d) => d != _dia).toList()
            ..sort((a, b) => b.compareTo(a));
          return ListView(
            padding: const EdgeInsets.all(12),
            children: [
              Text(
                fechaBonita(_dia),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              TextFormField(
                key: ValueKey(_dia),
                initialValue: almacen.diario[_dia] ?? '',
                minLines: 5,
                maxLines: null,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: '¿Qué tal ha ido?',
                ),
                onChanged: (texto) => almacen.cambiar(() {
                  if (texto.trim().isEmpty) {
                    almacen.diario.remove(_dia);
                  } else {
                    almacen.diario[_dia] = texto;
                  }
                }),
              ),
              if (_dia != hoy())
                TextButton(
                  onPressed: () => setState(() => _dia = hoy()),
                  child: const Text('Volver a hoy'),
                ),
              for (final d in otros)
                Card(
                  child: ListTile(
                    title: Text(fechaBonita(d)),
                    subtitle: Text(
                      almacen.diario[d]!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () => setState(() => _dia = d),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
