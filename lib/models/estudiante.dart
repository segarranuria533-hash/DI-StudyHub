import 'modelo_base.dart';

class Estudiante extends ModeloBase {
  String _nombre;
  String _apellido;
  String _email;
  DateTime fechaAlta;

  Estudiante({
    super.id,
    required String nombre,
    required String apellido,
    required String email,
    required this.fechaAlta,
  }) : _nombre = '',
       _apellido = '',
       _email = '' {
    this.nombre = nombre;
    this.apellido = apellido;
    this.email = email;
  }

  // Getters y setters
  String get nombre => _nombre;

  set nombre(String valor) {
    if (valor.trim().isEmpty) {
      throw ArgumentError('El nombre no puede estar vacío');
    }
    _nombre = valor.trim();
  }

  String get apellido => _apellido;

  set apellido(String valor) {
    if (valor.trim().isEmpty) {
      throw ArgumentError('El apellido no puede estar vacío');
    }
    _apellido = valor.trim();
  }

  String get email => _email;

  set email(String valor) {
    if (!valor.contains('@') || !valor.contains('.')) {
      throw ArgumentError('El email no es válido');
    }
    _email = valor.trim();
  }

  // Descripción del estudiante
  @override
  String descripcion() {
    return 'Estudiante: $_nombre $_apellido - $_email';
  }

  // Convertir el objeto en un mapa para Supabase
  @override
  Map<String, dynamic> toMap() {
    final mapa = <String, dynamic>{
      'nombre': _nombre,
      'apellido': _apellido,
      'email': _email,
      'fecha_alta': fechaAlta.toIso8601String().split('T').first,
    };

    if (id != null) {
      mapa['id'] = id;
    }

    return mapa;
  }

  // Crear un estudiante a partir de los datos de Supabase
  factory Estudiante.fromMap(Map<String, dynamic> mapa) {
    return Estudiante(
      id: mapa['id'] as int?,
      nombre: mapa['nombre'] as String,
      apellido: mapa['apellido'] as String,
      email: mapa['email'] as String,
      fechaAlta: DateTime.parse(mapa['fecha_alta'].toString()),
    );
  }
}
