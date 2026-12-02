CREATE DATABASE IF NOT EXISTS tienda_en_linea CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE tienda_en_linea;

-- Crear Tablas

CREATE TABLE `clientes` (
  `id_cliente` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `correo` varchar(150) NOT NULL,
  `telefono` varchar(25) DEFAULT NULL,
  `ciudad` varchar(100) NOT NULL,
  `pais` varchar(100) NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL AUTO_INCREMENT,
  `sku` varchar(50) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `categoria` varchar(100) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `stock_minimo` int(11) NOT NULL DEFAULT 0,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `creado_en` datetime NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_producto`),
  UNIQUE KEY `sku` (`sku`),
  CONSTRAINT `chk_producto_precio` CHECK (`precio` >= 0),
  CONSTRAINT `chk_producto_stock` CHECK (`stock` >= 0),
  CONSTRAINT `chk_producto_stock_minimo` CHECK (`stock_minimo` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `pedidos` (
  `id_pedido` int(11) NOT NULL AUTO_INCREMENT,
  `numero_pedido` varchar(50) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `estado` enum('pendiente','entregado','cancelado') NOT NULL DEFAULT 'pendiente',
  `metodo_pago` varchar(50) NOT NULL,
  `direccion_envio` varchar(250) NOT NULL,
  `ciudad_envio` varchar(150) NOT NULL,
  `costo_envio` decimal(10,2) NOT NULL DEFAULT 0.00,
  `entregado_en` timestamp NULL DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_pedido`),
  UNIQUE KEY `numero_pedido` (`numero_pedido`),
  KEY `pedidos_cliente` (`id_cliente`),
  CONSTRAINT `pedidos_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`),
  CONSTRAINT `chk_costo_envio` CHECK (`costo_envio` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `detalle_pedido` (
  `id_detalle` int(11) NOT NULL AUTO_INCREMENT,
  `id_pedido` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `descuento_porcentaje` decimal(5,2) NOT NULL DEFAULT 0.00,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_detalle`),
  KEY `detalle_pedido_pedidos` (`id_pedido`),
  KEY `detalle_pedido_productos` (`id_producto`),
  CONSTRAINT `detalle_pedido_pedidos` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`),
  CONSTRAINT `detalle_pedido_productos` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`),
  CONSTRAINT `chk_cantidad` CHECK (`cantidad` > 0),
  CONSTRAINT `chk_precio_unitario` CHECK (`precio_unitario` >= 0),
  CONSTRAINT `chk_descuento` CHECK (`descuento_porcentaje` between 0 and 100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Insertar datos en tabla clientes, productos, pedidos y detalle_pedido. 

INSERT INTO clientes (nombre, apellido, correo, telefono, ciudad, pais, activo) VALUES
('Rachel', 'Sanchez', 'RachelSanchez1@gmail.com', '0414-1112233', 'Caracas', 'Venezuela', 1),
('Jose', 'Aponte', 'JoseAponte2@gmail.com', '0424-2223344', 'Trujillo', 'Venezuela', 1),
('Ali', 'Rosales', 'AliRosales3@gmail.com', NULL, 'Valencia', 'Venezuela', 1),
('Rafael', 'Perez', 'RafaelPerez4@gmail.com', '0412-3334455', 'Barinas', 'Venezuela', 1),
('Joselin', 'Aponte', 'JoselinAponte5@gmail.com', '0416-4445566', 'Mérida', 'Venezuela', 1),
('Sofia', 'Marin', 'SofiaMarin6@gmail.com', NULL, 'Barquisimeto', 'Venezuela', 1),
('Marcos', 'Sanchez', 'MarcosSanchez7@gmail.com', '0414-5556677', 'San Cristobal', 'Venezuela', 1),
('Antonio', 'Lopez', 'AntonioLopez8@gmail.com', NULL, 'Bocono', 'Venezuela', 1),
('Juan', 'Torres', 'JuanTorres9@gmail.com', '0424-6667788', 'Maracay', 'Venezuela', 1),
('Ana', 'Gomez', 'AnaGomez0@gmail.com', '0412-7778899', 'Valera', 'Venezuela', 0);

INSERT INTO productos (sku, nombre, descripcion, categoria, precio, stock, stock_minimo, activo) VALUES
('ROP-001', 'Camiseta Básica Algodón Blanca', '100% algodón peinado, corte regular', 'Camisetas', 18.00, 20, 6, 1),
('ROP-002', 'Camiseta Oversize Negra', 'Algodón grueso 220g, cuello redondo', 'Camisetas', 24.50, 3, 8, 1),
('ROP-003', 'Jean Clásico Recto Azul', 'Denim rígido tiro medio, lavado medio', 'Pantalones', 45.00, 14, 5, 1),
('ROP-004', 'Pantalón Cargo Beige', 'Gabardina elástica con bolsillos laterales', 'Pantalones', 49.90, 2, 6, 1),
('ROP-005', 'Chaqueta Denim Vintage', 'Forro interior ligero, botones metálicos', 'Abrigos', 68.00, 10, 4, 1),
('ROP-006', 'Sudadera con Capucha Gris', NULL, 'Abrigos', 38.50, 4, 10, 1),
('ROP-007', 'Vestido Midi Floral', 'Tela fluida ligera, escote en V', 'Vestidos', 42.00, 11, 4, 1),
('ROP-008', 'Falda Plisada Negra', 'Cintura elástica, largo midi', 'Vestidos', 32.00, 0, 5, 1),
('ROP-009', 'Gorra Bordada Minimalista', 'Visera curva, cierre ajustable metálico', 'Accesorios', 15.00, 9, 3, 1),
('ROP-010', 'Cinturón de Cuero Sintético', NULL, 'Accesorios', 16.50, 15, 5, 0),
('ROP-011', 'Bufanda de Lana', NULL, 'Accesorios', 18.50, 8, 5, 0);

INSERT INTO pedidos (numero_pedido, id_cliente, estado, metodo_pago, direccion_envio, ciudad_envio, costo_envio, entregado_en, creado_en) VALUES 
('ORD-2026-001', 1, 'entregado', 'Tarjeta de Crédito', 'Av. Francisco de Miranda, Edif. Parque, Piso 4', 'Caracas', 5.00, '2026-10-05 18:30:00', '2026-10-02 14:15:00'), 
('ORD-2026-002', 2, 'entregado', 'Transferencia', 'Av. Independencia, Sector Santa Rosa, Casa 14', 'Trujillo', 4.50, '2026-10-10 20:00:00', '2026-10-07 13:20:00'), 
('ORD-2026-003', 3, 'entregado', 'Pago Móvil', 'Urb. El Viñedo, Calle 138, Res. El Sol, Apto 3B', 'Valencia', 6.00, '2026-10-15 15:45:00', '2026-10-12 19:40:00'), 
('ORD-2026-004', 4, 'pendiente', 'Tarjeta de Débito', 'Av. 23 de Enero, Urb. Alto Barinas, Casa 22', 'Barinas', 4.00, NULL, '2026-10-20 16:10:00'), 
('ORD-2026-005', 5, 'entregado', 'Pago Móvil', 'Av. Las Américas, Res. Los Andes, Torre A', 'Mérida', 5.50, '2026-10-28 21:10:00', '2026-10-25 12:50:00'), 
('ORD-2026-006', 1, 'entregado', 'Tarjeta de Crédito', 'Av. Francisco de Miranda, Edif. Parque, Piso 4', 'Caracas', 0.00, '2026-11-04 17:20:00', '2026-11-01 22:05:00'),
('ORD-2026-007', 6, 'pendiente', 'Transferencia', 'Carrera 19 con Calle 25, Edif. Lara, Local 4', 'Barquisimeto', 6.50, NULL, '2026-11-08 15:30:00'),
('ORD-2026-008', 7, 'pendiente', 'Zelle', 'Barrio Obrero, Carrera 21, Casa 45', 'San Cristobal', 5.00, NULL, '2026-11-12 20:45:00'),
('ORD-2026-009', 2, 'cancelado', 'Transferencia', 'Av. Independencia, Sector Santa Rosa, Casa 14', 'Trujillo', 4.50, NULL, '2026-11-16 14:20:00'),
('ORD-2026-010', 8, 'pendiente', 'Pago Móvil', 'Calle Bolívar, Sector La Sabanita, Casa 9', 'Bocono', 3.50, NULL, '2026-11-20 23:15:00'),
('ORD-2026-011', 3, 'entregado', 'Pago Móvil', 'Urb. El Viñedo, Calle 138, Res. El Sol, Apto 3B', 'Valencia', 6.00, '2026-11-04 19:20:00', '2026-11-01 14:00:00'),
('ORD-2026-012', 3, 'entregado', 'Transferencia', 'Urb. El Viñedo, Calle 138, Res. El Sol, Apto 3B', 'Valencia', 6.00, '2026-11-12 15:10:00', '2026-11-09 18:30:00'),
('ORD-2026-013', 4, 'entregado', 'Tarjeta de Débito', 'Av. 23 de Enero, Urb. Alto Barinas, Casa 22', 'Barinas', 4.00, '2026-11-06 20:45:00', '2026-11-03 13:15:00'),
('ORD-2026-014', 4, 'entregado', 'Pago Móvil', 'Av. 23 de Enero, Urb. Alto Barinas, Casa 22', 'Barinas', 4.00, '2026-11-15 14:30:00', '2026-11-12 21:00:00'),
('ORD-2026-015', 4, 'entregado', 'Tarjeta de Crédito', 'Av. 23 de Enero, Urb. Alto Barinas, Casa 22', 'Barinas', 4.00, '2026-11-22 18:00:00', '2026-11-19 15:40:00');

INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario, descuento_porcentaje) VALUES 
(1, 1, 2, 18.00, 10.00), 
(1, 3, 1, 45.00, 0.00), 
(1, 5, 1, 68.00, 15.00), 
(2, 2, 1, 24.50, 0.00), 
(2, 4, 1, 49.90, 5.00), 
(3, 6, 2, 38.50, 10.00), 
(3, 7, 1, 42.00, 0.00), 
(4, 1, 3, 18.00, 0.00), 
(5, 8, 1, 32.00, 0.00), 
(6, 2, 2, 24.50, 10.00), 
(6, 3, 1, 45.00, 0.00), 
(7, 5, 1, 68.00, 0.00), 
(8, 7, 2, 42.00, 15.00), 
(9, 1, 1, 18.00, 0.00), 
(9, 4, 1, 49.90, 0.00), 
(10, 6, 1, 38.50, 0.00),
(11, 1, 2, 18.00, 0.00),
(11, 9, 1, 15.00, 10.00),
(12, 5, 1, 68.00, 5.00),
(13, 3, 1, 45.00, 0.00),
(13, 2, 2, 24.50, 10.00),
(14, 4, 1, 49.90, 0.00),
(15, 7, 1, 42.00, 15.00),
(15, 9, 2, 15.00, 0.00);

