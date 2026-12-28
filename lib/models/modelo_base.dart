abstract class ModeloBase {
  int? _id;
  ModeloBase({this._id});

  int? get id => _id;

  set id(int? valor) {
    if (valor != null && valor <= 0) {
      throw ArgumentError('El ID debe ser positivo');
    }
    _id = valor;
  }

  String descripcion();

  Map<String, dynamic> toMap();
}
