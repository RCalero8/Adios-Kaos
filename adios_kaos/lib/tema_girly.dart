import 'package:material_ui/material_ui.dart';

// Cambia estos colores para personalizar toda la app.
const rosa = Color(0xFFE85D9E);
const rosaClaro = Color(0xFFFFD6E8);
const lila = Color(0xFFE9D8FF);
const fondo = Color(0xFFFFF5F9);
const ciruela = Color(0xFF5B2A4A);

ThemeData temaGirly() {
  final colores = ColorScheme.fromSeed(seedColor: rosa).copyWith(
    primary: rosa,
    onPrimary: Colors.white,
    surface: fondo,
    onSurface: ciruela,
  );
  final redondo = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(22),
  );

  return ThemeData(
    colorScheme: colores,
    fontFamily: 'casual',
    scaffoldBackgroundColor: fondo,
    appBarTheme: const AppBarThemeData(
      backgroundColor: rosaClaro,
      foregroundColor: ciruela,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(color: Colors.white, elevation: 2, shape: redondo),
    dialogTheme: DialogThemeData(backgroundColor: fondo, shape: redondo),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: rosa,
      foregroundColor: Colors.white,
      shape: CircleBorder(),
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: rosaClaro,
      indicatorColor: Colors.white,
    ),
    chipTheme: const ChipThemeData(
      backgroundColor: lila,
      shape: StadiumBorder(),
      side: BorderSide.none,
    ),
  );
}
