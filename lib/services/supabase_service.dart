import 'package:supabase/supabase.dart';
import 'package:studyhub/config/supabase_config.dart';

class SupabaseService {
  late final SupabaseClient client;
  bool _conectado = false;

  void conectar() {
    SupabaseConfig.validate();

    client = SupabaseClient(SupabaseConfig.url, SupabaseConfig.key);

    _conectado = true;
    print('Cliente de Supabase inicializado.');
  }

  Future<void> obtenerEstudiantes() async {
    if (!_conectado) {
      throw StateError('Primero debes conectar con Supabase.');
    }

    try {
      final respuesta = await client.from('estudiantes').select();

      print('Estudiantes de la base de datos:');

      for (final estudiante in respuesta) {
        print(estudiante);
      }
    } on AuthException catch (e) {
      print('Error de autenticación: ${e.message}');
    } on PostgrestException catch (e) {
      print('Error de consulta: ${e.message}');
    } catch (e) {
      print('Error inesperado: $e');
    }
  }

  Future<void> cerrarConexion() async {
    if (_conectado) {
      await client.dispose();
      _conectado = false;
      print('Conexión cerrada.');
    }
  }
}
