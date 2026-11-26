-- Taller Básico de PostgreSQL - PgAdmin 4
-- Base de datos: Tienda_Escolar
-- Ejecuta primero el CREATE DATABASE desde otra base (por ejemplo, postgres).

CREATE DATABASE tienda_escolar;

-- En pgAdmin: conecta a tienda_escolar y ejecuta el resto del archivo.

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

-- Datos de clientes. La consigna no proporciona correos, por eso se dejan NULL.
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

-- La consigna no especifica registros para ventas. La tabla queda creada y vacía.

-- 4. Actividades SQL

-- 1. Mostrar todos los clientes registrados.
SELECT * FROM clientes;

-- 2. Mostrar todos los productos.
SELECT * FROM productos;

-- 3. Productos con precio mayor a $100.
SELECT * FROM productos
WHERE precio > 100;

-- 4. Productos con menos de 10 unidades en stock.
SELECT * FROM productos
WHERE stock < 10;

-- 5. Buscar producto por nombre (cambia el texto del parámetro).
SELECT * FROM productos
WHERE nombre ILIKE '%Laptop%';

-- 6. Actualizar el precio del Mouse a $15.
UPDATE productos
SET precio = 15.00
WHERE nombre = 'Mouse';

-- 7. Aumentar el stock de la Laptop en 5 unidades.
UPDATE productos
SET stock = stock + 5
WHERE nombre = 'Laptop';

-- 8. Eliminar un cliente de la tabla clientes.
-- Ejemplo: elimina a Carlos Vera solamente si no tiene ventas asociadas.
DELETE FROM clientes
WHERE nombre = 'Carlos' AND apellido = 'Vera';

-- 9. Productos ordenados de mayor a menor precio.
SELECT * FROM productos
ORDER BY precio DESC;

-- 10. Cantidad de productos existentes en la tienda.
SELECT COUNT(*) AS total_productos
FROM productos;
