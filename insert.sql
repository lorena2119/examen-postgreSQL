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
