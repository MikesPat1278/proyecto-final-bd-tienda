-- seleccionamos la base de tienda online para empezar a agregarle los datos 
USE tienda_online;

-- agregamos en las categorias los tipos de productos 
insert into Categorias (nombre, descripcion) values
('Laptops', 'laptops para escuela y juegos'),
('Telefonos', 'celulares de varias marcas'),
('Accesorios', 'mouse y teclados'),
('Audio', 'audifonos inalambricos y bocinas'),
('Componentes', 'componentes de pc');

-- agregamos a nuestros clientes su nmbre, correo, dirección y teléfono
insert into Clientes (nombre, correo, direccion, telefono) values
('Carlos Mancera', 'carlitos_g@gmail.com', 'av constituyentes 100', '1947365965'),
('Ana Lidia', 'ana.99@gmail.com', 'vasco de quiroga', '06398603265'),
('Luis Esquivel', 'luisesq@yahoo.com', 'prolongacion reforma', '5619121314'),
('Maria Lopez', 'marlop@gmail.com', 'camino al desierto de los leones 45', '8749795628'),
('Jorge Rdz', 'jorge.rdz@gmail.com', 'santa fe 890 depa 4', '5556789012'),
('Sofia Perez', 'sofi_p@gmail.com', 'av italia 12', '6450256023'),
('Miguel Esquivel', 'miguel.esquivel@cua.uam.mx', 'uam cuajimalpa', '5619121412'),
('Laura garcia', 'laugarcia@gmail.com', 'reforma 500', '1234567891'),
('Pedro Sanchez', 'pedrosanchez@gmail.com', 'insurgentes sur 1200', '0987654321'),
('Guillermo Monroy', 'gmonroy@cua.uam.mx', 'colonia del valle', '0129834765'),
('Francisco de Asis', 'flopez@cua.uam.mx', 'polanco 77', '5511223344'),
('Diana Ibet', 'droman@cua.uam.mx', 'condesa 88', '4657439021'),
('Jorge Stefan', 'jscruz@cua.uam.mx', 'roma norte 99', '5533445566'),
('Beatriz Garcia', 'betriz.garcia@cua.uam.mx', 'av toluca 111', '0183657492'),
('Roberto Torres', 'beto.torres@gmail.com', 'coyoacan centro', '5555667788');

-- agregamos en el stock los productos, son 30 en total
insert into Productos (nombre, descripcion, precio, stock, id_categoria) values
('Laptop HP', '16gb ram y disco de 512', 14999, 10, 1),
('Laptop ASUS', 'laptop gamer rtx 4060', 27500, 4, 1), 
('Dell', 'core i5', 11999.00, 12, 1),
('MacBook Air M2', 'macbook color gris 256gb', 21500, 7, 1),
('Lenovo ThinkPad', 'laptop de trabajo', 18450, 3, 1), 
('iPhone 15 Pro', '128g', 2399, 15, 2),
('Galaxy S24', 'samsung color negro', 19500, 8, 2),
('Redmi Note 13', 'xiaomi', 5800, 25, 2),
('Google Pixel 8', 'pixel negro', 15999, 6, 2),
('Moto Edge 50', 'motorola', 10500,2, 2), 
('Teclado Mecanico Logitech', 'teclado con luces rgb', 1450, 20, 3),
('Mouse Razer', 'mouse inalambrico', 1150, 18, 3),
('Monitor MSI 27', 'monitor curvo 144hz', 4300, 9, 3),
('Tapete Mouse XL', 'tapete grande', 280, 50, 3),
('Hub USB C', 'adaptador con hdmi', 650, 14, 3),
('Audifonos Sony', 'audifonos grandes', 7200, 11, 4),
('Bocina JBL', 'bocina contra agua', 2100, 16, 4),
('AirPods Pro', 'audifonos de apple', 4899, 13, 4),
('HyperX Cloud', 'audifonos para xbox/pc', 1750, 22, 4),
('Alexa Echo', 'alexa bolita', 999, 30, 4),
('RTX 4070', 'tarjeta grafica 12gb', 13800, 5, 5),
('Ryzen 7', 'procesador amd', 6200, 10, 5),
('Intel i7', 'procesador intel nuevo', 7500, 8, 5),
('RAM Corsair 16GB', 'memoria ddr5', 1550, 40, 5),
('SSD Kingston 1TB', 'disco solido', 1350, 35, 5),
('Fuente 750W', 'fuente certificada', 1900, 12, 5),
('Gabinete NZXT', 'gabinete blanco con cristal', 1850, 6, 5),
('Enfriamiento Liquido', 'radiador', 2400, 4, 5), 
('Pasta Termica', 'jeringa de pasta', 200, 100, 5),
('Tarjeta Madre', 'tarjeta asus', 3600, 7, 5);

-- hacemos los registros de los pedidos del mes de julio entre entregados y pendientes
insert into Pedidos (id_cliente, fecha_pedido, estado) values
(1, '2026-07-02', 'Entregado'), (2, '2026-07-03', 'Entregado'),
(3, '2026-07-03', 'Enviado'), (4, '2026-07-05', 'Pendiente'),
(5, '2026-07-06', 'Pendiente'), (6, '2026-07-06', 'Entregado'),
(7, '2026-07-08', 'Pendiente'), (8, '2026-07-08', 'Enviado'),
(9, '2026-07-09', 'Pendiente'), (10, '2026-07-10', 'Entregado'),
(11, '2026-07-10', 'Pendiente'), (12, '2026-07-11', 'Enviado'),
(13, '2026-07-12', 'Pendiente'), (14, '2026-07-12', 'Entregado'),
(15, '2026-07-13', 'Pendiente'), (1, '2026-07-13', 'Pendiente'), 
(2, '2026-07-14', 'Pendiente'), (3, '2026-07-14', 'Pendiente'),
(7, '2026-07-15', 'Pendiente'), (7, '2026-07-15', 'Pendiente'); 

-- aqui unimos que compro cada quien, y unimos (referenciamos) el id del pedido con el del producto
insert into Detalles_Pedido (id_pedido, id_producto, cantidad, precio_unitario) values
(1, 1, 1, 14999), (1, 11, 1, 1450),
(2, 6, 1, 23999), (2, 14, 2, 280),
(3, 21, 1, 13800), (3, 24, 2, 1550),
(4, 3, 1, 11999),
(5, 16, 1, 7200), (5, 12, 1, 1150),
(6, 7, 1, 19500),
(7, 2, 1, 27500),
(8, 22, 1, 6200), (8, 30, 1, 3600),
(9, 13, 1, 4300),
(10, 4, 1, 21500),
(11, 8, 1, 5800),
(12, 17, 2, 2100),
(13, 23, 1, 7500), (13, 25, 1, 1350.00),
(14, 9, 1, 15999),
(15, 18, 1, 4899),
(16, 26, 1, 1900),
(17, 19, 1, 1750),
(18, 27, 1, 1850),
(19, 10, 1, 10500);

-- agregamos reseñas asegurandonos que la calificacion no pase de 5 por la restriccion que ya establecimos
insert into Reseñas (id_producto, id_cliente, calificacion, comentario, fecha) values
(1, 1, 5, 'buena calida de construccion en la coputadora', '2026-07-04'),
(11, 1, 4, 'el teclado al ser mecanico es ruidoso', '2026-07-05'),
(6, 2, 5, 'el iphone funciona correctamnete', '2026-07-05'),
(14, 2, 3, 'es de buena calidad pero se ensucia rapido', '2026-07-06'),
(21, 3, 5, 'puede ejecutar cualquier juego sin problemas', '2026-07-07'),
(3, 4, 4, 'por el precio es de calidad decente', '2026-07-08'),
(16, 5, 5, 'tiene buena calidad de audio y cancelacion de ruido', '2026-07-10'),
(7, 6, 4, 'la camara toma fotos de calidad', '2026-07-11'),
(22, 8, 5, 'al ser nuevo el procesador es muy rapido', '2026-07-12'),
(4, 10, 5, 'la duracion de la bateria es muy larga', '2026-07-14');