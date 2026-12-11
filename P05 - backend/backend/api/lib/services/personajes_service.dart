import '../models/personaje.dart';
import '../repositories/personajes_repository.dart';

class PersonajesService {
  final PersonajesRepository _repository;

  PersonajesService(this._repository);

  Future<List<Personaje>> getAllPersonajes() {
    return _repository.findAll();
  }

  Future<Personaje?> getPersonajeById(int id) {
    _validateId(id);
    return _repository.findById(id);
  }

  Future<Personaje> createPersonaje({
    required String nombre,
    required String rol,
    required String region,
    required int dificultad,
    required String descripcion,
    required String? imagen,
  }) {
    _validateDatos(nombre, rol, region, dificultad, descripcion);

    return _repository.create(
      nombre: nombre.trim(),
      rol: rol.trim(),
      region: region.trim(),
      dificultad: dificultad,
      descripcion: descripcion.trim(),
      imagen: imagen,
    );
  }

  Future<Personaje?> updatePersonaje({
    required int id,
    required String nombre,
    required String rol,
    required String region,
    required int dificultad,
    required String descripcion,
    required String? imagen,
  }) {
    _validateId(id);
    _validateDatos(nombre, rol, region, dificultad, descripcion);

    return _repository.update(
      id: id,
      nombre: nombre.trim(),
      rol: rol.trim(),
      region: region.trim(),
      dificultad: dificultad,
      descripcion: descripcion.trim(),
      imagen: imagen,
    );
  }

  void _validateId(int id) {
    if (id <= 0) {
      throw ArgumentError('El identificador debe ser positivo.');
    }
  }

  void _validateDatos(
    String nombre,
    String rol,
    String region,
    int dificultad,
    String descripcion,
  ) {
    if (nombre.trim().isEmpty || nombre.trim().length > 100) {
      throw ArgumentError('El nombre no es válido.');
    }

    if (rol.trim().isEmpty || rol.trim().length > 50) {
      throw ArgumentError('El rol no es válido.');
    }

    if (region.trim().isEmpty || region.trim().length > 50) {
      throw ArgumentError('La región no es válida.');
    }

    if (dificultad < 1 || dificultad > 3) {
      throw ArgumentError('La dificultad debe estar entre 1 y 3.');
    }

    if (descripcion.trim().isEmpty) {
      throw ArgumentError('La descripción es obligatoria.');
    }
  }
}