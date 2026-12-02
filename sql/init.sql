CREATE TABLE plantas (
    id INTEGER PRIMARY KEY,
    nombre VARCHAR(100) UNIQUE NOT NULL,
    pais VARCHAR(100) NOT NULL,
    capacidad DECIMAL(10,2)
);

CREATE TABLE salmon_production (
    planta VARCHAR(100) NOT NULL,
    fecha DATE NOT NULL,
    toneladas DECIMAL(10,2) NOT NULL,
    calidad VARCHAR(10) NOT NULL,
    planta_id INTEGER REFERENCES plantas(id),
    PRIMARY KEY (planta, fecha)
);
INSERT INTO plantas (id, nombre, pais, capacidad)
VALUES
    (1, 'HITRA', 'NORWAY', 150.00),
    (2, 'FROYA', 'NORWAY', 120.00),
    (3, 'AUKRA', 'NORWAY', 100.00);