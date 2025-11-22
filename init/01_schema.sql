CREATE TABLE cliente (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    ciudad VARCHAR(100)
);

CREATE TABLE producto (
    id_producto SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    precio NUMERIC(10,2) NOT NULL
);

CREATE TABLE pedido (
    id_pedido SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL,
    fecha DATE NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

CREATE TABLE detalle_pedido (
    id_detalle SERIAL PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido),
    FOREIGN KEY (id_producto) REFERENCES producto(id_producto)
);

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
