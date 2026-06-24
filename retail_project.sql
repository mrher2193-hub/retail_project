
CREATE TABLE clientes (
    idcliente SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    edad INT CHECK (edad >= 20),
    email VARCHAR(255) UNIQUE NOT NULL
);

-- ----------------------------------------------------
CREATE TABLE productos (
    idproducto SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    categoria VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL CHECK (precio > 0),
    stock INT NOT NULL CHECK (stock >= 0)
);

-- ----------------------------------------------------

CREATE TABLE ventas (
    idventa SERIAL PRIMARY KEY,
    fecha_venta DATE NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),

    idcliente INT NOT NULL,
    idproducto INT NOT NULL,

    FOREIGN KEY (idcliente)
        REFERENCES clientes(idcliente),

    FOREIGN KEY (idproducto)
        REFERENCES productos(idproducto)
);


-- ---------------------------------------------------

BEGIN;

INSERT INTO clientes (nombre, apellido, edad, email)
VALUES
('Lionel', 'Messi', 38, 'lionel.messi@gmail.com'),
('Julian', 'Alvarez', 25, 'julian.alvarez@gmail.com'),
('Enzo', 'Fernandez', 24, 'enzo.fernandez@gmail.com'),
('Juan', 'Quintero', 32, 'juan.quintero@gmail.com'),
('Nicolas', 'Otamendi', 37, 'nicolas.otamendi@gmail.com');

COMMIT;

-- ---------------------------------------------------


BEGIN;

INSERT INTO productos (nombre, categoria, precio, stock)
VALUES
('Camiseta Seleccion Argentina', 'Indumentaria', 120000.00, 25),
('Botines Adidas', 'Calzado', 180000.00, 12),
('Pelota Mundial', 'Accesorios', 65000.00, 30),
('Canilleras', 'Proteccion', 28000.00, 40),
('Bolso Deportivo', 'Equipamiento', 75000.00, 18);

COMMIT;

-- ---------------------------------------------------


BEGIN;

INSERT INTO ventas (fecha_venta, cantidad, idcliente, idproducto)
VALUES
('2026-06-01', 2, 1, 1),
('2026-06-02', 1, 2, 2),
('2026-06-03', 3, 3, 3),
('2026-06-04', 1, 4, 4),
('2026-06-05', 2, 5, 5);

COMMIT;

-- ---------------------------------------------------

UPDATE productos
SET precio = precio * 1.15
WHERE categoria = 'Indumentaria';


DELETE FROM ventas
WHERE idventa = 5;