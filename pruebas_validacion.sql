USE tienda_online;

-- revisamos que el indice que acabamos de crear si este funcionando
EXPLAIN SELECT * FROM Productos WHERE nombre = 'Laptop ASUS';

-- llamamos a la tabla con los productos que tengan menos de 5 piezas disponibles ahorita
CALL sp_reporte_stock_bajo();

CALL sp_registrar_reseña(1, 15, 5, 'la laptop corre bien todos los juegos');

CALL sp_registrar_pedido(7, 10, 1);
CALL sp_registrar_pedido(7, 10, 1);
CALL sp_registrar_pedido(7, 10, 1);

-- primero verificamos cuantas unidades del celular moto edge tenemos en la base de datos
SELECT stock FROM Productos WHERE id_producto = 10;

-- luego simulamos que se hizo una venta de una pieza usando nuestro procedimiento para restar el stock
CALL sp_actualizar_stock(10, 1);

-- volvemos a consultar la misma tabla para confirmar que si se resto la unidad 
SELECT stock FROM Productos WHERE id_producto = 10;