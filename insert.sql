-- Active: 1755088825861@@127.0.0.1@5433@campus
-- tabla clientes
INSERT INTO tienda_tech.clientes (id, nombre, correo_electronico, numero_telefono) VALUES
(1001, 'Camila Ramírez Gómez', 'camila.ramirez@example.com', 300456),
(1002, 'Andrés Pardo Salinas', 'andres.pardo@example.com', 310987),
(1003, 'Valeria Gutiérrez Peña', 'valeria.gutierrez@example.com', 30122),
(1004, 'Juan Soto Cárdenas',  'juan.soto@example.com',   315555),
(1005, 'Luisa Fernández Ortiz', 'luisa.fernandez@example.com',  30288),
(1006, 'Carlos Muñoz Prieto',  'carlos.munoz@example.com',    301456),
(1007, 'Diana Rojas Castillo',  'diana.rojas@example.com',  312666),
(1008, 'Miguel Vargas Rincón',   'miguel.vargas@example.com',   320123);

-- tabla categorías
INSERT INTO tienda_tech.categorias (descripcion, estado) VALUES
('Café',       1),
('Lácteos',    1),
('Panadería',  1),
('Aseo',       1),
('Snacks',     1),
('Bebidas',    1);

-- tabla proveedores
INSERT INTO tienda_tech.proveedores (id, nombre, correo_electronico, numero_telefono) VALUES
(1001, 'Vanessa Ramírez Gómez', 'vanessa.ramirez@example.com', 317890),
(1002, 'Ramiro Pardo Santana', 'ramiro.pardo@example.com', 310987),
(1003, 'Valery Gutiérrez Peñaloza', 'valery.gutierrez@example.com', 303344),
(1004, 'Juan Santiago Cárdenas',  'juan.santi@example.com',   316677),
(1005, 'Laura Fernández Orduz', 'laura.fernandez@example.com',  309911),
(1006, 'Hugo Muñoz Petro',  'hugo.munoz@example.com',    301456),
(1007, 'Marcela Rueda Castillo',  'marcela.rueda@example.com',  312266),
(1008, 'Jhoulder Vargas Rincón',   'jhoulder.vargas@example.com',   320123);

-- tabla productos
INSERT INTO tienda_tech.productos (nombre, id_categoria, precio, stock, id_proveedor) VALUES
('Café de Colombia 500g',
 (SELECT id FROM tienda_tech.categorias WHERE descripcion='Café'), 28000.00,  250, 1001),
('Café Orgánico Sierra Nevada 250g',
 (SELECT id FROM tienda_tech.categorias WHERE descripcion='Café'), 22000.00,  180, 1001),
('Leche entera 1L',
 (SELECT id FROM tienda_tech.categorias WHERE descripcion='Lácteos'), 4200.00,  600, 1002),
('Yogur natural 1L',
 (SELECT id FROM tienda_tech.categorias WHERE descripcion='Lácteos'), 6000.00,  400, 1002),
('Pan campesino',
 (SELECT id FROM tienda_tech.categorias WHERE descripcion='Panadería'), 3500.00,  320, 1003),
('Croissant mantequilla',
 (SELECT id FROM tienda_tech.categorias WHERE descripcion='Panadería'), 2500.00,  500, 1003),
('Detergente líquido 1L',
 (SELECT id FROM tienda_tech.categorias WHERE descripcion='Aseo'), 12000.00,  260, 1004),
('Jabón en barra 3un',
 (SELECT id FROM tienda_tech.categorias WHERE descripcion='Aseo'), 8000.00,  300, 1004);

-- tabla ventas
INSERT INTO tienda_tech.ventas (id_cliente, id_producto, cantidad, total, fecha) VALUES
((SELECT id FROM tienda_tech.clientes WHERE nombre='Camila Ramírez Gómez'),
 (SELECT id FROM tienda_tech.productos WHERE nombre='Café de Colombia 500g'), 2, 56000.00, '2025-07-02 10:15:23'),
((SELECT id FROM tienda_tech.clientes WHERE nombre='Camila Ramírez Gómez'),
 (SELECT id FROM tienda_tech.productos WHERE nombre='Leche entera 1L'), 3, 12600.00, '2025-07-02 10:15:23'),
((SELECT id FROM tienda_tech.clientes WHERE nombre='Camila Ramírez Gómez'),
 (SELECT id FROM tienda_tech.productos WHERE nombre='Pan campesino'), 2, 7000.00, '2025-07-06 10:15:23');

-- 1002
INSERT INTO tienda_tech.ventas(id_cliente, id_producto, cantidad, total, fecha) VALUES
((SELECT id FROM tienda_tech.clientes WHERE nombre='Andrés Pardo Salinas'),
 (SELECT id FROM tienda_tech.productos WHERE nombre='Yogur natural 1L'), 4, 26000.00, '2025-07-03 18:45:10'),
((SELECT id FROM tienda_tech.clientes WHERE nombre='Andrés Pardo Salinas'),
 (SELECT id FROM tienda_tech.productos WHERE nombre='Detergente líquido 1L'), 5, 27500.00, '2025-07-03 18:45:10'),
((SELECT id FROM tienda_tech.clientes WHERE nombre='Andrés Pardo Salinas'),
 (SELECT id FROM tienda_tech.productos WHERE nombre='Jabón en barra 3un'), 2, 14000.00, '2025-07-03 18:45:10');

-- CC1003
-- INSERT INTO miscompras.compras_productos (id_compra, id_producto, cantidad, total, estado) VALUES
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1003' AND fecha='2025-07-05 09:05:00'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Detergente líquido 1L'), 1, 12000.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1003' AND fecha='2025-07-05 09:05:00'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Jabón en barra 3un'), 1,  8000.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1003' AND fecha='2025-07-05 09:05:00'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Agua sin gas 600ml'), 6, 13200.00, 1);

-- -- CC1001
-- INSERT INTO miscompras.compras_productos (id_compra, id_producto, cantidad, total, estado) VALUES
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1001' AND fecha='2025-07-10 14:22:40'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Café Orgánico Sierra Nevada 250g'), 1, 22000.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1001' AND fecha='2025-07-10 14:22:40'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Mermelada fresa 300g'), 1,  7500.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1001' AND fecha='2025-07-10 14:22:40'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Pan campesino'), 1,  3500.00, 1);

-- -- CC1004
-- INSERT INTO miscompras.compras_productos (id_compra, id_producto, cantidad, total, estado) VALUES
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1004' AND fecha='2025-07-12 11:11:11'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Yogur natural 1L'), 2, 12000.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1004' AND fecha='2025-07-12 11:11:11'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Té verde botella 500ml'), 3, 11400.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1004' AND fecha='2025-07-12 11:11:11'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Chocolate de mesa 250g'), 1,  9000.00, 1);

-- -- CC1005
-- INSERT INTO miscompras.compras_productos (id_compra, id_producto, cantidad, total, estado) VALUES
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1005' AND fecha='2025-07-15 19:35:05'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Café de Colombia 500g'), 1, 28000.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1005' AND fecha='2025-07-15 19:35:05'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Leche entera 1L'), 4, 16800.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1005' AND fecha='2025-07-15 19:35:05'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Gaseosa cola 1.5L'), 2, 13000.00, 1);

-- -- CC1006
-- INSERT INTO miscompras.compras_productos (id_compra, id_producto, cantidad, total, estado) VALUES
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1006' AND fecha='2025-07-18 08:55:30'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Detergente líquido 1L'), 2, 24000.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1006' AND fecha='2025-07-18 08:55:30'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Jabón en barra 3un'), 2, 16000.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1006' AND fecha='2025-07-18 08:55:30'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Agua sin gas 600ml'), 12, 26400.00, 1);

-- -- CC1007
-- INSERT INTO miscompras.compras_productos (id_compra, id_producto, cantidad, total, estado) VALUES
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1007' AND fecha='2025-07-20 16:01:00'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Croissant mantequilla'), 6, 15000.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1007' AND fecha='2025-07-20 16:01:00'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Café Orgánico Sierra Nevada 250g'), 2, 44000.00, 1);

-- -- CC1008
-- INSERT INTO miscompras.compras_productos (id_compra, id_producto, cantidad, total, estado) VALUES
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1008' AND fecha='2025-07-25 12:20:45'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Papas fritas 150g'), 10, 55000.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1008' AND fecha='2025-07-25 12:20:45'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Gaseosa cola 1.5L'), 5, 32500.00, 1);

-- -- CC1002
-- INSERT INTO miscompras.compras_productos (id_compra, id_producto, cantidad, total, estado) VALUES
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1002' AND fecha='2025-08-01 17:05:12'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Leche entera 1L'), 8, 33600.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1002' AND fecha='2025-08-01 17:05:12'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Yogur natural 1L'), 4, 24000.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1002' AND fecha='2025-08-01 17:05:12'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Pan campesino'), 4, 14000.00, 1);

-- -- CC1003
-- INSERT INTO miscompras.compras_productos (id_compra, id_producto, cantidad, total, estado) VALUES
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1003' AND fecha='2025-08-02 10:40:33'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Té verde botella 500ml'), 5, 19000.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1003' AND fecha='2025-08-02 10:40:33'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Agua sin gas 600ml'), 10, 22000.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1003' AND fecha='2025-08-02 10:40:33'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Maní salado 200g'), 3, 21000.00, 1);

-- -- CC1004
-- INSERT INTO miscompras.compras_productos (id_compra, id_producto, cantidad, total, estado) VALUES
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1004' AND fecha='2025-08-05 13:50:00'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Chocolate de mesa 250g'), 2, 18000.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1004' AND fecha='2025-08-05 13:50:00'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Mermelada fresa 300g'), 2, 15000.00, 1),
-- ((SELECT id_compra FROM miscompras.compras WHERE id_cliente='CC1004' AND fecha='2025-08-05 13:50:00'),
--  (SELECT id_producto FROM miscompras.productos WHERE nombre='Café de Colombia 500g'), 1, 28000.00, 1);