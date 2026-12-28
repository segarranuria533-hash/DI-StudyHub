import 'dart:io';

class SupabaseConfig {
  static String get url => Platform.environment['SUPABASE_URL'] ?? '';

  static String get key => Platform.environment['SUPABASE_KEY'] ?? '';

  static void validate() {
    if (url.isEmpty || key.isEmpty) {
      throw StateError('Faltan la URL o la clave de Supabase.');
    }
  }
}
