-- creamos primero nuestra base de daros y posteriomente creamos cada una de neustras tablas
CREATE DATABASE tienda_online;
USE tienda_online;

-- guardamos todas las categorias en esta tabla
CREATE TABLE Categorias (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT, -- vamos a aumentar el id con el auto increment
    nombre VARCHAR(100),
    descripcion VARCHAR(255)
);

-- en esta tabla guardamos los datos de los cliente
CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    correo VARCHAR(150) UNIQUE, -- usamo unique para comprobar que no haya correos duplicados
    direccion VARCHAR(255),
    telefono VARCHAR(20)
);


-- creamos la tabla para almacenar nuestros productos
CREATE TABLE Productos (
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    descripcion VARCHAR(255),
    precio DECIMAL(10,2),
    stock INT CHECK (stock >= 0), -- con esto nos aseguramos de que el stock no sea negativo
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES Categorias(id_categoria) -- referenciamos la clave primeria de la tabla de categorias
);

-- guardamos en la tabla todos los pedidos existentes
CREATE TABLE Pedidos (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT,
    fecha_pedido DATE,
    estado VARCHAR(20),
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente) -- y volvemos a la tabla de clientes para a detalle el cliente que hizo la compra
);

-- aqui va el desglose de los articulos de cada pedido
CREATE TABLE Detalles_Pedido (
    id_detalle INT PRIMARY KEY AUTO_INCREMENT,
    id_pedido INT,
    id_producto INT,
    cantidad INT,
    precio_unitario DECIMAL(10,2),
    FOREIGN KEY (id_pedido) REFERENCES Pedidos(id_pedido), 
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto) 
);
-- creamos ka tabla y guardamos las opiniones de los clientes que compraron
CREATE TABLE Reseñas (
    id_reseña INT PRIMARY KEY AUTO_INCREMENT,
    id_producto INT,
    id_cliente INT,
    calificacion INT CHECK (calificacion >= 1 AND calificacion <= 5), -- con esta condición nos aseguramos de que las reseñas no pasen de 5 estrellas
    comentario VARCHAR(255),
    fecha DATE,
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto),
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
);