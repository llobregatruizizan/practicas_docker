import 'dart:convert';

class Habilidad {
  final int personajeId;
  final Map<String, dynamic> pasiva;
  final Map<String, dynamic> q;
  final Map<String, dynamic> w;
  final Map<String, dynamic> e;
  final Map<String, dynamic> r;

  const Habilidad({
    required this.personajeId,
    required this.pasiva,
    required this.q,
    required this.w,
    required this.e,
    required this.r,
  });

  factory Habilidad.fromMap(Map<String, dynamic> map) {
    return Habilidad(
      personajeId: map['personaje_id'] as int,
      pasiva: _readMap(map['pasiva']),
      q: _readMap(map['q']),
      w: _readMap(map['w']),
      e: _readMap(map['e']),
      r: _readMap(map['r']),
    );
  }

  static Map<String, dynamic> _readMap(dynamic value) {
    return Map<String, dynamic>.from(
      value is String ? jsonDecode(value) : value,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'personajeId': personajeId,
      'pasiva': pasiva,
      'q': q,
      'w': w,
      'e': e,
      'r': r,
    };
  }
}