-- 1️⃣ Listar los productos con stock menor a 200 unidades.
SELECT p.nombre as nombre_producto, c.descripcion as categoria, p.precio, p.stock 
FROM tienda_tech.productos as p
JOIN tienda_tech.categorias as c on c.id = p.id_categoria
WHERE stock < 200;

-- 2️⃣ Calcular ventas totales de un mes específico.
SELECT SUM(total) as total, DATE_TRUNC('month', fecha) as mes
FROM tienda_tech.ventas
WHERE DATE_TRUNC('month', fecha) = '2025-07-01 00:00:00+00'
GROUP BY mes;

-- 3️⃣ Obtener el cliente con más compras realizadas.
SELECT c.nombre as nombre, COUNT(v.id_cliente) as total_compras
FROM tienda_tech.clientes as c 
JOIN tienda_tech.ventas as v on c.id = v.id_cliente
GROUP BY c.nombre
ORDER BY total_compras DESC
LIMIT 1;

--4️⃣ Listar los productos más vendidos.
SELECT p.id as id_producto, p.nombre,
SUM(v.cantidad) AS unidades,
SUM(v.total) AS ingreso_total
FROM tienda_tech.ventas v
JOIN tienda_tech.productos p ON v.id_producto = p.id
GROUP BY p.id, p.nombre
ORDER BY unidades DESC
LIMIT 5;

-- 5️⃣ Consultar ventas realizadas en un rango de fechas.
SELECT *
FROM tienda_tech.ventas 
WHERE fecha BETWEEN '2025-07-03' AND '2025-07-03';

-- 6️⃣ Identificar clientes que no han comprado en los últimos 6 meses.

