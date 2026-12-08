// Clases de datos y cálculos. Dart puro, sin nada de pantalla.

String nuevoId() => DateTime.now().microsecondsSinceEpoch.toString();

class Clase {
  Clase(this.asignatura, this.dia, this.inicio, this.fin, {String? id})
    : id = id ?? '${nuevoId()}-$dia-$inicio';

  final String id;
  final String asignatura;
  final int dia; // 0 = lunes
  final int inicio; // minutos desde las 00:00
  final int fin;

  Map<String, dynamic> toJson() => {
    'id': id,
    'asignatura': asignatura,
    'dia': dia,
    'inicio': inicio,
    'fin': fin,
  };

  factory Clase.fromJson(Map<String, dynamic> j) =>
      Clase(j['asignatura'], j['dia'], j['inicio'], j['fin'], id: j['id']);
}

class Examen {
  Examen(this.asignatura, this.fecha, this.titulo, {String? id})
    : id = id ?? nuevoId();

  final String id;
  final String asignatura;
  final String fecha; // aaaa-mm-dd
  final String titulo;

  Map<String, dynamic> toJson() => {
    'id': id,
    'asignatura': asignatura,
    'fecha': fecha,
    'titulo': titulo,
  };

  factory Examen.fromJson(Map<String, dynamic> j) =>
      Examen(j['asignatura'], j['fecha'], j['titulo'], id: j['id']);
}

class Nota {
  Nota(this.asignatura, this.evaluacion, this.valor, {String? id})
    : id = id ?? nuevoId();

  final String id;
  final String asignatura;
  final int evaluacion;
  final double valor;

  Map<String, dynamic> toJson() => {
    'id': id,
    'asignatura': asignatura,
    'evaluacion': evaluacion,
    'valor': valor,
  };

  factory Nota.fromJson(Map<String, dynamic> j) => Nota(
    j['asignatura'],
    j['evaluacion'],
    (j['valor'] as num).toDouble(),
    id: j['id'],
  );
}

class Habito {
  Habito(this.nombre, {String? id, Set<String>? dias})
    : id = id ?? nuevoId(),
      dias = dias ?? {};

  final String id;
  final String nombre;
  final Set<String> dias; // fechas cumplidas

  Map<String, dynamic> toJson() => {
    'id': id,
    'nombre': nombre,
    'dias': dias.toList(),
  };

  factory Habito.fromJson(Map<String, dynamic> j) =>
      Habito(j['nombre'], id: j['id'], dias: Set<String>.from(j['dias']));
}

class Gasto {
  Gasto(this.concepto, this.importe, this.fecha, {String? id})
    : id = id ?? nuevoId();

  final String id;
  final String concepto;
  final double importe;
  final String fecha;

  Map<String, dynamic> toJson() => {
    'id': id,
    'concepto': concepto,
    'importe': importe,
    'fecha': fecha,
  };

  factory Gasto.fromJson(Map<String, dynamic> j) => Gasto(
    j['concepto'],
    (j['importe'] as num).toDouble(),
    j['fecha'],
    id: j['id'],
  );
}

// ---------- Fechas (en UTC para que el cambio de hora no afecte) ----------

String clave(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

DateTime deClave(String s) {
  final p = s.split('-').map(int.parse).toList();
  return DateTime.utc(p[0], p[1], p[2]);
}

String hoy() => clave(DateTime.now());

String sumarDias(String fecha, int n) =>
    clave(deClave(fecha).add(Duration(days: n)));

int diasEntre(String desde, String hasta) =>
    deClave(hasta).difference(deClave(desde)).inDays;

const diasSemana = [
  'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo', //
];

const meses = [
  'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio', 'julio', 'agosto', //
  'septiembre', 'octubre', 'noviembre', 'diciembre',
];

String fechaBonita(String s) {
  final d = deClave(s);
  return '${diasSemana[d.weekday - 1]}, ${d.day} de ${meses[d.month - 1]}';
}

String hora(int minutos) =>
    '${(minutos ~/ 60).toString().padLeft(2, '0')}:'
    '${(minutos % 60).toString().padLeft(2, '0')}';

// ---------- Cálculos ----------

String numero(double n) =>
    n.toStringAsFixed(2).replaceAll(RegExp(r'\.?0+$'), '').replaceAll('.', ',');

double? leerNumero(String texto) =>
    double.tryParse(texto.trim().replaceAll(',', '.'));

double? promedio(Iterable<double> valores) =>
    valores.isEmpty ? null : valores.reduce((a, b) => a + b) / valores.length;

/// Media de las medias de cada asignatura en una evaluación.
double? mediaEvaluacion(List<Nota> notas, int evaluacion) {
  final porAsignatura = <String, List<double>>{};
  for (final n in notas.where((n) => n.evaluacion == evaluacion)) {
    porAsignatura.putIfAbsent(n.asignatura, () => []).add(n.valor);
  }
  return promedio(porAsignatura.values.map((v) => promedio(v)!));
}

/// Días seguidos con al menos un hábito cumplido.
int racha(List<Habito> habitos, String fechaHoy) {
  bool cumplido(String d) => habitos.any((h) => h.dias.contains(d));
  var dia = cumplido(fechaHoy) ? fechaHoy : sumarDias(fechaHoy, -1);
  var total = 0;
  while (cumplido(dia)) {
    total++;
    dia = sumarDias(dia, -1);
  }
  return total;
}
