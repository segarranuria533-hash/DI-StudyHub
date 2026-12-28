import 'modelo_base.dart';

class Curso extends ModeloBase {
  String _nombre;
  String _descripcionCurso;
  int _duracion;
  int _maxEstudiantes;

  Curso({
    super.id,
    required String nombreCurso,
    required String descripcion,
    required int duracion,
    required int maxEstudiantes,
  }) : _nombre = '',
       _descripcionCurso = '',
       _duracion = duracion,
       _maxEstudiantes = maxEstudiantes {
    nombre = nombreCurso;
    descripcionCurso = descripcion;
    this.duracion = duracion;
    this.maxEstudiantes = maxEstudiantes;
  }

  // Getters y setters
  String get nombre => _nombre;

  set nombre(String valor) {
    if (valor.trim().isEmpty) {
      throw ArgumentError('El nombre del curso no puede estar vacío');
    }
    _nombre = valor.trim();
  }

  String get descripcionCurso => _descripcionCurso;

  set descripcionCurso(String valor) {
    _descripcionCurso = valor.trim();
  }

  int get duracion => _duracion;

  set duracion(int valor) {
    if (valor <= 0) {
      throw ArgumentError('La duración debe ser mayor que cero');
    }
    _duracion = valor;
  }

  int get maxEstudiantes => _maxEstudiantes;

  set maxEstudiantes(int valor) {
    if (valor <= 0) {
      throw ArgumentError('El máximo de estudiantes debe ser mayor que cero');
    }
    _maxEstudiantes = valor;
  }

  // Descripción del curso
  @override
  String descripcion() {
    return 'Curso: $_nombre - Duración: $_duracion horas';
  }

  // Convertir el objeto en un mapa para Supabase
  @override
  Map<String, dynamic> toMap() {
    final mapa = <String, dynamic>{
      'nombre': _nombre,
      'descripcion': _descripcionCurso,
      'duracion': _duracion,
      'max_estudiantes': _maxEstudiantes,
    };

    if (id != null) {
      mapa['id'] = id;
    }

    return mapa;
  }

  // Crear un curso a partir de los datos de Supabase
  factory Curso.fromMap(Map<String, dynamic> mapa) {
    return Curso(
      id: mapa['id'] as int?,
      nombreCurso: mapa['nombre'] as String,
      descripcion: mapa['descripcion'] as String? ?? '',
      duracion: mapa['duracion'] as int,
      maxEstudiantes: mapa['max_estudiantes'] as int,
    );
  }
}
