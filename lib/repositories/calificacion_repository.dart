import 'package:supabase/supabase.dart';
import 'package:studyhub/models/calificacion.dart';

class CalificacionRepository {
  final SupabaseClient client;

  CalificacionRepository(this.client);

  // CREATE: insertar una calificación
  Future<void> insertar(Calificacion calificacion) async {
    final datos = calificacion.toMap()..remove('id');

    await client.from('calificaciones').insert(datos);
  }

  // READ: listar todas las calificaciones
  Future<List<Calificacion>> listar() async {
    final respuesta = await client
        .from('calificaciones')
        .select()
        .order('nota', ascending: false);

    return respuesta.map((fila) => Calificacion.fromMap(fila)).toList();
  }

  // READ: buscar calificación por ID
  Future<Calificacion?> obtenerPorId(int id) async {
    final respuesta = await client
        .from('calificaciones')
        .select()
        .eq('id', id)
        .maybeSingle();

    if (respuesta == null) {
      return null;
    }

    return Calificacion.fromMap(respuesta);
  }

  // UPDATE: modificar una calificación
  Future<void> actualizar(Calificacion calificacion) async {
    if (calificacion.id == null) {
      throw ArgumentError('La calificación necesita un ID.');
    }

    final datos = calificacion.toMap()..remove('id');

    await client
        .from('calificaciones')
        .update(datos)
        .eq('id', calificacion.id!);
  }

  // DELETE: eliminar una calificación
  Future<void> eliminar(int id) async {
    await client.from('calificaciones').delete().eq('id', id);
  }

  // FILTER: buscar calificaciones por matrícula
  Future<List<Calificacion>> buscarPorMatricula(int matriculaId) async {
    final respuesta = await client
        .from('calificaciones')
        .select()
        .eq('matricula_id', matriculaId);

    return respuesta.map((fila) => Calificacion.fromMap(fila)).toList();
  }

  // FILTER: buscar calificaciones por nota mínima
  Future<List<Calificacion>> buscarPorNotaMinima(double nota) async {
    final respuesta = await client
        .from('calificaciones')
        .select()
        .gte('nota', nota)
        .order('nota', ascending: false);

    return respuesta.map((fila) => Calificacion.fromMap(fila)).toList();
  }

  // FILTER: buscar calificaciones por matrícula y nota mínima
  Future<List<Calificacion>> buscarPorMatriculaYNotaMinima(
    int matriculaId,
    double notaMinima,
  ) async {
    final respuesta = await client
        .from('calificaciones')
        .select()
        .eq('matricula_id', matriculaId)
        .gte('nota', notaMinima)
        .order('nota', ascending: false);

    return respuesta.map((fila) => Calificacion.fromMap(fila)).toList();
  }

  // STATISTICS: calcular la nota media
  Future<double> calcularNotaMedia() async {
    final respuesta = await client.from('calificaciones').select('nota');

    if (respuesta.isEmpty) {
      return 0;
    }

    final suma = respuesta.fold<double>(
      0,
      (total, fila) => total + (fila['nota'] as num).toDouble(),
    );

    return suma / respuesta.length;
  }

  //  calcular el porcentaje de aprobados
  Future<double> calcularPorcentajeAprobados() async {
    final respuesta = await client.from('calificaciones').select('nota');

    if (respuesta.isEmpty) {
      return 0;
    }

    final aprobados = respuesta
        .where((fila) => (fila['nota'] as num) >= 5)
        .length;

    return (aprobados / respuesta.length) * 100;
  }

  //  determinar si una matrícula está aprobada
  Future<String> determinarEstado(int matriculaId) async {
    final media = await calcularMediaPonderada(matriculaId);

    return media >= 5 ? 'Aprobado' : 'Suspenso';
  }

  // calcular la media ponderada
  Future<double> calcularMediaPonderada(int matriculaId) async {
    if (matriculaId <= 0) {
      throw ArgumentError('El ID de matrícula debe ser positivo.');
    }

    final calificaciones = await buscarPorMatricula(matriculaId);

    if (calificaciones.isEmpty) {
      throw StateError('La matrícula no tiene calificaciones.');
    }

    final totalPonderacion = calificaciones.fold<double>(
      0,
      (total, c) => total + c.ponderacion,
    );

    if ((totalPonderacion - 100).abs() > 0.01) {
      throw StateError(
        'Las ponderaciones deben sumar 100 %. '
        'Total actual: $totalPonderacion %',
      );
    }

    final media = calificaciones.fold<double>(
      0,
      (total, c) => total + c.calcularNotaPonderada(),
    );

    return media;
  }

  // generar clasificación de estudiantes
  Future<List<Map<String, dynamic>>> generarClasificacion() async {
    final matriculas = await client
        .from('matriculas')
        .select('id, estudiante_id');

    final estudiantes = await client
        .from('estudiantes')
        .select('id, nombre, apellido');

    final mapaEstudiantes = <int, Map<String, dynamic>>{};

    for (final estudiante in estudiantes) {
      mapaEstudiantes[estudiante['id'] as int] = estudiante;
    }

    final clasificacion = <Map<String, dynamic>>[];

    for (final matricula in matriculas) {
      final matriculaId = matricula['id'] as int;
      final estudianteId = matricula['estudiante_id'] as int;

      final estudiante = mapaEstudiantes[estudianteId];

      if (estudiante == null) {
        continue;
      }

      final calificaciones = await buscarPorMatricula(matriculaId);

      // Excluir matrículas sin calificaciones
      if (calificaciones.isEmpty) {
        continue;
      }

      final media = await calcularMediaPonderada(matriculaId);

      clasificacion.add({
        'matricula_id': matriculaId,
        'estudiante': '${estudiante['nombre']} ${estudiante['apellido']}',
        'media': media,
        'estado': media >= 5 ? 'Aprobado' : 'Suspenso',
      });
    }

    clasificacion.sort(
      (a, b) => (b['media'] as double).compareTo(a['media'] as double),
    );

    return clasificacion;
  }
}
