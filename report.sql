/* =======================================================
   SISTEMA DE VENTAS - REPORTE SQL
======================================================= */

-- NIVEL 1 - Consultas Básicas

-- 1. Mostrar todos los clientes registrados.
SELECT * FROM clientes;

-- 2. Mostrar todos los productos disponibles.
SELECT * FROM productos;

-- 3. Mostrar todas las ventas realizadas.
SELECT * FROM ventas;

-- 4. Mostrar solo el nombre y email de los clientes.
SELECT nombre, email FROM clientes;

-- 5. Mostrar solo el nombre y precio de los productos.
SELECT nombre, precio FROM productos;


-- NIVEL 2 - Filtros y orden

-- 1. Mostrar los productos cuyo precio sea mayor a 50000.
SELECT * FROM productos WHERE precio > 50000;

-- 2. Mostrar las ventas realizadas en la fecha 2026-04-02.
SELECT * FROM ventas WHERE fecha = '2026-04-02';

-- 3. Mostrar los productos ordenados de mayor a menor precio.
SELECT * FROM productos ORDER BY precio DESC;

-- 4. Mostrar los clientes ordenados alfabéticamente por nombre.
SELECT * FROM clientes ORDER BY nombre ASC;

-- 5. Mostrar los detalles de venta cuya cantidad sea mayor o igual a 2.
SELECT * FROM detalle_venta WHERE cantidad >= 2;


-- NIVEL 3 - Agregaciones

-- 1. ¿Cuántos clientes existen en total?
SELECT COUNT(*) AS total_clientes FROM clientes;

-- 2. ¿Cuántos productos existen en total?
SELECT COUNT(*) AS total_productos FROM productos;

-- 3. ¿Cuántas ventas existen en total?
SELECT COUNT(*) AS total_ventas FROM ventas;

-- 4. ¿Cuál es el precio promedio de los productos?
SELECT AVG(precio) AS precio_promedio FROM productos;

-- 5. ¿Cuál es la suma total de precios de todos los productos?
SELECT SUM(precio) AS suma_total_precios FROM productos;


-- NIVEL 4 - JOIN

-- 1. Mostrar cada venta con: nombre del cliente, fecha de la venta.
SELECT c.nombre AS nombre_cliente, v.fecha 
FROM ventas v
JOIN clientes c ON v.id_cliente = c.id_cliente;

-- 2. Mostrar el detalle de ventas con: id de la venta, nombre del producto, cantidad.
SELECT dv.id_venta, p.nombre AS nombre_producto, dv.cantidad 
FROM detalle_venta dv
JOIN productos p ON dv.id_producto = p.id_producto;

-- 3. Mostrar: nombre del cliente, id de la venta, fecha.
SELECT c.nombre AS nombre_cliente, v.id_venta, v.fecha 
FROM ventas v
JOIN clientes c ON v.id_cliente = c.id_cliente;

-- 4. Mostrar: nombre del producto, cantidad vendida, id de la venta.
SELECT p.nombre AS nombre_producto, dv.cantidad AS cantidad_vendida, dv.id_venta 
FROM detalle_venta dv
JOIN productos p ON dv.id_producto = p.id_producto;


-- NIVEL 5 - GROUP BY + HAVING

-- 1. Mostrar cuántas ventas ha realizado cada cliente.
SELECT c.nombre, COUNT(v.id_venta) AS total_ventas 
FROM clientes c
JOIN ventas v ON c.id_cliente = v.id_cliente
GROUP BY c.id_cliente, c.nombre;

-- 2. Mostrar solo los clientes que han realizado más de una venta.
SELECT c.nombre, COUNT(v.id_venta) AS total_ventas 
FROM clientes c
JOIN ventas v ON c.id_cliente = v.id_cliente
GROUP BY c.id_cliente, c.nombre
HAVING COUNT(v.id_venta) > 1;

-- 3. Mostrar cuántas veces aparece cada producto en detalle_venta.
SELECT p.nombre, COUNT(dv.id_detalle) AS apariciones 
FROM productos p
JOIN detalle_venta dv ON p.id_producto = dv.id_producto
GROUP BY p.id_producto, p.nombre;

-- 4. Mostrar solo los productos que aparecen más de una vez en el detalle de ventas.
SELECT p.nombre, COUNT(dv.id_detalle) AS apariciones 
FROM productos p
JOIN detalle_venta dv ON p.id_producto = dv.id_producto
GROUP BY p.id_producto, p.nombre
HAVING COUNT(dv.id_detalle) > 1;

-- 5. Mostrar las ventas que tienen más de un producto asociado.
SELECT id_venta, COUNT(id_producto) AS cantidad_productos 
FROM detalle_venta
GROUP BY id_venta
HAVING COUNT(id_producto) > 1;

-- 6. Mostrar los clientes cuya suma total de unidades compradas sea mayor a 2.
SELECT c.nombre, SUM(dv.cantidad) AS total_unidades_compradas
FROM clientes c
JOIN ventas v ON c.id_cliente = v.id_cliente
JOIN detalle_venta dv ON v.id_venta = dv.id_venta
GROUP BY c.id_cliente, c.nombre
HAVING SUM(dv.cantidad) > 2;


-- NIVEL 6 - Consulta trampa

-- 1. Crear una consulta correctamente escrita que no devuelva resultados y explicar por qué.
SELECT * FROM productos WHERE precio < 0;

/* EXPLICACIÓN: 
El resultado vacío es correcto porque al momento de crear la tabla "productos" 
en schema.sql, se incluyó una restricción CHECK (precio > 0). Esto significa 
que la base de datos no permite guardar ningún producto con precio negativo 
o cero. Por lo tanto, buscar un precio menor a 0 siempre devolverá 0 resultados.
*/