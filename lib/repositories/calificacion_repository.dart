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

  // STATISTICS: calcular el porcentaje de aprobados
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
}
