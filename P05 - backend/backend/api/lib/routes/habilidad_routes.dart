import 'dart:convert';
import 'dart:io';

import 'package:postgres/postgres.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../services/habilidades_service.dart';
import '../utils/json_response.dart';


// ===================================
// REGISTRO DE RUTAS
// ===================================

void registerHabilidadRoutes(
  Router router,
  HabilidadesService service,
) {

  // ---------------------------------
  // GET /api/habilidades
  // Obtener todas las habilidades.
  // ---------------------------------

  router.get('/api/habilidades', (Request request) async {
    try {
      final habilidades = await service.getAllHabilidades();

      return jsonResponse({
        'total': habilidades.length,
        'data': habilidades.map((habilidad) => habilidad.toJson()).toList(),
      });

    } catch (error) {
      return _handleError(error);
    }
  });


  // ---------------------------------
  // GET /api/habilidades/:id
  // Obtener habilidades por ID.
  // ---------------------------------

  router.get('/api/habilidades/<id>', (
    Request request,
    String id,
  ) async {
    final personajeId = int.tryParse(id);

    if (personajeId == null) {
      return jsonResponse(
        {'error': 'El identificador no es válido.'},
        statusCode: 400,
      );
    }

    try {
      final habilidad = await service.getHabilidadById(personajeId);

      if (habilidad == null) {
        return jsonResponse(
          {'error': 'Habilidades no encontradas.'},
          statusCode: 404,
        );
      }

      return jsonResponse({
        'data': habilidad.toJson(),
      });

    } on ArgumentError catch (error) {
      return jsonResponse(
        {'error': error.message.toString()},
        statusCode: 400,
      );

    } catch (error) {
      return _handleError(error);
    }
  });


  // ---------------------------------
  // POST /api/habilidades
  // Crear habilidades.
  // ---------------------------------

  router.post('/api/habilidades', (Request request) async {
    final parsed = await _readJsonBody(request);

    if (parsed.errorResponse != null) {
      return parsed.errorResponse!;
    }

    final body = parsed.data!;

    final personajeId = body['personajeId'];
    final pasiva = body['pasiva'];
    final q = body['q'];
    final w = body['w'];
    final e = body['e'];
    final r = body['r'];

    if (personajeId is! int ||
        pasiva is! Map<String, dynamic> ||
        q is! Map<String, dynamic> ||
        w is! Map<String, dynamic> ||
        e is! Map<String, dynamic> ||
        r is! Map<String, dynamic>) {
      return jsonResponse(
        {'error': 'Los campos de las habilidades no son válidos.'},
        statusCode: 400,
      );
    }

    try {
      final habilidad = await service.createHabilidad(
        personajeId: personajeId,
        pasiva: pasiva,
        q: q,
        w: w,
        e: e,
        r: r,
      );

      return jsonResponse(
        {'data': habilidad.toJson()},
        statusCode: 201,
        headers: {
          'location': '/api/habilidades/${habilidad.personajeId}',
        },
      );

    } on ArgumentError catch (error) {
      return jsonResponse(
        {'error': error.message.toString()},
        statusCode: 400,
      );

    } catch (error) {
      return _handleError(error);
    }
  });


  // ---------------------------------
  // PUT /api/habilidades/:id
  // Actualizar habilidades.
  // ---------------------------------

  router.put('/api/habilidades/<id>', (
    Request request,
    String id,
  ) async {
    final personajeId = int.tryParse(id);

    if (personajeId == null) {
      return jsonResponse(
        {'error': 'El identificador no es válido.'},
        statusCode: 400,
      );
    }

    final parsed = await _readJsonBody(request);

    if (parsed.errorResponse != null) {
      return parsed.errorResponse!;
    }

    final body = parsed.data!;

    final pasiva = body['pasiva'];
    final q = body['q'];
    final w = body['w'];
    final e = body['e'];
    final r = body['r'];

    if (pasiva is! Map<String, dynamic> ||
        q is! Map<String, dynamic> ||
        w is! Map<String, dynamic> ||
        e is! Map<String, dynamic> ||
        r is! Map<String, dynamic>) {
      return jsonResponse(
        {'error': 'Los campos de las habilidades no son válidos.'},
        statusCode: 400,
      );
    }

    try {
      final habilidad = await service.updateHabilidad(
        id: personajeId,
        pasiva: pasiva,
        q: q,
        w: w,
        e: e,
        r: r,
      );

      if (habilidad == null) {
        return jsonResponse(
          {'error': 'Habilidades no encontradas.'},
          statusCode: 404,
        );
      }

      return jsonResponse({
        'data': habilidad.toJson(),
      });

    } on ArgumentError catch (error) {
      return jsonResponse(
        {'error': error.message.toString()},
        statusCode: 400,
      );

    } catch (error) {
      return _handleError(error);
    }
  });
}


// ===================================
// VALIDACIÓN DEL CUERPO JSON
// ===================================

class _JsonBodyResult {
  final Map<String, dynamic>? data;
  final Response? errorResponse;

  const _JsonBodyResult.success(this.data)
      : errorResponse = null;

  const _JsonBodyResult.failure(this.errorResponse)
      : data = null;
}

Future<_JsonBodyResult> _readJsonBody(
  Request request,
) async {

  final contentType = request.headers['content-type'] ?? '';

  if (!contentType.toLowerCase().contains('application/json')) {
    return _JsonBodyResult.failure(
      jsonResponse(
        {'error': 'Se requiere Content-Type application/json.'},
        statusCode: 415,
      ),
    );
  }

  dynamic decoded;

  try {
    decoded = jsonDecode(await request.readAsString());

  } on FormatException {
    return _JsonBodyResult.failure(
      jsonResponse(
        {'error': 'El cuerpo no contiene JSON válido.'},
        statusCode: 400,
      ),
    );
  }

  if (decoded is! Map<String, dynamic>) {
    return _JsonBodyResult.failure(
      jsonResponse(
        {'error': 'Se esperaba un objeto JSON.'},
        statusCode: 400,
      ),
    );
  }

  return _JsonBodyResult.success(decoded);
}


// ===================================
// GESTIÓN DE ERRORES
// ===================================

Response _handleError(Object error) {
  stderr.writeln(
    'Error en HabilidadesRepository/HabilidadesService: $error',
  );

  // El personaje ya tiene habilidades.
  if (error is ServerException && error.code == '23505') {
    return jsonResponse(
      {'error': 'Este personaje ya tiene habilidades registradas.'},
      statusCode: 409,
    );
  }

  // El personaje no existe.
  if (error is ServerException && error.code == '23503') {
    return jsonResponse(
      {'error': 'El personaje indicado no existe.'},
      statusCode: 404,
    );
  }

  return jsonResponse(
    {'error': 'Error interno del servidor.'},
    statusCode: 500,
  );
}