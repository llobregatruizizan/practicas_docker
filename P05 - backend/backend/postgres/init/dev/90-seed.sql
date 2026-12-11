-- Insertar personajes de demostración.

INSERT INTO public.personajes
    (nombre, rol, region, dificultad, descripcion, imagen)
VALUES
    ('Viego', 'Jungla', 'Islas de la Sombra', 3,
    'El Rey Arruinado.', NULL),

    ('Ahri', 'Mid', 'Jonia', 2,
    'Una vastaya capaz de manipular la magia.', NULL),

    ('Yasuo', 'Mid', 'Jonia', 3,
    'Un espadachín que domina el viento.', NULL),

    ('Jinx', 'ADC', 'Zaun', 2,
    'Una criminal amante del caos.', NULL),

    ('Thresh', 'Support', 'Islas de la Sombra', 3,
    'Un espectro que captura almas.', NULL),

    ('Lux', 'Mid', 'Demacia', 1,
    'Una maga que controla la luz.', NULL),

    ('Garen', 'Top', 'Demacia', 1,
    'Un orgulloso guerrero demaciano.', NULL),

    ('Zed', 'Mid', 'Jonia', 3,
    'Un maestro de las sombras.', NULL),

    ('Aatrox', 'Top', 'Shurima', 3,
    'Un darkin que busca la destrucción.', NULL),

    ('Ezreal', 'ADC', 'Piltover', 2,
    'Un explorador con poderes mágicos.', NULL)

ON CONFLICT (nombre) DO NOTHING;


-- Insertar habilidades de Viego.

INSERT INTO public.habilidades
    (personaje_id, pasiva, q, w, e, r)
VALUES (
    (SELECT id FROM public.personajes WHERE nombre = 'Viego'),

    '{
        "nombre": "Dominación soberana",
        "descripcion": "Permite poseer a campeones enemigos derrotados.",
        "danio": null,
        "enfriamiento": null
    }',

    '{
        "nombre": "Hoja del Rey Arruinado",
        "descripcion": "Ataca con su espada hacia delante.",
        "danio": 60,
        "enfriamiento": 5
    }',

    '{
        "nombre": "Fauces espectrales",
        "descripcion": "Lanza niebla y aturde al enemigo.",
        "danio": 80,
        "enfriamiento": 8
    }',

    '{
        "nombre": "Camino del tormento",
        "descripcion": "Genera niebla que le permite camuflarse.",
        "danio": null,
        "enfriamiento": 14
    }',

    '{
        "nombre": "Rompecorazones",
        "descripcion": "Se desplaza y golpea a sus enemigos.",
        "danio": 150,
        "enfriamiento": 120
    }'
)
ON CONFLICT (personaje_id) DO NOTHING;

-- Habilidades de Ahri.

INSERT INTO public.habilidades
(personaje_id, pasiva, q, w, e, r)
VALUES (
    (SELECT id FROM public.personajes WHERE nombre = 'Ahri'),

    '{"nombre":"Robo de esencia","descripcion":"Recupera vida al derrotar enemigos.","danio":null,"enfriamiento":null}',

    '{"nombre":"Orbe del engaño","descripcion":"Lanza un orbe mágico que regresa a ella.","danio":80,"enfriamiento":7}',

    '{"nombre":"Fuego zorruno","descripcion":"Invoca tres llamas mágicas.","danio":50,"enfriamiento":9}',

    '{"nombre":"Hechizar","descripcion":"Hechiza a un enemigo y lo atrae.","danio":80,"enfriamiento":12}',

    '{"nombre":"Impulso espiritual","descripcion":"Se desplaza y lanza proyectiles mágicos.","danio":100,"enfriamiento":130}'
)
ON CONFLICT (personaje_id) DO NOTHING;


-- Habilidades de Yasuo.

INSERT INTO public.habilidades
(personaje_id, pasiva, q, w, e, r)
VALUES (
    (SELECT id FROM public.personajes WHERE nombre = 'Yasuo'),

    '{"nombre":"Camino del vagabundo","descripcion":"Obtiene un escudo y mejora su probabilidad de crítico.","danio":null,"enfriamiento":null}',

    '{"nombre":"Tempestad de acero","descripcion":"Ataca con su espada y puede generar un tornado.","danio":60,"enfriamiento":4}',

    '{"nombre":"Muro de viento","descripcion":"Crea un muro que bloquea proyectiles.","danio":null,"enfriamiento":25}',

    '{"nombre":"Hoja cortante","descripcion":"Se desplaza atravesando a un enemigo.","danio":70,"enfriamiento":0.5}',

    '{"nombre":"Último aliento","descripcion":"Ataca a enemigos suspendidos en el aire.","danio":200,"enfriamiento":70}'
)
ON CONFLICT (personaje_id) DO NOTHING;


-- Habilidades de Jinx.

INSERT INTO public.habilidades
(personaje_id, pasiva, q, w, e, r)
VALUES (
    (SELECT id FROM public.personajes WHERE nombre = 'Jinx'),

    '{"nombre":"¡A tope!","descripcion":"Aumenta su velocidad al participar en eliminaciones.","danio":null,"enfriamiento":null}',

    '{"nombre":"¡Cambiazo!","descripcion":"Alterna entre su ametralladora y su lanzacohetes.","danio":null,"enfriamiento":1}',

    '{"nombre":"¡Zap!","descripcion":"Lanza un proyectil que ralentiza al enemigo.","danio":100,"enfriamiento":8}',

    '{"nombre":"¡Mascafuegos!","descripcion":"Coloca trampas que inmovilizan enemigos.","danio":70,"enfriamiento":24}',

    '{"nombre":"¡Supermegacohete mortal!","descripcion":"Lanza un cohete de alcance global.","danio":300,"enfriamiento":85}'
)
ON CONFLICT (personaje_id) DO NOTHING;


-- Habilidades de Thresh.

INSERT INTO public.habilidades
(personaje_id, pasiva, q, w, e, r)
VALUES (
    (SELECT id FROM public.personajes WHERE nombre = 'Thresh'),

    '{"nombre":"Condenación","descripcion":"Recoge almas para aumentar sus estadísticas.","danio":null,"enfriamiento":null}',

    '{"nombre":"Sentencia de muerte","descripcion":"Atrapa a un enemigo con su cadena.","danio":100,"enfriamiento":19}',

    '{"nombre":"Camino oscuro","descripcion":"Lanza una linterna que protege y permite acercar aliados.","danio":null,"enfriamiento":22}',

    '{"nombre":"Despellejar","descripcion":"Desplaza a los enemigos cercanos.","danio":75,"enfriamiento":13}',

    '{"nombre":"La caja","descripcion":"Crea una prisión de muros espectrales.","danio":250,"enfriamiento":140}'
)
ON CONFLICT (personaje_id) DO NOTHING;


-- Habilidades de Lux.

INSERT INTO public.habilidades
(personaje_id, pasiva, q, w, e, r)
VALUES (
    (SELECT id FROM public.personajes WHERE nombre = 'Lux'),

    '{"nombre":"Iluminación","descripcion":"Marca enemigos para infligir daño adicional.","danio":50,"enfriamiento":null}',

    '{"nombre":"Enlace de luz","descripcion":"Lanza un proyectil que inmoviliza enemigos.","danio":80,"enfriamiento":11}',

    '{"nombre":"Barrera prismática","descripcion":"Lanza una barrera que protege a sus aliados.","danio":null,"enfriamiento":14}',

    '{"nombre":"Singularidad brillante","descripcion":"Crea una zona mágica que ralentiza y explota.","danio":100,"enfriamiento":10}',

    '{"nombre":"Chispa final","descripcion":"Dispara un potente rayo de luz.","danio":300,"enfriamiento":60}'
)
ON CONFLICT (personaje_id) DO NOTHING;


-- Habilidades de Garen.

INSERT INTO public.habilidades
(personaje_id, pasiva, q, w, e, r)
VALUES (
    (SELECT id FROM public.personajes WHERE nombre = 'Garen'),

    '{"nombre":"Perseverancia","descripcion":"Regenera vida fuera de combate.","danio":null,"enfriamiento":null}',

    '{"nombre":"Golpe decisivo","descripcion":"Aumenta su velocidad y silencia al enemigo.","danio":90,"enfriamiento":8}',

    '{"nombre":"Coraje","descripcion":"Obtiene protección y resistencia al daño.","danio":null,"enfriamiento":23}',

    '{"nombre":"Juicio","descripcion":"Gira con su espada infligiendo daño cercano.","danio":120,"enfriamiento":9}',

    '{"nombre":"Justicia demaciana","descripcion":"Inflige daño verdadero a un enemigo.","danio":150,"enfriamiento":120}'
)
ON CONFLICT (personaje_id) DO NOTHING;


-- Habilidades de Zed.

INSERT INTO public.habilidades
(personaje_id, pasiva, q, w, e, r)
VALUES (
    (SELECT id FROM public.personajes WHERE nombre = 'Zed'),

    '{"nombre":"Desprecio por los débiles","descripcion":"Inflige daño adicional a enemigos con poca vida.","danio":null,"enfriamiento":10}',

    '{"nombre":"Shuriken navaja","descripcion":"Lanza un proyectil cortante.","danio":80,"enfriamiento":6}',

    '{"nombre":"Sombra viviente","descripcion":"Crea una sombra que replica sus habilidades.","danio":null,"enfriamiento":20}',

    '{"nombre":"Cuchillada de sombra","descripcion":"Realiza un ataque circular.","danio":70,"enfriamiento":5}',

    '{"nombre":"Marca de la muerte","descripcion":"Marca a un enemigo para infligir daño adicional.","danio":null,"enfriamiento":120}'
)
ON CONFLICT (personaje_id) DO NOTHING;


-- Habilidades de Aatrox.

INSERT INTO public.habilidades
(personaje_id, pasiva, q, w, e, r)
VALUES (
    (SELECT id FROM public.personajes WHERE nombre = 'Aatrox'),

    '{"nombre":"Actitud del heraldo de la muerte","descripcion":"Potencia su siguiente ataque y recupera vida.","danio":null,"enfriamiento":20}',

    '{"nombre":"La espada de los darkin","descripcion":"Realiza hasta tres ataques con su espada.","danio":80,"enfriamiento":14}',

    '{"nombre":"Cadenas infernales","descripcion":"Crea una zona que atrae al enemigo atrapado.","danio":70,"enfriamiento":20}',

    '{"nombre":"Deslizamiento sombrío","descripcion":"Realiza un desplazamiento corto.","danio":null,"enfriamiento":9}',

    '{"nombre":"El aniquilador de mundos","descripcion":"Potencia su daño, velocidad y curación.","danio":null,"enfriamiento":120}'
)
ON CONFLICT (personaje_id) DO NOTHING;


-- Habilidades de Ezreal.

INSERT INTO public.habilidades
(personaje_id, pasiva, q, w, e, r)
VALUES (
    (SELECT id FROM public.personajes WHERE nombre = 'Ezreal'),

    '{"nombre":"Fuerza de hechizo naciente","descripcion":"Aumenta su velocidad de ataque al acertar habilidades.","danio":null,"enfriamiento":null}',

    '{"nombre":"Disparo místico","descripcion":"Lanza un proyectil de energía.","danio":80,"enfriamiento":5.5}',

    '{"nombre":"Flujo de esencia","descripcion":"Marca al enemigo con un orbe mágico.","danio":80,"enfriamiento":12}',

    '{"nombre":"Alteración arcana","descripcion":"Se teletransporta y dispara energía mágica.","danio":100,"enfriamiento":26}',

    '{"nombre":"Descarga de tiros certeros","descripcion":"Lanza una onda de energía de alcance global.","danio":350,"enfriamiento":120}'
)
ON CONFLICT (personaje_id) DO NOTHING;