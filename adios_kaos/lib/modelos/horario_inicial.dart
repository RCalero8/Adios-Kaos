// Horario copiado de la imagen. Cada fila es una hora, de lunes a viernes.

const asignaturasIniciales = <String, (String, int)>{
  'SGE': ('Ángel Naranjo', 0xFFE9C46A),
  'OPT': ('Ángel Naranjo', 0xFFFF5FB7),
  'IPE II': ('Antonio Jesús Casanova', 0xFFFFB84D),
  'PMDM': ('Miguel Campos', 0xFF6A3FE0),
  'ING': ('Enrique Juan Hinojosa', 0xFF52B27C),
  'DI': ('Miguel Campos', 0xFF5BB0FF),
  'AD': ('Luis Miguel López', 0xFFE5505F),
  'FOP': ('Fernando Fanegas', 0xFF8A5CF6),
  'PI': ('Miguel Campos', 0xFFEF8A62),
  'PSP': ('Luis Miguel López', 0xFF7B93F0),
};

// (hora de inicio en minutos, asignaturas de lunes a viernes)
const horarioInicial = <(int, List<String>)>[
  (8 * 60, ['SGE', 'OPT', 'SGE', 'SGE', 'OPT']),
  (9 * 60, ['IPE II', 'PMDM', 'ING', 'ING', 'DI']),
  (10 * 60, ['AD', 'FOP', 'OPT', 'AD', 'PMDM']),
  (11 * 60 + 30, ['PMDM', 'AD', 'IPE II', 'DI', 'PSP']),
  (12 * 60 + 30, ['PSP', 'SGE', 'PI', 'IPE II', 'PI']),
  (13 * 60 + 30, ['DI', 'DI', 'PSP', 'DI', 'AD']),
];
