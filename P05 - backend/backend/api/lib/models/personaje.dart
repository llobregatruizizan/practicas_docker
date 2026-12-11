class Personaje {
  final int id;
  final String nombre;
  final String rol;
  final String region;
  final int dificultad;
  final String descripcion;
  final String? imagen;

  const Personaje({
    required this.id,
    required this.nombre,
    required this.rol,
    required this.region,
    required this.dificultad,
    required this.descripcion,
    this.imagen,
  });

  factory Personaje.fromMap(Map<String, dynamic> map) {
    return Personaje(
      id: map['id'] as int,
      nombre: map['nombre'] as String,
      rol: map['rol'] as String,
      region: map['region'] as String,
      dificultad: map['dificultad'] as int,
      descripcion: map['descripcion'] as String,
      imagen: map['imagen'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'rol': rol,
      'region': region,
      'dificultad': dificultad,
      'descripcion': descripcion,
      'imagen': imagen,
    };
  }
}