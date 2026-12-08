import 'package:material_ui/material_ui.dart';

import 'diario.dart';
import 'gastos.dart';
import 'habitos.dart';
import 'notas.dart';

class PantallaMas extends StatelessWidget {
  const PantallaMas({super.key});

  Widget _opcion(
    BuildContext context,
    IconData icono,
    String titulo,
    Widget pantalla,
  ) => Card(
    child: ListTile(
      leading: Icon(icono),
      title: Text(titulo),
      trailing: const Icon(Icons.chevron_right),
      onTap: () =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => pantalla)),
    ),
  );

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(8),
    children: [
      _opcion(context, Icons.grade, 'Notas', const PantallaNotas()),
      _opcion(context, Icons.check_box, 'Hábitos', const PantallaHabitos()),
      _opcion(context, Icons.edit_note, 'Diario', const PantallaDiario()),
      _opcion(context, Icons.euro, 'Gastos', const PantallaGastos()),
    ],
  );
}
