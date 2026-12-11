import 'package:postgres/postgres.dart';

import '../database/postgres/postgres_database.dart';
import '../models/personaje.dart';

class PersonajesRepository {
  final PostgresDatabase _database;

  PersonajesRepository(this._database);

  // Obtener todos los personajes.
  Future<List<Personaje>> findAll() async {
    final result = await _database.pool.execute('''
      SELECT * FROM public.personajes
      ORDER BY id
      ''');

    return [for (final row in result) Personaje.fromMap(row.toColumnMap())];
  }

  // Buscar un personaje por identificador.
  Future<Personaje?> findById(int id) async {
    final result = await _database.pool.execute(
      Sql.named('''
        SELECT * FROM public.personajes
        WHERE id = @id
        '''),
      parameters: {'id': id},
    );

    if (result.isEmpty) {
      return null;
    }

    return Personaje.fromMap(result.first.toColumnMap());
  }

  // Crear un personaje.
  Future<Personaje> create({
    required String nombre,
    required String rol,
    required String region,
    required int dificultad,
    required String descripcion,
    required String? imagen,
  }) async {
    final result = await _database.pool.execute(
      Sql.named('''
        INSERT INTO public.personajes
          (nombre, rol, region, dificultad, descripcion, imagen)
        VALUES
          (@nombre, @rol, @region, @dificultad, @descripcion, @imagen)
        RETURNING *
        '''),
      parameters: {
        'nombre': nombre,
        'rol': rol,
        'region': region,
        'dificultad': dificultad,
        'descripcion': descripcion,
        'imagen': imagen,
      },
    );

    return Personaje.fromMap(result.first.toColumnMap());
  }

  // Actualizar un personaje.
  Future<Personaje?> update({
    required int id,
    required String nombre,
    required String rol,
    required String region,
    required int dificultad,
    required String descripcion,
    required String? imagen,
  }) async {
    final result = await _database.pool.execute(
      Sql.named('''
        UPDATE public.personajes
        SET nombre = @nombre,
            rol = @rol,
            region = @region,
            dificultad = @dificultad,
            descripcion = @descripcion,
            imagen = @imagen
        WHERE id = @id
        RETURNING *
        '''),
      parameters: {
        'id': id,
        'nombre': nombre,
        'rol': rol,
        'region': region,
        'dificultad': dificultad,
        'descripcion': descripcion,
        'imagen': imagen,
      },
    );

    if (result.isEmpty) {
      return null;
    }

    return Personaje.fromMap(result.first.toColumnMap());
  }
}