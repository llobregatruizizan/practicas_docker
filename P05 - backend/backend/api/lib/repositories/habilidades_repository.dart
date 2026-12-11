import 'dart:convert';

import 'package:postgres/postgres.dart';

import '../database/postgres/postgres_database.dart';
import '../models/habilidad.dart';

class HabilidadesRepository {
  final PostgresDatabase _database;

  HabilidadesRepository(this._database);

  // Obtener todas las habilidades.
  Future<List<Habilidad>> findAll() async {
    final result = await _database.pool.execute('''
      SELECT * FROM public.habilidades
      ORDER BY personaje_id
      ''');

    return [for (final row in result) Habilidad.fromMap(row.toColumnMap())];
  }

  // Buscar habilidades por identificador.
  Future<Habilidad?> findById(int id) async {
    final result = await _database.pool.execute(
      Sql.named('''
        SELECT * FROM public.habilidades
        WHERE personaje_id = @id
        '''),
      parameters: {'id': id},
    );

    if (result.isEmpty) {
      return null;
    }

    return Habilidad.fromMap(result.first.toColumnMap());
  }

  // Crear habilidades.
  Future<Habilidad> create({
    required int personajeId,
    required Map<String, dynamic> pasiva,
    required Map<String, dynamic> q,
    required Map<String, dynamic> w,
    required Map<String, dynamic> e,
    required Map<String, dynamic> r,
  }) async {
    final result = await _database.pool.execute(
      Sql.named('''
        INSERT INTO public.habilidades
          (personaje_id, pasiva, q, w, e, r)
        VALUES (
          @id,
          CAST(@pasiva AS jsonb),
          CAST(@q AS jsonb),
          CAST(@w AS jsonb),
          CAST(@e AS jsonb),
          CAST(@r AS jsonb)
        )
        RETURNING *
        '''),
      parameters: {
        'id': personajeId,
        'pasiva': jsonEncode(pasiva),
        'q': jsonEncode(q),
        'w': jsonEncode(w),
        'e': jsonEncode(e),
        'r': jsonEncode(r),
      },
    );

    return Habilidad.fromMap(result.first.toColumnMap());
  }

  // Actualizar habilidades.
  Future<Habilidad?> update({
    required int id,
    required Map<String, dynamic> pasiva,
    required Map<String, dynamic> q,
    required Map<String, dynamic> w,
    required Map<String, dynamic> e,
    required Map<String, dynamic> r,
  }) async {
    final result = await _database.pool.execute(
      Sql.named('''
        UPDATE public.habilidades
        SET pasiva = CAST(@pasiva AS jsonb),
            q = CAST(@q AS jsonb),
            w = CAST(@w AS jsonb),
            e = CAST(@e AS jsonb),
            r = CAST(@r AS jsonb)
        WHERE personaje_id = @id
        RETURNING *
        '''),
      parameters: {
        'id': id,
        'pasiva': jsonEncode(pasiva),
        'q': jsonEncode(q),
        'w': jsonEncode(w),
        'e': jsonEncode(e),
        'r': jsonEncode(r),
      },
    );

    if (result.isEmpty) {
      return null;
    }

    return Habilidad.fromMap(result.first.toColumnMap());
  }
}