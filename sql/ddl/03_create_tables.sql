CREATE TABLE usuario(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    dpi VARCHAR(13) UNIQUE NOT NULL,
    correo VARCHAR(100) UNIQUE NOT NULL,
    rol rol NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE    
);

CREATE TABLE vehiculo(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dueno_id BIGINT NOT NULL REFERENCES usuario(id),
    tipo_vehiculo tipo_vehiculo NOT NULL,
    tipo_alimentacion tipo_alimentacion NOT NULL,
    vin VARCHAR(17) NOT NULL UNIQUE,
    modelo SMALLINT CHECK(modelo BETWEEN 2014 AND EXTRACT(YEAR FROM NOW())),
    observaciones TEXT[]
);

