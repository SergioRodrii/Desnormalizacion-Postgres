-- Query para obtener los pedidos con sus detalles, incluyendo información del cliente y del producto (Normalizada)
EXPLAIN ANALYZE
SELECT 
    c.nombre AS cliente,
    c.ciudad,
    p.fecha,
    pr.nombre AS producto,
    dp.cantidad,
    pr.precio,
    (dp.cantidad * pr.precio) AS total_producto
FROM detalle_pedido dp
JOIN pedido p          ON dp.id_pedido = p.id_pedido
JOIN cliente c         ON p.id_cliente = c.id_cliente
JOIN producto pr       ON dp.id_producto = pr.id_producto;


-- Query creacion tabla hecho_ventas (Desnormalizada)
CREATE TABLE hecho_ventas (
    id_hecho SERIAL PRIMARY KEY,

    id_cliente INT NOT NULL,
    nombre_cliente VARCHAR(150) NOT NULL,
    ciudad_cliente VARCHAR(100),

    id_pedido INT NOT NULL,
    fecha_pedido DATE NOT NULL,

    id_producto INT NOT NULL,
    nombre_producto VARCHAR(150) NOT NULL,
    precio_unitario NUMERIC(10,2) NOT NULL,

    id_detalle INT NOT NULL,
    cantidad INT NOT NULL,

    total_linea NUMERIC(12,2) GENERATED ALWAYS AS (cantidad * precio_unitario) STORED
);


-- Query creacion indices para hecho_ventas
CREATE INDEX idx_hecho_fecha 
    ON hecho_ventas(fecha_pedido);

CREATE INDEX idx_hecho_ciudad_fecha 
    ON hecho_ventas(ciudad_cliente, fecha_pedido);


-- Query para obtener los pedidos con sus detalles desde la tabla desnormalizada hecho_ventas
EXPLAIN ANALYZE
SELECT
    nombre_cliente AS cliente,
    ciudad_cliente AS ciudad,
    fecha_pedido   AS fecha,
    nombre_producto AS producto,
    cantidad,
    precio_unitario AS precio,
    total_linea AS total_producto
FROM hecho_ventas;

