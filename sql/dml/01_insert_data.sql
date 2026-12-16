
INSERT INTO usuario (nombre, apellido, dpi, correo, rol, activo) VALUES
('Juan', 'Castillo', '2345678900101', 'jccastillo@gtmotors.com.gt', 'Cliente', TRUE),
('María', 'Arzú', '1987654320101', 'mfarzu@colecciongt.gt', 'Cliente', TRUE),
('Aaron', 'Sanchez', '10293892837498', 'asanchez@taller.com.gt', 'Mecanico', TRUE),
('Sofía', 'Méndez', '3019283740101', 'smendez@admin.com.gt', 'Administrador', TRUE);

INSERT INTO vehiculo (dueno_id, tipo_vehiculo, tipo_alimentacion, vin, modelo, observaciones) VALUES
(
    1,
    'Deportivo',
    'Gasolina',
    'ZFF79ALA4G0218492',
    2016,
    ARRAY[
        'Ferrari 488 GTB Rosso Corsa',
        'Importado de agencia',
        'Servicios realizados en taller de Zona 10',
        'Recorrido frecuente en Carretera a El Salvador'
    ]
),
(
    1,
    'Deportivo',
    'Gasolina',
    'ZFF95NLA8N0274105',
    2022,
    ARRAY[
        'Ferrari SF90 Stradale',
        'Paquete Assetto Fiorano',
        'Guardado en sótano climatizado en Paseo Cayalá'
    ]
),
(
    2,
    'Deportivo',
    'Gasolina',
    'WP0AC2A98KS149201',
    2019,
    ARRAY[
        'Porsche 911 GT3 RS (991.2) Verde Lizard',
        'Récord de vuelta en Autódromo Pedro Cofiño',
        'PPF completo para proteger de gravilla en ruta a Antigua'
    ]
),
(
    2,
    'Pickup',
    'Diésel',
    '3TMCZ5AN7NM482910',
    2023,
    ARRAY[
        'Pickup de apoyo para traslado de equipo',
        'Mantenimiento preventivo al día',
        'Uso mixto ciudad y carretera'
    ]
);