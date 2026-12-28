import 'package:studyhub/models/estudiante.dart';

void probarColecciones() {
  // 1. LIST: crear una lista de estudiantes
  final List<Estudiante> estudiantes = [
    Estudiante(
      id: 1,
      nombre: 'Laura',
      apellido: 'García',
      email: 'laura@gmail.com',
      fechaAlta: DateTime(2026, 12, 1),
    ),
    Estudiante(
      id: 2,
      nombre: 'Carlos',
      apellido: 'López',
      email: 'carlos@gmail.com',
      fechaAlta: DateTime(2026, 12, 2),
    ),
    Estudiante(
      id: 3,
      nombre: 'Marta',
      apellido: 'Sánchez',
      email: 'marta@gmail.com',
      fechaAlta: DateTime(2026, 12, 3),
    ),
  ];

  print('--- LISTA DE ESTUDIANTES ---');

  for (final estudiante in estudiantes) {
    print(estudiante.descripcion());
  }

  // 2. WHERE: filtrar estudiantes cuyo nombre empieza por L
  final estudiantesFiltrados = estudiantes
      .where((estudiante) => estudiante.nombre.startsWith('L'))
      .toList();

  print('\n--- FILTRAR ESTUDIANTES ---');

  for (final estudiante in estudiantesFiltrados) {
    print(estudiante.nombre);
  }

  // 3. MAP: transformar los nombres a mayúsculas
  final nombres = estudiantes
      .map((estudiante) => estudiante.nombre.toUpperCase())
      .toList();

  print('\n--- NOMBRES EN MAYÚSCULAS ---');
  print(nombres);

  // 4. SORT: ordenar estudiantes por apellido
  estudiantes.sort((a, b) => a.apellido.compareTo(b.apellido));

  print('\n--- ESTUDIANTES ORDENADOS ---');

  for (final estudiante in estudiantes) {
    print('${estudiante.apellido}, ${estudiante.nombre}');
  }

  // 5. MAP: relacionar el ID con el nombre
  final Map<int, String> estudiantesPorId = {
    for (final estudiante in estudiantes) estudiante.id!: estudiante.nombre,
  };

  print('\n--- MAPA DE ESTUDIANTES ---');
  print(estudiantesPorId);

  // 6. SET: almacenar emails sin duplicados
  final Set<String> emails = {};

  emails.add('laura@gmail.com');
  emails.add('carlos@gmail.com');
  emails.add('laura@gmail.com');
  emails.add('marta@gmail.com');

  print('\n--- SET DE EMAILS ---');
  print(emails);

  // 7. FOLD: calcular la media de las notas
  final List<double> notas = [8.5, 7.0, 9.2];

  final suma = notas.fold<double>(0, (acumulado, nota) => acumulado + nota);

  final media = suma / notas.length;

  print('\n--- ESTADÍSTICAS ---');
  print('Suma de notas: $suma');
  print('Media de notas: ${media.toStringAsFixed(2)}');
}
