# P05 - Backend de League of Legends

**Izan Llobregat Ruiz – 2º DAM-O**

## Descripción

API REST desarrollada en Dart para consultar, crear y modificar personajes de League of Legends y sus habilidades. Los datos se almacenan en PostgreSQL.

## Tecnologías utilizadas

- Dart y Shelf
- PostgreSQL
- Docker y Docker Compose
- pgAdmin
- Bruno

## Base de datos

La base de datos contiene dos tablas relacionadas:

- `personajes`: id, nombre, rol, región, dificultad, descripción e imagen.
- `habilidades`: personaje_id, pasiva, Q, W, E y R. Las habilidades se almacenan en formato JSONB.

Cada personaje puede tener un único conjunto de habilidades.

## Endpoints

URL base: `http://localhost:8080`

### Personajes

| Método | Endpoint | Descripción |
| --- | --- | --- |
| GET | `/api/personajes` | Obtener todos los personajes. |
| GET | `/api/personajes/{id}` | Obtener un personaje por ID. |
| POST | `/api/personajes` | Crear un personaje. |
| PUT | `/api/personajes/{id}` | Actualizar un personaje. |

### Habilidades

| Método | Endpoint | Descripción |
| --- | --- | --- |
| GET | `/api/habilidades` | Obtener todas las habilidades. |
| GET | `/api/habilidades/{id}` | Obtener las habilidades de un personaje. |
| POST | `/api/habilidades` | Crear las habilidades de un personaje. |
| PUT | `/api/habilidades/{id}` | Actualizar las habilidades de un personaje. |

Las peticiones POST y PUT utilizan un cuerpo JSON con `Content-Type: application/json`.

## Ejecución

Desde la carpeta `backend`, ejecutar:

```bash
docker compose -f compose.dev.yml up -d
```

- API: http://localhost:8080
- pgAdmin: http://localhost:5050

Para detener los contenedores:

```bash
docker compose -f compose.dev.yml down
```

## Pruebas

Se han comprobado los ocho endpoints mediante Bruno, verificando la consulta, creación y actualización de personajes y habilidades.
