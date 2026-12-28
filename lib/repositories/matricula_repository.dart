import 'package:supabase/supabase.dart';
import 'package:studyhub/models/matricula.dart';

class MatriculaRepository {
  final SupabaseClient client;

  MatriculaRepository(this.client);

  // CREATE: insertar una matrícula
  Future<void> insertar(Matricula matricula) async {
    final datos = matricula.toMap()..remove('id');

    await client.from('matriculas').insert(datos);
  }

  // READ: listar todas las matrículas
  Future<List<Matricula>> listar() async {
    final respuesta = await client
        .from('matriculas')
        .select()
        .order('fecha_matricula', ascending: true);

    return respuesta.map((fila) => Matricula.fromMap(fila)).toList();
  }

  // READ: buscar matrícula por ID
  Future<Matricula?> obtenerPorId(int id) async {
    final respuesta = await client
        .from('matriculas')
        .select()
        .eq('id', id)
        .maybeSingle();

    if (respuesta == null) {
      return null;
    }

    return Matricula.fromMap(respuesta);
  }

  // UPDATE: modificar una matrícula
  Future<void> actualizar(Matricula matricula) async {
    if (matricula.id == null) {
      throw ArgumentError('La matrícula necesita un ID.');
    }

    final datos = matricula.toMap()..remove('id');

    await client.from('matriculas').update(datos).eq('id', matricula.id!);
  }

  // DELETE: eliminar una matrícula
  Future<void> eliminar(int id) async {
    await client.from('matriculas').delete().eq('id', id);
  }

  // FILTER: buscar matrículas por estudiante
  Future<List<Matricula>> buscarPorEstudiante(int estudianteId) async {
    final respuesta = await client
        .from('matriculas')
        .select()
        .eq('estudiante_id', estudianteId);

    return respuesta.map((fila) => Matricula.fromMap(fila)).toList();
  }

  // FILTER: buscar matrículas por estado
  Future<List<Matricula>> buscarPorEstado(String estado) async {
    final respuesta = await client
        .from('matriculas')
        .select()
        .eq('estado', estado.toLowerCase());

    return respuesta.map((fila) => Matricula.fromMap(fila)).toList();
  }

  // JOIN: consultar matrículas junto con el curso relacionado
  Future<List<Map<String, dynamic>>> listarConCursos() async {
    final respuesta = await client
        .from('matriculas')
        .select('id, estudiante_id, estado, cursos(nombre)');

    return List<Map<String, dynamic>>.from(respuesta);
  }

  // STATISTICS: contar el total de matrículas
  Future<int> contarMatriculas() async {
    final respuesta = await client.from('matriculas').count();

    return respuesta;
  }
}
