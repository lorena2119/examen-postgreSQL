DROP PROCEDURE IF EXISTS pc_registrar_nueva_venta;
CREATE OR REPLACE PROCEDURE tienda_tech.pc_registrar_nueva_venta(p_id_cliente int, p_producto VARCHAR(200), p_cantidad int, total DECIMAL(10,2))
    LANGUAGE plpgsql AS
    $$
    BEGIN
        INSERT INTO tienda_tech.ventas(id_cliente, id_producto, cantidad, total, fecha)
        VALUES(p_id_cliente, (SELECT id FROM tienda_tech.productos WHERE nombre=p_producto), p_cantidad, total, CURRENT_DATE);
        RAISE NOTICE 'Se registró la venta exitosamente.';

    END;
    $$;

CALL tienda_tech.pc_registrar_nueva_venta(1003, 'Leche entera 1L', 3, 10000);