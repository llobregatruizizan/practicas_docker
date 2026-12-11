import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import 'routes/health_routes.dart';
import 'routes/personaje_routes.dart';
import 'routes/habilidad_routes.dart';

import 'services/personajes_service.dart';
import 'services/habilidades_service.dart';

Handler createHandler({
  required PersonajesService personajesService,
  required HabilidadesService habilidadesService,
}) {
  // Crear el router.
  final router = Router(
    notFoundHandler: (Request request) {
      return Response(
        404,
        body: 'Ruta no encontrada: /${request.url.path}',
      );
    },
  );

  // Registrar las rutas.
  registerHealthRoutes(router);

  registerPersonajeRoutes(
    router,
    personajesService,
  );

  registerHabilidadRoutes(
    router,
    habilidadesService,
  );

  // Construir la aplicación Shelf.
  return const Pipeline()
      .addMiddleware(logRequests())
      .addHandler(router.call);
}