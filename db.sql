CREATE SCHEMA IF NOT EXISTS tienda_tech;

SET search_path TO tienda_tech;

CREATE TABLE tienda_tech.productos(
    "id" SERIAL NOT NULL,
    "nombre" VARCHAR(250) NOT NULL,
    "id_categoria" INTEGER NOT NULL,
    "precio" DECIMAL(8, 2) NOT NULL,
    "stock" INTEGER NULL,
    "id_proveedor" INTEGER NOT NULL
);
ALTER TABLE
    tienda_tech.productos ADD PRIMARY KEY("id");
CREATE TABLE tienda_tech.clientes(
    "id" SERIAL NOT NULL,
    "nombre" VARCHAR(255) NOT NULL,
    "correo_electronico" VARCHAR(255) NOT NULL,
    "numero_telefono" DECIMAL(8, 2) NOT NULL
);
ALTER TABLE
    tienda_tech.clientes ADD PRIMARY KEY("id");
ALTER TABLE
    tienda_tech.clientes ADD CONSTRAINT "clientes_correo_electronico_unique" UNIQUE("correo_electronico");
CREATE TABLE tienda_tech.ventas(
    "id" SERIAL NOT NULL,
    "id_producto" INTEGER NOT NULL,
    "id_cliente" INTEGER NOT NULL,
    "cantidad" INTEGER NOT NULL,
    "total" DECIMAL(8, 2) NOT NULL,
    "fecha" DATE NOT NULL
);
ALTER TABLE
    tienda_tech.ventas ADD PRIMARY KEY("id");
CREATE TABLE tienda_tech.proveedores(
    "id" SERIAL NOT NULL,
    "nombre" VARCHAR(255) NOT NULL,
    "numero_telefono" DECIMAL(8, 2) NOT NULL,
    "correo_electronico" VARCHAR(255) NOT NULL
);
ALTER TABLE
    tienda_tech.proveedores ADD PRIMARY KEY("id");
ALTER TABLE
    tienda_tech.proveedores ADD CONSTRAINT "proveedores_correo_electronico_unique" UNIQUE("correo_electronico");
CREATE TABLE tienda_tech.categorias(
    "id" SERIAL NOT NULL,
    "descripcion" VARCHAR(255) NOT NULL,
    "estado" SMALLINT NOT NULL
);
ALTER TABLE
    tienda_tech.categorias ADD PRIMARY KEY("id");
ALTER TABLE
    tienda_tech.ventas ADD CONSTRAINT "ventas_id_cliente_foreign" FOREIGN KEY("id_cliente") REFERENCES "clientes"("id");
ALTER TABLE
    tienda_tech.productos ADD CONSTRAINT "productos_id_categoria_foreign" FOREIGN KEY("id_categoria") REFERENCES "categorias"("id");
ALTER TABLE
    tienda_tech.ventas ADD CONSTRAINT "ventas_id_producto_foreign" FOREIGN KEY("id_producto") REFERENCES "productos"("id");
ALTER TABLE
    tienda_tech.productos ADD CONSTRAINT "productos_id_proveedor_foreign" FOREIGN KEY("id_proveedor") REFERENCES "proveedores"("id");