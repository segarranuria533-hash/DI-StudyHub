import 'package:supabase/supabase.dart';
import 'package:studyhub/models/estudiante.dart';

class EstudianteRepository {
  final SupabaseClient client;

  EstudianteRepository(this.client);

  // CREATE: insertar un estudiante
  Future<void> insertar(Estudiante estudiante) async {
    final datos = estudiante.toMap()..remove('id');

    await client.from('estudiantes').insert(datos);
  }

  // UPDATE: modificar un estudiante
  Future<void> actualizar(Estudiante estudiante) async {
    if (estudiante.id == null) {
      throw ArgumentError('El estudiante necesita un ID.');
    }

    final datos = estudiante.toMap()..remove('id');

    await client.from('estudiantes').update(datos).eq('id', estudiante.id!);
  }

  // DELETE: eliminar un estudiante
  Future<void> eliminar(int id) async {
    await client.from('estudiantes').delete().eq('id', id);
  }

  // FILTER: buscar estudiantes por nombre
  Future<List<Estudiante>> buscarPorNombre(String nombre) async {
    final respuesta = await client
        .from('estudiantes')
        .select()
        .ilike('nombre', '%$nombre%');

    return respuesta.map((fila) => Estudiante.fromMap(fila)).toList();
  }

  // READ: obtener todos los estudiantes
  Future<List<Estudiante>> listar() async {
    final respuesta = await client
        .from('estudiantes')
        .select()
        .order('nombre', ascending: true);

    return respuesta.map((fila) => Estudiante.fromMap(fila)).toList();
  }

  // READ: buscar un estudiante por su ID
  Future<Estudiante?> obtenerPorId(int id) async {
    final respuesta = await client
        .from('estudiantes')
        .select()
        .eq('id', id)
        .maybeSingle();

    if (respuesta == null) {
      return null;
    }

    return Estudiante.fromMap(respuesta);
  }
}
