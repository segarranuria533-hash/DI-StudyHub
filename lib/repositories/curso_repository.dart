import 'package:supabase/supabase.dart';
import 'package:studyhub/models/curso.dart';

class CursoRepository {
  final SupabaseClient client;

  CursoRepository(this.client);

  // CREATE: insertar un curso
  Future<void> insertar(Curso curso) async {
    final datos = curso.toMap()..remove('id');

    await client.from('cursos').insert(datos);
  }

  // READ: listar todos los cursos
  Future<List<Curso>> listar() async {
    final respuesta = await client
        .from('cursos')
        .select()
        .order('nombre', ascending: true);

    return respuesta.map((fila) => Curso.fromMap(fila)).toList();
  }

  // READ: buscar curso por ID
  Future<Curso?> obtenerPorId(int id) async {
    final respuesta = await client
        .from('cursos')
        .select()
        .eq('id', id)
        .maybeSingle();

    if (respuesta == null) {
      return null;
    }

    return Curso.fromMap(respuesta);
  }

  // UPDATE: modificar un curso
  Future<void> actualizar(Curso curso) async {
    if (curso.id == null) {
      throw ArgumentError('El curso necesita un ID.');
    }

    final datos = curso.toMap()..remove('id');

    await client.from('cursos').update(datos).eq('id', curso.id!);
  }

  // DELETE: eliminar un curso
  Future<void> eliminar(int id) async {
    await client.from('cursos').delete().eq('id', id);
  }

  // FILTER: buscar cursos por nombre
  Future<List<Curso>> buscarPorNombre(String nombre) async {
    final respuesta = await client
        .from('cursos')
        .select()
        .ilike('nombre', '%$nombre%');

    return respuesta.map((fila) => Curso.fromMap(fila)).toList();
  }

  // FILTER: buscar cursos por duración mínima
  Future<List<Curso>> buscarPorDuracionMinima(int horas) async {
    final respuesta = await client
        .from('cursos')
        .select()
        .gte('duracion', horas)
        .order('duracion', ascending: true);

    return respuesta.map((fila) => Curso.fromMap(fila)).toList();
  }

  // ORDER: listar cursos por duración ascendente o descendente
  Future<List<Curso>> listarPorDuracion({bool ascendente = true}) async {
    final respuesta = await client
        .from('cursos')
        .select()
        .order('duracion', ascending: ascendente);

    return respuesta.map((fila) => Curso.fromMap(fila)).toList();
  }
}
