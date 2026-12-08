import 'package:material_ui/material_ui.dart';

import 'datos/almacen.dart';
import 'pantallas/pantalla_principal.dart';
import 'tema_girly.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  almacen.cargar();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adiós Kaos',
      debugShowCheckedModeBanner: false,
      theme: temaGirly(),
      home: const PantallaPrincipal(),
    );
  }
}
