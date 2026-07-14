USE tienda_online;

-- creamos indices para hacer mas rapidas las busquedas en las tablas 
CREATE INDEX idx_nombre_producto ON Productos(nombre);
CREATE INDEX idx_categoria_producto ON Productos(id_categoria);
CREATE INDEX idx_cliente_pedido ON Pedidos(id_cliente);

-- consultas de lectura cruzando datos con joins
-- sacamos los productos por su categoria correspondiente ordenando de menor a mayor precio
SELECT c.nombre AS categoria, p.nombre AS producto, p.precio 
FROM Productos p
JOIN Categorias c ON p.id_categoria = c.id_categoria
ORDER BY c.nombre, p.precio;

-- contamos cuantos pedidos pendientes tiene acumulados cada cliente
SELECT c.nombre, 
       COUNT(DISTINCT p.id_pedido) AS total_pendientes,
       (SELECT IFNULL(SUM(dp.cantidad * dp.precio_unitario), 0) 
        FROM Pedidos p2 
        JOIN Detalles_Pedido dp ON p2.id_pedido = dp.id_pedido 
        WHERE p2.id_cliente = c.id_cliente) AS total_compras
FROM Clientes c
JOIN Pedidos p ON c.id_cliente = p.id_cliente
WHERE p.estado = 'Pendiente'
GROUP BY c.id_cliente;

-- basandonos en los productos que mas 5 estrellas tienen, hacemos una lista de los productos que estan mejor valorados
SELECT p.nombre, AVG(r.calificacion) AS promedio
FROM Productos p
JOIN Reseñas r ON p.id_producto = r.id_producto
GROUP BY p.id_producto
ORDER BY promedio DESC
LIMIT 5;

-- borramos los procedimientos primero para poder recargar el script sin que marque error de duplicado
DROP PROCEDURE IF EXISTS sp_registrar_pedido;
DROP PROCEDURE IF EXISTS sp_registrar_reseña;
DROP PROCEDURE IF EXISTS sp_actualizar_stock;
DROP PROCEDURE IF EXISTS sp_cambiar_estado_pedido;
DROP PROCEDURE IF EXISTS sp_eliminar_reseñas_producto;
DROP PROCEDURE IF EXISTS sp_agregar_producto;
DROP PROCEDURE IF EXISTS sp_actualizar_cliente;
DROP PROCEDURE IF EXISTS sp_reporte_stock_bajo;

DELIMITER //

-- revisamos que un cliente no tenga mas de 5 pedidos pendientes antes de que compre de nuevo
CREATE PROCEDURE sp_registrar_pedido(IN p_cliente INT, IN p_producto INT, IN p_cantidad INT)
BEGIN
    DECLARE v_pendientes INT;
    DECLARE v_stock INT;
    
    SELECT COUNT(*) INTO v_pendientes FROM Pedidos WHERE id_cliente = p_cliente AND estado = 'Pendiente';
    SELECT stock INTO v_stock FROM Productos WHERE id_producto = p_producto;
    
    IF v_pendientes >= 5 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ya no se pueden realizar mas pedidos';
    ELSEIF v_stock < p_cantidad THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Stock insuficiente';
    ELSE
        INSERT INTO Pedidos (id_cliente, fecha_pedido, estado) VALUES (p_cliente, CURDATE(), 'Pendiente');
        INSERT INTO Detalles_Pedido (id_pedido, id_producto, cantidad, precio_unitario)
        VALUES (LAST_INSERT_ID(), p_producto, p_cantidad, (SELECT precio FROM Productos WHERE id_producto = p_producto));
    END IF;
END //

-- dejamos que el cliente haga una reseña sin antes verificar que realmente compró un producto
CREATE PROCEDURE sp_registrar_reseña(IN p_prod INT, IN p_cli INT, IN p_cal INT, IN p_com VARCHAR(255))
BEGIN
    DECLARE v_compra INT;
    SELECT COUNT(*) INTO v_compra FROM Detalles_Pedido d JOIN Pedidos p ON d.id_pedido = p.id_pedido 
    WHERE p.id_cliente = p_cli AND d.id_producto = p_prod;
    
    IF v_compra > 0 THEN
        INSERT INTO Reseñas (id_producto, id_cliente, calificacion, comentario, fecha) VALUES (p_prod, p_cli, p_cal, p_com, CURDATE());
    ELSE
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Este producto no se ha comprado por el cliente';
    END IF;
END //

-- restamos del stock los productos que se vayan vendiendo en la tienda
CREATE PROCEDURE sp_actualizar_stock(IN p_prod INT, IN p_cantidad INT)
BEGIN
    UPDATE Productos SET stock = stock - p_cantidad WHERE id_producto = p_prod;
END //

-- para actualizar el estatus del pedido when se envia o se entrega
CREATE PROCEDURE sp_cambiar_estado_pedido(IN p_pedido INT, IN p_nuevo_estado VARCHAR(20))
BEGIN
    UPDATE Pedidos SET estado = p_nuevo_estado WHERE id_pedido = p_pedido;
END //

-- elimina por completo todas las opiniones asignadas a un producto
CREATE PROCEDURE sp_eliminar_reseñas_producto(IN p_prod INT)
BEGIN
    DELETE FROM Reseñas WHERE id_producto = p_prod;
END //

-- mete un producto nuevo verificando que no exista otro con el mismo nombre en la misma categoria
CREATE PROCEDURE sp_agregar_producto(IN p_cat INT, IN p_nom VARCHAR(100), IN p_desc VARCHAR(255), IN p_precio DECIMAL(10,2), IN p_stock INT)
BEGIN
    DECLARE v_existe INT;
    SELECT COUNT(*) INTO v_existe FROM Productos WHERE nombre = p_nom AND id_categoria = p_cat;
    
    IF v_existe = 0 THEN
        INSERT INTO Productos (id_categoria, nombre, descripcion, precio, stock) VALUES (p_cat, p_nom, p_desc, p_precio, p_stock);
    ELSE
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El producto ya existe';
    END IF;
END //

-- cambia la direccion o el telefono de un cliente buscando por su id
CREATE PROCEDURE sp_actualizar_cliente(IN p_id INT, IN p_tel VARCHAR(15), IN p_dir VARCHAR(255))
BEGIN
    UPDATE Clientes SET telefono = p_tel, direccion = p_dir WHERE id_cliente = p_id;
END //

-- nos regresa una lista con los articulos que tienen menos de 5 unidades en el stock
CREATE PROCEDURE sp_reporte_stock_bajo()
BEGIN
    SELECT nombre, stock FROM Productos WHERE stock < 5;
END //

DELIMITER ;