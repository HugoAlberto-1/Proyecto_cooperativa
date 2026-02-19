-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 19-02-2026 a las 16:47:40
-- Versión del servidor: 8.0.39
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `proyecto_cooperativa`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `Id_cliente` int NOT NULL,
  `Nombre` varchar(100) DEFAULT NULL,
  `DUI` varchar(10) DEFAULT NULL,
  `NIT` varchar(17) DEFAULT NULL,
  `Contacto` varchar(50) DEFAULT NULL,
  `Tipo_cliente` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compra`
--

CREATE TABLE `compra` (
  `Id_compra` int NOT NULL,
  `Fecha` date DEFAULT NULL,
  `Id_empleado` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `compra`
--

INSERT INTO `compra` (`Id_compra`, `Fecha`, `Id_empleado`) VALUES
(2, '2025-07-17', 'MAR01'),
(3, '2025-07-17', 'FELX01'),
(4, '2025-07-17', 'FELX01'),
(5, '2025-07-20', '1'),
(6, '2025-07-20', '1'),
(7, '2025-07-20', '1'),
(8, '2025-07-20', '1'),
(9, '2025-07-20', '1'),
(10, '2025-07-22', '1'),
(11, '2025-07-22', '1'),
(12, '2025-07-22', '1'),
(13, '2025-07-22', '1'),
(14, '2025-07-22', '1'),
(15, '2025-07-22', '1'),
(16, '2025-07-22', '1'),
(17, '2025-07-24', '1'),
(18, '2025-07-24', '1'),
(19, '2025-07-24', '1'),
(20, '2025-07-24', '1'),
(21, '2025-07-24', '1'),
(22, '2025-08-04', '1'),
(23, '2025-08-04', '1'),
(24, '2025-08-05', '1'),
(25, '2025-08-07', '1'),
(26, '2025-08-21', '1'),
(27, '2025-08-25', '1'),
(28, '2025-08-26', '1'),
(29, '2025-08-26', '1');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleado`
--

CREATE TABLE `empleado` (
  `id_empleado` int NOT NULL,
  `Usuario` varchar(50) NOT NULL,
  `Nombre` varchar(100) DEFAULT NULL,
  `DUI` varchar(10) DEFAULT NULL,
  `Contacto` varchar(50) DEFAULT NULL,
  `Contrasena` varchar(255) DEFAULT NULL,
  `Nivel_usuario` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `empleado`
--

INSERT INTO `empleado` (`id_empleado`, `Usuario`, `Nombre`, `DUI`, `Contacto`, `Contrasena`, `Nivel_usuario`) VALUES
(1, 'MAR01', 'Margarita Humbes', '061234857', '79227943', 'jujutla123', 'Vendedora'),
(2, 'FELX01', 'Felix Hernandez', '323432456', '61234322', 'jujutla123', 'Vendedor'),
(3, 'Hugo_Alberto', 'Hugo Alberto', '061238454', '79226076', 'Administrador', 'Vendedora'),
(7, 'Ernesto', 'Hugo Alberto', '123456543', '89743948', 'Hola', 'Vendedora'),
(8, 'HugoAlberto', 'Hugo Alberto', '061234756', '79228045', 'hola', 'Vendedora');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `Cod_barra` varchar(20) NOT NULL,
  `Nombre` varchar(100) DEFAULT NULL,
  `tipo_producto` enum('Perecedero','No perecedero') DEFAULT 'No perecedero'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`Cod_barra`, `Nombre`, `tipo_producto`) VALUES
('00000', 'pepsi', 'Perecedero'),
('0125689', 'Aceite orisol Oliva', 'Perecedero'),
('1111', 'pan', 'No perecedero'),
('123', 'aaaa', 'Perecedero'),
('12345', 'Botella', 'No perecedero'),
('123456', 'mouse', 'No perecedero'),
('1234560', 'teclado', 'No perecedero'),
('12345601', 'teclado', 'No perecedero'),
('1234560154', 'teclado', 'No perecedero'),
('1234567', 'teclado', 'No perecedero'),
('1234569', 'teclado', 'No perecedero'),
('12356984', 'Sardinas grandes la sirena', 'No perecedero'),
('1416', 'Frijoles negros a granel', 'Perecedero'),
('33333333333', 'Jabon grande', 'No perecedero'),
('54859689', 'Baygon ', 'No perecedero'),
('5495', 'Audifonos', 'Perecedero'),
('7411001800231', 'coca cola lata 354', 'Perecedero'),
('7413402801510', 'Semita Sinai', 'No perecedero'),
('8575984', 'Coscafe de 40 sobres', 'No perecedero'),
('9873432', 'telefono', 'No perecedero');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productoxcompra`
--

CREATE TABLE `productoxcompra` (
  `Id_compra` int NOT NULL,
  `Cod_barra` varchar(20) NOT NULL,
  `cantidad_comprada` decimal(10,2) DEFAULT NULL,
  `Precio_compra` decimal(10,2) DEFAULT NULL,
  `unidad` varchar(50) DEFAULT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `Precio_minorista` decimal(10,2) DEFAULT NULL,
  `Precio_mayorista1` decimal(10,2) DEFAULT NULL,
  `Precio_mayorista2` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `productoxcompra`
--

INSERT INTO `productoxcompra` (`Id_compra`, `Cod_barra`, `cantidad_comprada`, `Precio_compra`, `unidad`, `fecha_vencimiento`, `Precio_minorista`, `Precio_mayorista1`, `Precio_mayorista2`) VALUES
(2, '0125689', 5.00, 2.16, NULL, NULL, NULL, NULL, NULL),
(2, '12356984', 5.00, 2.09, NULL, NULL, NULL, NULL, NULL),
(3, '12356984', 2.00, 2.85, NULL, NULL, NULL, NULL, NULL),
(3, '54859689', 10.00, 2.16, NULL, NULL, NULL, NULL, NULL),
(3, '8575984', 10.00, 2.85, NULL, NULL, NULL, NULL, NULL),
(4, '8575984', 5.00, 2.85, NULL, NULL, NULL, NULL, NULL),
(5, '0125689', 5.00, 2.16, 'unidad', NULL, NULL, NULL, NULL),
(5, '12356984', 15.00, 2.47, 'unidad', NULL, NULL, NULL, NULL),
(5, '54859689', 12.00, 6.40, 'unidad', NULL, NULL, NULL, NULL),
(6, '0125689', 4.00, 2.85, 'unidades', NULL, NULL, NULL, NULL),
(6, '12356984', 5.00, 2.15, 'unidades', NULL, NULL, NULL, NULL),
(6, '8575984', 2.00, 2.16, 'unidades', NULL, NULL, NULL, NULL),
(7, '12356984', 10.00, 2.45, 'unidades', NULL, NULL, NULL, NULL),
(8, '12356984', 4.00, 2.14, 'unidades', NULL, NULL, NULL, NULL),
(9, '0125689', 5.00, 2.15, 'unidades', NULL, NULL, NULL, NULL),
(10, '0125689', 5.00, 2.16, 'unidades', NULL, NULL, NULL, NULL),
(11, '12356984', 7.00, 2.45, 'unidades', NULL, NULL, NULL, NULL),
(11, '8575984', 8.00, 2.16, 'unidades', NULL, NULL, NULL, NULL),
(12, '0125689', 8.00, 2.15, 'unidades', NULL, NULL, NULL, NULL),
(12, '12356984', 7.00, 2.40, 'unidades', NULL, NULL, NULL, NULL),
(13, '12345', 1.00, 0.01, 'libras', NULL, NULL, NULL, NULL),
(14, '7413402801510', 5.00, 0.50, 'libras', NULL, NULL, NULL, NULL),
(15, '0125689', 5.00, 2.40, 'unidades', NULL, NULL, NULL, NULL),
(15, '12356984', 4.00, 2.14, 'unidades', NULL, NULL, NULL, NULL),
(15, '8575984', 2.00, 2.75, 'libras', NULL, NULL, NULL, NULL),
(16, '0125689', 10.00, 2.85, 'unidades', NULL, NULL, NULL, NULL),
(17, '12356984', 10.00, 2.45, 'unidades', NULL, NULL, NULL, NULL),
(18, '0125689', 1.00, 2.15, 'libras', NULL, NULL, NULL, NULL),
(19, '0125689', 441.00, 2.16, 'libras', NULL, NULL, NULL, NULL),
(20, '0125689', 4.00, 2.16, 'unidad', NULL, NULL, NULL, NULL),
(20, '12356984', 10.00, 2.40, 'unidad', NULL, NULL, NULL, NULL),
(20, '1416', 220.00, 107.00, 'libras', NULL, NULL, NULL, NULL),
(21, '1416', 440.92, 107.00, 'libras', NULL, NULL, NULL, NULL),
(22, '1416', 25.00, 15.00, 'libras', NULL, NULL, NULL, NULL),
(23, '1416', 1.00, 15.00, 'libras', NULL, NULL, NULL, 18.75),
(24, '1416', 1.00, 3.15, 'libras', '2025-08-06', 4.50, 4.20, 3.95),
(25, '0125689', 1.00, 10.00, 'libras', '2025-08-07', 14.29, 13.33, 12.50),
(26, '0125689', 1.00, 3.20, 'unidad', '2025-08-21', 4.57, 4.27, 4.00),
(26, '54859689', 3.00, 3.20, 'unidad', NULL, 4.57, 4.27, 4.00),
(27, '12345', 881.84, 2.00, 'libras', NULL, 2.86, 2.67, 2.50),
(28, '00000', 1.00, 1.20, 'unidad', '2025-08-31', 1.71, 1.60, 1.50),
(29, '7411001800231', 10.00, 2.00, 'unidad', '2025-08-31', 2.86, 2.67, 2.50);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productoxventa`
--

CREATE TABLE `productoxventa` (
  `Id_venta` int NOT NULL,
  `Cod_barra` varchar(20) NOT NULL,
  `Cantidad_vendida` int DEFAULT NULL,
  `Tipo_de_cliente` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Precio_Venta` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `productoxventa`
--

INSERT INTO `productoxventa` (`Id_venta`, `Cod_barra`, `Cantidad_vendida`, `Tipo_de_cliente`, `Precio_Venta`) VALUES
(17, '54859689', 1, 'Mayorista 2', 8.00),
(18, '54859689', 2, 'Mayorista 1', 8.53),
(19, '54859689', 1, 'Detallista', 9.14),
(20, '0125689', 1, 'Detallista', 4.07),
(21, '0125689', 1, 'Detallista', 4.07),
(22, '0125689', 2, '1', 12.51),
(23, '1416', 1, '3', 3.95),
(24, '0125689', 1, 'Mayorista 1', 13.33),
(25, '1416', 100, 'Mayorista 1', 4.20),
(26, '1416', 100, 'Minorista', 4.50),
(27, '1416', 25, 'Mayorista 2', 3.95),
(28, '0125689', 1, 'Minorista', 4.57),
(28, '54859689', 1, 'Minorista', 4.57),
(29, '54859689', 19, 'Minorista', 4.57),
(30, '12345', 7, 'Minorista', 2.86),
(31, '7411001800231', 10, 'Minorista', 2.86);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedor`
--

CREATE TABLE `proveedor` (
  `Id_proveedor` int NOT NULL,
  `Nombre` varchar(100) DEFAULT NULL,
  `DUI` varchar(10) DEFAULT NULL,
  `Direccion` varchar(255) DEFAULT NULL,
  `Contacto` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `venta`
--

CREATE TABLE `venta` (
  `Id_venta` int NOT NULL,
  `Cod_barra` varchar(20) DEFAULT NULL,
  `Id_empleado` int DEFAULT NULL,
  `Id_cliente` int DEFAULT NULL,
  `Fecha` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `venta`
--

INSERT INTO `venta` (`Id_venta`, `Cod_barra`, `Id_empleado`, `Id_cliente`, `Fecha`) VALUES
(1, NULL, 1, NULL, '2025-07-22 00:00:00'),
(2, NULL, 1, NULL, '2025-07-24 00:00:00'),
(3, NULL, 1, NULL, '2025-07-24 00:00:00'),
(4, NULL, 1, NULL, '2025-07-24 00:00:00'),
(5, NULL, 1, NULL, '2025-07-24 00:00:00'),
(6, NULL, 1, NULL, '2025-07-24 00:00:00'),
(7, NULL, 1, NULL, '2025-07-24 00:00:00'),
(9, NULL, 1, NULL, '2025-08-04 00:00:00'),
(10, NULL, 1, NULL, '2025-08-04 00:00:00'),
(12, NULL, 1, NULL, '2025-08-04 00:00:00'),
(13, NULL, 1, NULL, '2025-08-04 00:00:00'),
(14, NULL, 1, NULL, '2025-08-04 00:00:00'),
(15, NULL, 1, NULL, '2025-08-04 00:00:00'),
(16, NULL, 1, NULL, '2025-08-04 00:00:00'),
(17, NULL, 1, NULL, '2025-08-04 00:00:00'),
(18, NULL, 1, NULL, '2025-08-04 00:00:00'),
(19, NULL, 1, NULL, '2025-08-04 00:00:00'),
(20, NULL, 1, NULL, '2025-08-05 00:00:00'),
(21, NULL, 1, NULL, '2025-08-05 00:00:00'),
(22, NULL, 1, NULL, '2025-08-07 00:00:00'),
(23, NULL, 1, NULL, '2025-08-07 00:00:00'),
(24, NULL, 1, NULL, '2025-08-07 00:00:00'),
(25, NULL, 1, NULL, '2025-08-07 00:00:00'),
(26, NULL, 1, NULL, '2025-08-07 00:00:00'),
(27, NULL, 1, NULL, '2025-08-07 00:00:00'),
(28, NULL, 1, NULL, '2025-08-21 00:00:00'),
(29, NULL, 1, NULL, '2025-08-21 00:00:00'),
(30, NULL, 1, NULL, '2025-08-25 00:00:00'),
(31, NULL, 1, NULL, '2025-08-26 00:00:00');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`Id_cliente`);

--
-- Indices de la tabla `compra`
--
ALTER TABLE `compra`
  ADD PRIMARY KEY (`Id_compra`);

--
-- Indices de la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD PRIMARY KEY (`id_empleado`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`Cod_barra`);

--
-- Indices de la tabla `productoxcompra`
--
ALTER TABLE `productoxcompra`
  ADD PRIMARY KEY (`Id_compra`,`Cod_barra`),
  ADD KEY `Cod_barra` (`Cod_barra`);

--
-- Indices de la tabla `productoxventa`
--
ALTER TABLE `productoxventa`
  ADD PRIMARY KEY (`Id_venta`,`Cod_barra`),
  ADD KEY `Cod_barra` (`Cod_barra`);

--
-- Indices de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD PRIMARY KEY (`Id_proveedor`);

--
-- Indices de la tabla `venta`
--
ALTER TABLE `venta`
  ADD PRIMARY KEY (`Id_venta`),
  ADD KEY `Cod_barra` (`Cod_barra`),
  ADD KEY `Id_empleado` (`Id_empleado`),
  ADD KEY `Id_cliente` (`Id_cliente`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `Id_cliente` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `compra`
--
ALTER TABLE `compra`
  MODIFY `Id_compra` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT de la tabla `empleado`
--
ALTER TABLE `empleado`
  MODIFY `id_empleado` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  MODIFY `Id_proveedor` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `venta`
--
ALTER TABLE `venta`
  MODIFY `Id_venta` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `productoxcompra`
--
ALTER TABLE `productoxcompra`
  ADD CONSTRAINT `ProductoxCompra_ibfk_1` FOREIGN KEY (`Id_compra`) REFERENCES `compra` (`Id_compra`),
  ADD CONSTRAINT `ProductoxCompra_ibfk_2` FOREIGN KEY (`Cod_barra`) REFERENCES `producto` (`Cod_barra`);

--
-- Filtros para la tabla `productoxventa`
--
ALTER TABLE `productoxventa`
  ADD CONSTRAINT `ProductoxVenta_ibfk_1` FOREIGN KEY (`Id_venta`) REFERENCES `venta` (`Id_venta`),
  ADD CONSTRAINT `ProductoxVenta_ibfk_2` FOREIGN KEY (`Cod_barra`) REFERENCES `producto` (`Cod_barra`);

--
-- Filtros para la tabla `venta`
--
ALTER TABLE `venta`
  ADD CONSTRAINT `Venta_ibfk_1` FOREIGN KEY (`Cod_barra`) REFERENCES `producto` (`Cod_barra`),
  ADD CONSTRAINT `Venta_ibfk_3` FOREIGN KEY (`Id_cliente`) REFERENCES `clientes` (`Id_cliente`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
