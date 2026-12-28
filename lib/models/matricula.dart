import 'modelo_base.dart';

class Matricula extends ModeloBase {
  int _estudianteId;
  int _cursoId;
  DateTime _fechaMatricula;
  String _estado;

  Matricula({
    super.id,
    required int estudianteId,
    required int cursoId,
    required DateTime fechaMatricula,
    required String estado,
  }) : _estudianteId = estudianteId,
       _cursoId = cursoId,
       _fechaMatricula = fechaMatricula,
       _estado = '' {
    this.estudianteId = estudianteId;
    this.cursoId = cursoId;
    this.fechaMatricula = fechaMatricula;
    this.estado = estado;
  }

  int get estudianteId => _estudianteId;

  set estudianteId(int valor) {
    if (valor <= 0) {
      throw ArgumentError('El ID del estudiante debe ser positivo');
    }
    _estudianteId = valor;
  }

  int get cursoId => _cursoId;

  set cursoId(int valor) {
    if (valor <= 0) {
      throw ArgumentError('El ID del curso debe ser positivo');
    }
    _cursoId = valor;
  }

  DateTime get fechaMatricula => _fechaMatricula;

  set fechaMatricula(DateTime valor) {
    if (valor.isAfter(DateTime.now())) {
      throw ArgumentError('La fecha de matrícula no puede ser futura');
    }
    _fechaMatricula = valor;
  }

  String get estado => _estado;

  set estado(String valor) {
    const estadosValidos = ['activa', 'cancelada', 'finalizada'];

    if (!estadosValidos.contains(valor.toLowerCase())) {
      throw ArgumentError('El estado de matrícula no es válido');
    }

    _estado = valor.toLowerCase();
  }

  @override
  String descripcion() {
    return 'Matrícula: estudiante $_estudianteId, curso $_cursoId - $_estado';
  }

  @override
  Map<String, dynamic> toMap() {
    final mapa = <String, dynamic>{
      'estudiante_id': _estudianteId,
      'curso_id': _cursoId,
      'fecha_matricula': _fechaMatricula.toIso8601String(),
      'estado': _estado,
    };

    if (id != null) {
      mapa['id'] = id;
    }

    return mapa;
  }

  factory Matricula.fromMap(Map<String, dynamic> mapa) {
    return Matricula(
      id: mapa['id'] as int?,
      estudianteId: mapa['estudiante_id'] as int,
      cursoId: mapa['curso_id'] as int,
      fechaMatricula: DateTime.parse(mapa['fecha_matricula'].toString()),
      estado: mapa['estado'] as String,
    );
  }
}
