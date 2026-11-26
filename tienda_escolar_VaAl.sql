CREATE DATABASE tienda_escolar;

CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    telefono VARCHAR(15),
    correo VARCHAR(100)
);

CREATE TABLE productos (
    id_producto SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio NUMERIC(10, 2) NOT NULL,
    stock INTEGER NOT NULL,
    categoria VARCHAR(50)
);

CREATE TABLE ventas (
    id_venta SERIAL PRIMARY KEY,
    id_cliente INTEGER NOT NULL,
    id_producto INTEGER NOT NULL,
    cantidad INTEGER NOT NULL,
    fecha DATE NOT NULL,
    CONSTRAINT fk_ventas_cliente
        FOREIGN KEY (id_cliente) REFERENCES clientes (id_cliente),
    CONSTRAINT fk_ventas_producto
        FOREIGN KEY (id_producto) REFERENCES productos (id_producto)
);

INSERT INTO clientes (nombre, apellido, telefono) VALUES
    ('Juan', 'Pérez', '0991234567'),
    ('María', 'López', '0987654321'),
    ('Carlos', 'Vera', '0961234567'),
    ('Ana', 'Mendoza', '0971234567'),
    ('Pedro', 'García', '0951234567');

INSERT INTO productos (nombre, precio, stock, categoria) VALUES
    ('Laptop', 650.00, 10, 'Tecnología'),
    ('Mouse', 12.50, 30, 'Accesorios'),
    ('Teclado', 25.00, 20, 'Accesorios'),
    ('Monitor', 180.00, 8, 'Tecnología'),
    ('Impresora', 150.00, 5, 'Oficina');


SELECT * FROM clientes;


SELECT * FROM productos;


SELECT * FROM productos
WHERE precio > 100;


SELECT * FROM productos
WHERE stock < 10;


SELECT * FROM productos
WHERE nombre ILIKE '%Laptop%';


UPDATE productos
SET precio = 15.00
WHERE nombre = 'Mouse';


UPDATE productos
SET stock = stock + 5
WHERE nombre = 'Laptop';


DELETE FROM clientes
WHERE nombre = 'Carlos' AND apellido = 'Vera';


SELECT * FROM productos
ORDER BY precio DESC;


SELECT COUNT(*) AS total_productos
FROM productos;
