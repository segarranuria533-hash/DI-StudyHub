import 'package:studyhub/models/modelo_base.dart';
import 'package:studyhub/models/estudiante.dart';
import 'package:studyhub/models/curso.dart';
import 'package:studyhub/models/matricula.dart';
import 'package:studyhub/models/calificacion.dart';
import 'package:studyhub/services/colecciones.dart';
import 'package:studyhub/services/supabase_service.dart';
import 'package:studyhub/repositories/estudiante_repository.dart';
import 'package:studyhub/menu/menu_estudiantes.dart';
import 'package:studyhub/menu/menu_principal.dart';
import 'package:studyhub/repositories/curso_repository.dart';
import 'package:studyhub/menu/menu_cursos.dart';
import 'package:studyhub/repositories/matricula_repository.dart';
import 'package:studyhub/menu/menu_matriculas.dart';
import 'package:studyhub/repositories/calificacion_repository.dart';
import 'package:studyhub/menu/menu_calificaciones.dart';

Future<void> main() async {
  final supabase = SupabaseService();

  // Conexión con Supabase
  supabase.conectar();

  // Crear un estudiante
  final estudiante = Estudiante(
    id: 1,
    nombre: 'Laura',
    apellido: 'García',
    email: 'laura@gmail.com',
    fechaAlta: DateTime(2026, 12, 1),
  );

  // Crear un curso
  final curso = Curso(
    id: 1,
    nombreCurso: 'Desarrollo de Aplicaciones',
    descripcion: 'Curso de programación',
    duracion: 200,
    maxEstudiantes: 30,
  );

  // Crear una matrícula
  final matricula = Matricula(
    id: 1,
    estudianteId: 1,
    cursoId: 1,
    fechaMatricula: DateTime(2026, 12, 1),
    estado: 'activa',
  );

  // Crear una calificación
  final calificacion = Calificacion(
    id: 1,
    matriculaId: 1,
    nombreEvaluacion: 'Examen final',
    nota: 8.5,
    ponderacion: 100,
  );

  // Polimorfismo
  final List<ModeloBase> modelos = [estudiante, curso, matricula, calificacion];

  print('--- DESCRIPCIÓN DE LOS MODELOS ---');

  for (final modelo in modelos) {
    print(modelo.descripcion());
  }

  print('\n--- CONVERSIÓN A MAPAS ---');
  print(estudiante.toMap());
  print(curso.toMap());
  print(matricula.toMap());
  print(calificacion.toMap());

  print('\n--- RECUPERACIÓN DESDE MAPAS ---');

  final estudianteRecuperado = Estudiante.fromMap(estudiante.toMap());

  print(estudianteRecuperado.descripcion());

  print('\n--- NOTA PONDERADA ---');
  print(calificacion.calcularNotaPonderada());

  print('\n--- COLECCIONES ---');
  probarColecciones();

  // Conectar el menú con Supabase
  final repositorioEstudiantes = EstudianteRepository(supabase.client);
  final menuEstudiantes = MenuEstudiantes(repositorioEstudiantes);

  final repositorioCursos = CursoRepository(supabase.client);
  final menuCursos = MenuCursos(repositorioCursos);

  final repositorioMatriculas = MatriculaRepository(supabase.client);
  final menuMatriculas = MenuMatriculas(repositorioMatriculas);

  final repositorioCalificaciones = CalificacionRepository(supabase.client);

  final menuCalificaciones = MenuCalificaciones(repositorioCalificaciones);
  final menuPrincipal = MenuPrincipal(
    menuEstudiantes,
    menuCursos,
    menuMatriculas,
    menuCalificaciones,
  );

  // Mostrar el menú principal
  await menuPrincipal.mostrar();

  // Cerrar conexión
  await supabase.cerrarConexion();
}
