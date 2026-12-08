import 'package:material_ui/material_ui.dart';

import '../datos/almacen.dart';

/// Diálogo con Cancelar y Guardar. Devuelve true si se pulsa Guardar.
Future<bool> dialogo(
  BuildContext context,
  String titulo,
  List<Widget> Function(StateSetter actualizar) campos,
) async {
  final guardar = await showDialog<bool>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, actualizar) => AlertDialog(
        title: Text(titulo),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: campos(actualizar),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Guardar'),
          ),
        ],
      ),
    ),
  );
  return guardar == true;
}

Future<bool> confirmar(BuildContext context, String mensaje) async {
  final si = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      content: Text(mensaje),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('No'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Sí, borrar'),
        ),
      ],
    ),
  );
  return si == true;
}

void aviso(BuildContext context, String mensaje) =>
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(mensaje)));

bool hayAsignaturas(BuildContext context) {
  if (almacen.asignaturas.isNotEmpty) return true;
  aviso(context, 'Crea primero una asignatura en Temas');
  return false;
}

Widget selectorAsignatura(String actual, ValueChanged<String> alCambiar) =>
    DropdownButtonFormField<String>(
      initialValue: actual,
      decoration: const InputDecoration(labelText: 'Asignatura'),
      items: [
        for (final a in almacen.asignaturas)
          DropdownMenuItem(value: a.id, child: Text(a.nombre)),
      ],
      onChanged: (valor) => alCambiar(valor!),
    );

Widget campo(
  String etiqueta,
  ValueChanged<String> alCambiar, {
  TextInputType? teclado,
}) => TextField(
  decoration: InputDecoration(labelText: etiqueta),
  keyboardType: teclado,
  onChanged: alCambiar,
);

Widget vacio(String mensaje) => Padding(
  padding: const EdgeInsets.all(24),
  child: Center(child: Text(mensaje, textAlign: TextAlign.center)),
);
