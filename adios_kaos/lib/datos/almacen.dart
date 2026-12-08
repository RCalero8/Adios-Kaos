import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../modelos/asignatura.dart';
import '../modelos/horario_inicial.dart';
import '../modelos/registros.dart';

/// Todos los datos de la app en un solo sitio.
class Almacen extends ChangeNotifier {
  final _prefs = SharedPreferencesAsync();
  bool cargando = true;

  final List<Asignatura> asignaturas = [];
  final List<Clase> clases = [];
  final List<Examen> examenes = [];
  final List<Nota> notas = [];
  final List<Habito> habitos = [];
  final List<Gasto> gastos = [];
  final Map<String, String> diario = {};

  Future<void> cargar() async {
    final textoAsignaturas = await _prefs.getString('asignaturas');
    final textoResto = await _prefs.getString('resto');

    if (textoAsignaturas != null) {
      for (final j in jsonDecode(textoAsignaturas)) {
        asignaturas.add(Asignatura.fromJson(j));
      }
    }
    if (textoResto != null) {
      final r = jsonDecode(textoResto);
      for (final j in r['clases']) {
        clases.add(Clase.fromJson(j));
      }
      for (final j in r['examenes']) {
        examenes.add(Examen.fromJson(j));
      }
      for (final j in r['notas']) {
        notas.add(Nota.fromJson(j));
      }
      for (final j in r['habitos']) {
        habitos.add(Habito.fromJson(j));
      }
      for (final j in r['gastos']) {
        gastos.add(Gasto.fromJson(j));
      }
      diario.addAll(Map<String, String>.from(r['diario']));
    }

    cargando = false;
    notifyListeners();
  }

  /// Aplica un cambio, redibuja y guarda.
  void cambiar(VoidCallback cambio) {
    cambio();
    notifyListeners();
    _prefs.setString(
      'asignaturas',
      jsonEncode([for (final a in asignaturas) a.toJson()]),
    );
    _prefs.setString(
      'resto',
      jsonEncode({
        'clases': [for (final x in clases) x.toJson()],
        'examenes': [for (final x in examenes) x.toJson()],
        'notas': [for (final x in notas) x.toJson()],
        'habitos': [for (final x in habitos) x.toJson()],
        'gastos': [for (final x in gastos) x.toJson()],
        'diario': diario,
      }),
    );
  }

  Asignatura asignatura(String id) => asignaturas.firstWhere(
    (a) => a.id == id,
    orElse: () => Asignatura('?', Colors.grey),
  );

  void borrarAsignatura(Asignatura a) => cambiar(() {
    asignaturas.remove(a);
    clases.removeWhere((x) => x.asignatura == a.id);
    examenes.removeWhere((x) => x.asignatura == a.id);
    notas.removeWhere((x) => x.asignatura == a.id);
  });

  void cargarHorarioInicial() => cambiar(() {
    final ids = <String, String>{};
    for (final entrada in asignaturasIniciales.entries) {
      final nombre = entrada.key;
      final (profesor, color) = entrada.value;
      // Si ya habías creado la asignatura, se aprovecha.
      final existente = asignaturas.where(
        (a) => a.nombre.toLowerCase() == nombre.toLowerCase(),
      );
      if (existente.isNotEmpty) {
        ids[nombre] = existente.first.id;
      } else {
        final nueva = Asignatura(
          nombre,
          Color(color),
          id: '${nuevoId()}-$nombre',
          profesor: profesor,
        );
        asignaturas.add(nueva);
        ids[nombre] = nueva.id;
      }
    }
    for (final (inicio, fila) in horarioInicial) {
      for (var dia = 0; dia < fila.length; dia++) {
        clases.add(Clase(ids[fila[dia]]!, dia, inicio, inicio + 60));
      }
    }
  });
}

final almacen = Almacen();
