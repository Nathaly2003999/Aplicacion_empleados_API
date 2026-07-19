class EmpleadoModel {
  final int? id;
  final String? nombre;
  final String? cargo;

  EmpleadoModel({
    this.id,
    this.nombre,
    this.cargo,
  });

  // Convierte de JSON (de la API) a objeto de Dart
  factory EmpleadoModel.fromJson(Map<String, dynamic> json) => EmpleadoModel(
        id: json['id'] as int?,
        nombre: json['nombre'] as String?,
        cargo: json['cargo'] as String?,
      );

  // Convierte de objeto de Dart a JSON (para enviar a la API)
  Map<String, dynamic> toJson() => {
        'id': id,
        'nombre': nombre,
        'cargo': cargo,
      };
}