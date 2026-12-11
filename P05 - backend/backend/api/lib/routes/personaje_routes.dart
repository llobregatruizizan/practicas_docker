import 'dart:convert';
import 'dart:io';

import 'package:postgres/postgres.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../services/personajes_service.dart';
import '../utils/json_response.dart';


// ===================================
// REGISTRO DE RUTAS
// ===================================

void registerPersonajeRoutes(
  Router router,
  PersonajesService service,
) {

  // ---------------------------------
  // GET /api/personajes
  // Obtener todos los personajes.
  // ---------------------------------

  router.get('/api/personajes', (Request request) async {
    try {
      final personajes = await service.getAllPersonajes();

      return jsonResponse({
        'total': personajes.length,
        'data': personajes.map((personaje) => personaje.toJson()).toList(),
      });

    } catch (error) {
      return _handleError(error);
    }
  });


  // ---------------------------------
  // GET /api/personajes/:id
  // Obtener un personaje por ID.
  // ---------------------------------

  router.get('/api/personajes/<id>', (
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
      final personaje = await service.getPersonajeById(personajeId);

      if (personaje == null) {
        return jsonResponse(
          {'error': 'Personaje no encontrado.'},
          statusCode: 404,
        );
      }

      return jsonResponse({
        'data': personaje.toJson(),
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
  // POST /api/personajes
  // Crear un personaje.
  // ---------------------------------

  router.post('/api/personajes', (Request request) async {
    final parsed = await _readJsonBody(request);

    if (parsed.errorResponse != null) {
      return parsed.errorResponse!;
    }

    final body = parsed.data!;

    final nombre = body['nombre'];
    final rol = body['rol'];
    final region = body['region'];
    final dificultad = body['dificultad'];
    final descripcion = body['descripcion'];
    final imagen = body['imagen'];

    if (nombre is! String ||
        rol is! String ||
        region is! String ||
        dificultad is! int ||
        descripcion is! String ||
        (imagen != null && imagen is! String)) {
      return jsonResponse(
        {'error': 'Los campos del personaje no son válidos.'},
        statusCode: 400,
      );
    }

    try {
      final personaje = await service.createPersonaje(
        nombre: nombre,
        rol: rol,
        region: region,
        dificultad: dificultad,
        descripcion: descripcion,
        imagen: imagen as String?,
      );

      return jsonResponse(
        {'data': personaje.toJson()},
        statusCode: 201,
        headers: {
          'location': '/api/personajes/${personaje.id}',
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
  // PUT /api/personajes/:id
  // Actualizar un personaje.
  // ---------------------------------

  router.put('/api/personajes/<id>', (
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

    final nombre = body['nombre'];
    final rol = body['rol'];
    final region = body['region'];
    final dificultad = body['dificultad'];
    final descripcion = body['descripcion'];
    final imagen = body['imagen'];

    if (nombre is! String ||
        rol is! String ||
        region is! String ||
        dificultad is! int ||
        descripcion is! String ||
        (imagen != null && imagen is! String)) {
      return jsonResponse(
        {'error': 'Los campos del personaje no son válidos.'},
        statusCode: 400,
      );
    }

    try {
      final personaje = await service.updatePersonaje(
        id: personajeId,
        nombre: nombre,
        rol: rol,
        region: region,
        dificultad: dificultad,
        descripcion: descripcion,
        imagen: imagen as String?,
      );

      if (personaje == null) {
        return jsonResponse(
          {'error': 'Personaje no encontrado.'},
          statusCode: 404,
        );
      }

      return jsonResponse({
        'data': personaje.toJson(),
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
    'Error en PersonajesRepository/PersonajesService: $error',
  );

  // Nombre de personaje duplicado.
  if (error is ServerException && error.code == '23505') {
    return jsonResponse(
      {'error': 'Ya existe un personaje con ese nombre.'},
      statusCode: 409,
    );
  }

  return jsonResponse(
    {'error': 'Error interno del servidor.'},
    statusCode: 500,
  );
}