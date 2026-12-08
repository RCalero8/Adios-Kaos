import 'package:material_ui/material_ui.dart';

class Tema {
  Tema(this.numero, {this.estudiado = false});

  final int numero;
  bool estudiado;

  Map<String, dynamic> toJson() => {'numero': numero, 'estudiado': estudiado};

  factory Tema.fromJson(Map<String, dynamic> json) =>
      Tema(json['numero'], estudiado: json['estudiado']);
}

class Asignatura {
  Asignatura(this.nombre, this.color, {String? id, this.profesor = ''})
    : id = id ?? nombre;

  final String id;
  final String nombre;
  final String profesor;
  final Color color;
  final List<Tema> temas = [];

  void agregarTema() {
    final numero = temas.isEmpty ? 1 : temas.last.numero + 1;
    temas.add(Tema(numero));
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'nombre': nombre,
    'profesor': profesor,
    'color': color.toARGB32(),
    'temas': [for (final tema in temas) tema.toJson()],
  };

  // Los datos guardados con la versión anterior no tienen id ni profesor.
  factory Asignatura.fromJson(Map<String, dynamic> json) {
    final asignatura = Asignatura(
      json['nombre'],
      Color(json['color']),
      id: json['id'],
      profesor: json['profesor'] ?? '',
    );
    for (final tema in json['temas']) {
      asignatura.temas.add(Tema.fromJson(tema));
    }
    return asignatura;
  }
}
