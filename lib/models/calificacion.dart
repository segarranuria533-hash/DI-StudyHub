import 'modelo_base.dart';

class Calificacion extends ModeloBase {
  int _matriculaId;
  String _nombreEvaluacion;
  double _nota;
  double _ponderacion;

  Calificacion({
    super.id,
    required int matriculaId,
    required String nombreEvaluacion,
    required double nota,
    required double ponderacion,
  }) : _matriculaId = matriculaId,
       _nombreEvaluacion = '',
       _nota = nota,
       _ponderacion = ponderacion {
    this.matriculaId = matriculaId;
    this.nombreEvaluacion = nombreEvaluacion;
    this.nota = nota;
    this.ponderacion = ponderacion;
  }

  int get matriculaId => _matriculaId;

  set matriculaId(int valor) {
    if (valor <= 0) {
      throw ArgumentError('El ID de matrícula debe ser positivo');
    }
    _matriculaId = valor;
  }

  String get nombreEvaluacion => _nombreEvaluacion;

  set nombreEvaluacion(String valor) {
    if (valor.trim().isEmpty) {
      throw ArgumentError('El nombre de la evaluación no puede estar vacío');
    }
    _nombreEvaluacion = valor.trim();
  }

  double get nota => _nota;

  set nota(double valor) {
    if (valor < 0 || valor > 10) {
      throw ArgumentError('La nota debe estar entre 0 y 10');
    }
    _nota = valor;
  }

  double get ponderacion => _ponderacion;

  set ponderacion(double valor) {
    if (valor <= 0 || valor > 100) {
      throw ArgumentError('La ponderación debe estar entre 0 y 100');
    }
    _ponderacion = valor;
  }

  // Calcular la nota ponderada
  double calcularNotaPonderada() {
    return _nota * (_ponderacion / 100);
  }

  @override
  String descripcion() {
    return 'Evaluación: $_nombreEvaluacion - Nota: $_nota';
  }

  @override
  Map<String, dynamic> toMap() {
    final mapa = <String, dynamic>{
      'matricula_id': _matriculaId,
      'nombre_evaluacion': _nombreEvaluacion,
      'nota': _nota,
      'ponderacion': _ponderacion,
    };

    if (id != null) {
      mapa['id'] = id;
    }

    return mapa;
  }

  factory Calificacion.fromMap(Map<String, dynamic> mapa) {
    return Calificacion(
      id: mapa['id'] as int?,
      matriculaId: mapa['matricula_id'] as int,
      nombreEvaluacion: mapa['nombre_evaluacion'] as String,
      nota: (mapa['nota'] as num).toDouble(),
      ponderacion: (mapa['ponderacion'] as num).toDouble(),
    );
  }
}
