COPY cliente
FROM '/docker-entrypoint-initdb.d/clientes.csv'
CSV HEADER;

COPY producto
FROM '/docker-entrypoint-initdb.d/productos.csv'
CSV HEADER;

COPY pedido
FROM '/docker-entrypoint-initdb.d/pedidos.csv'
CSV HEADER;

COPY detalle_pedido
FROM '/docker-entrypoint-initdb.d/detalle_pedido.csv'
CSV HEADER;

COPY hecho_ventas
FROM '/docker-entrypoint-initdb.d/hecho_ventas.csv'
CSV HEADER;