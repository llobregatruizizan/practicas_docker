import '../models/habilidad.dart';
import '../repositories/habilidades_repository.dart';

class HabilidadesService {
  final HabilidadesRepository _repository;

  HabilidadesService(this._repository);

  Future<List<Habilidad>> getAllHabilidades() {
    return _repository.findAll();
  }

  Future<Habilidad?> getHabilidadById(int id) {
    _validateId(id);
    return _repository.findById(id);
  }

  Future<Habilidad> createHabilidad({
    required int personajeId,
    required Map<String, dynamic> pasiva,
    required Map<String, dynamic> q,
    required Map<String, dynamic> w,
    required Map<String, dynamic> e,
    required Map<String, dynamic> r,
  }) {
    _validateId(personajeId);

    return _repository.create(
      personajeId: personajeId,
      pasiva: pasiva,
      q: q,
      w: w,
      e: e,
      r: r,
    );
  }

  Future<Habilidad?> updateHabilidad({
    required int id,
    required Map<String, dynamic> pasiva,
    required Map<String, dynamic> q,
    required Map<String, dynamic> w,
    required Map<String, dynamic> e,
    required Map<String, dynamic> r,
  }) {
    _validateId(id);

    return _repository.update(
      id: id,
      pasiva: pasiva,
      q: q,
      w: w,
      e: e,
      r: r,
    );
  }

  void _validateId(int id) {
    if (id <= 0) {
      throw ArgumentError('El identificador debe ser positivo.');
    }
  }
}