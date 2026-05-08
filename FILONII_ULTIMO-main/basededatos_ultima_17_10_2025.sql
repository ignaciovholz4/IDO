-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 17-10-2025 a las 21:58:00
-- Versión del servidor: 11.8.3-MariaDB-log
-- Versión de PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `u146006703_filoniautos`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `banner`
--

CREATE TABLE `banner` (
  `idBanner` int(11) NOT NULL,
  `imagen` varchar(900) NOT NULL,
  `createdAt` timestamp NULL DEFAULT current_timestamp(),
  `financiacion` tinyint(1) DEFAULT NULL,
  `isMobile` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `banner`
--

INSERT INTO `banner` (`idBanner`, `imagen`, `createdAt`, `financiacion`, `isMobile`) VALUES
(71, 'https://mediumvioletred-peafowl-682602.hostingersite.com/./imagenes_banners/WhatsApp Image 2025-10-07 at 4.39.08 PM.jpeg', '2025-10-15 17:02:41', 0, 0),
(72, 'https://mediumvioletred-peafowl-682602.hostingersite.com/./imagenes_banners/WhatsApp Image 2025-10-07 at 4.39.09 PM.jpeg', '2025-10-15 17:02:46', 0, 0),
(74, 'https://mediumvioletred-peafowl-682602.hostingersite.com/./imagenes_banners/Diseño sin título.png', '2025-10-15 17:04:12', 1, 0),
(76, 'https://mediumvioletred-peafowl-682602.hostingersite.com/./imagenes_banners/1.png', '2025-10-16 21:11:28', NULL, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `idCategoria` int(11) NOT NULL,
  `categoria` varchar(100) NOT NULL,
  `imagen` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`idCategoria`, `categoria`, `imagen`) VALUES
(10, 'SEDAN 5 PUERTAS', 'http://localhost/Filoni_ecommerce/public/./imagenes_productos/sedan.png'),
(12, 'UTILITARIO', 'http://localhost/Filoni_ecommerce/public/./imagenes_productos/utilitario2.webp'),
(13, 'PICKUPS', 'http://localhost/Filoni_ecommerce/public/./imagenes_productos/pickup.png'),
(14, 'SUV', 'http://localhost/Filoni_ecommerce/public/./imagenes_productos/suv.png'),
(15, 'MOTO CARRERA', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clients`
--

CREATE TABLE `clients` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `apellido` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefono` varchar(50) DEFAULT NULL,
  `mensaje` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clients`
--

INSERT INTO `clients` (`id`, `nombre`, `apellido`, `email`, `telefono`, `mensaje`) VALUES
(9, 'Nicole', 'salvaroresdfds', 'nicolesalvatori25@gmail.com', '3517069705', 'HOLA');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `codigos`
--

CREATE TABLE `codigos` (
  `idCodigo` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `descuento` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contacto`
--

CREATE TABLE `contacto` (
  `idContacto` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `instagram` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `direccion` varchar(255) NOT NULL,
  `facebook` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `contacto`
--

INSERT INTO `contacto` (`idContacto`, `nombre`, `telefono`, `instagram`, `email`, `direccion`, `facebook`) VALUES
(1, 'EL AUTO QUE BUSCAS', '3512440118', 'https://www.instagram.com/filoni_auto/', 'bruno@filoniauto.com', 'San Martín 88, Oncativo, Córdoba', 'cotiza');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `marcas`
--

CREATE TABLE `marcas` (
  `idMarca` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `marcas`
--

INSERT INTO `marcas` (`idMarca`, `nombre`) VALUES
(1, 'Volkswagen'),
(2, 'Peugeot'),
(3, 'Chevrolet'),
(4, 'Renault'),
(5, 'Toyota'),
(6, 'Audi'),
(7, 'BMW'),
(8, 'Citroën'),
(9, 'Chevrolet'),
(10, 'DS'),
(11, 'Fiat'),
(12, 'Ford'),
(13, 'Honda'),
(14, 'Hyundai'),
(15, 'Iveco'),
(16, 'JAC'),
(17, 'Jeep'),
(18, 'Kia'),
(19, 'Land Rover'),
(20, 'Mercedes-Benz'),
(21, 'Mini'),
(22, 'Mitsubishi'),
(23, 'Nissan'),
(24, 'Peugeot'),
(25, 'Porsche'),
(26, 'Ram'),
(27, 'Renault'),
(28, 'Subaru'),
(29, 'Suzuki'),
(30, 'Toyota'),
(31, 'Volkswagen'),
(32, 'Volvo'),
(33, 'Alfa Romeo'),
(34, 'BYD'),
(35, 'Chery'),
(36, 'Changan'),
(37, 'DFSK'),
(38, 'Haval'),
(39, 'Isuzu'),
(40, 'JMC'),
(41, 'Karry'),
(42, 'Landwind'),
(43, 'Maserati'),
(44, 'Maxus'),
(45, 'MG'),
(46, 'Pagani'),
(47, 'TATA'),
(48, 'Tesla'),
(49, 'Kawasaki');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `modelos`
--

CREATE TABLE `modelos` (
  `idModelo` int(11) NOT NULL,
  `idMarca` int(11) NOT NULL DEFAULT 0,
  `nombre` varchar(50) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `modelos`
--

INSERT INTO `modelos` (`idModelo`, `idMarca`, `nombre`) VALUES
(1, 2, '306'),
(2, 5, 'corolla');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `idPedido` int(11) NOT NULL,
  `estado` varchar(50) NOT NULL,
  `productos` longtext NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `nota` varchar(255) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `entrega` varchar(100) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `pago` varchar(50) NOT NULL,
  `createdAt` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `idProducto` int(11) NOT NULL,
  `descripcion` text NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `precio` int(11) NOT NULL,
  `idCategoria` int(11) NOT NULL,
  `masVendido` varchar(30) NOT NULL,
  `imagen1` varchar(900) DEFAULT NULL,
  `imagen2` varchar(900) DEFAULT NULL,
  `imagen3` varchar(900) DEFAULT NULL,
  `imagen4` varchar(900) DEFAULT NULL,
  `imagen5` varchar(900) DEFAULT NULL,
  `item1` varchar(255) DEFAULT NULL,
  `item2` varchar(255) DEFAULT NULL,
  `item3` varchar(255) DEFAULT NULL,
  `item4` varchar(255) DEFAULT NULL,
  `item5` varchar(255) DEFAULT NULL,
  `item6` varchar(255) DEFAULT NULL,
  `item7` varchar(255) DEFAULT NULL,
  `item8` varchar(255) DEFAULT NULL,
  `item9` varchar(255) DEFAULT NULL,
  `item10` varchar(255) DEFAULT NULL,
  `precioAnterior` int(11) NOT NULL,
  `stock` int(11) NOT NULL,
  `createdAt` timestamp NULL DEFAULT current_timestamp(),
  `kilometros` varchar(50) DEFAULT NULL,
  `anio` int(11) DEFAULT NULL,
  `transmision` varchar(50) DEFAULT NULL,
  `combustible` varchar(50) DEFAULT NULL,
  `idModelo` int(11) DEFAULT NULL,
  `modelo` varchar(50) DEFAULT NULL,
  `idMarca` int(11) DEFAULT NULL,
  `engine` varchar(255) DEFAULT NULL,
  `width` int(11) DEFAULT NULL,
  `cooling` varchar(255) DEFAULT NULL,
  `height` int(11) DEFAULT NULL,
  `seatHeight` int(11) DEFAULT NULL,
  `displacement` int(11) DEFAULT NULL,
  `frontWheel` varchar(255) DEFAULT NULL,
  `maxPower` varchar(255) DEFAULT NULL,
  `rearWheel` varchar(255) DEFAULT NULL,
  `maxSpeed` int(11) DEFAULT NULL,
  `frontBrake` varchar(255) DEFAULT NULL,
  `rearBrake` varchar(255) DEFAULT NULL,
  `starter` varchar(255) DEFAULT NULL,
  `tank` int(11) DEFAULT NULL,
  `weight` int(11) DEFAULT NULL,
  `alarm` varchar(255) DEFAULT NULL,
  `length` int(11) DEFAULT NULL,
  `warranty` varchar(255) DEFAULT NULL,
  `fuel` varchar(255) NOT NULL,
  `isMotorcycle` int(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`idProducto`, `descripcion`, `titulo`, `precio`, `idCategoria`, `masVendido`, `imagen1`, `imagen2`, `imagen3`, `imagen4`, `imagen5`, `item1`, `item2`, `item3`, `item4`, `item5`, `item6`, `item7`, `item8`, `item9`, `item10`, `precioAnterior`, `stock`, `createdAt`, `kilometros`, `anio`, `transmision`, `combustible`, `idModelo`, `modelo`, `idMarca`, `engine`, `width`, `cooling`, `height`, `seatHeight`, `displacement`, `frontWheel`, `maxPower`, `rearWheel`, `maxSpeed`, `frontBrake`, `rearBrake`, `starter`, `tank`, `weight`, `alarm`, `length`, `warranty`, `fuel`, `isMotorcycle`) VALUES
(28, 'Es una gran moto', 'MOTONETA', 13000000, 15, 'si', 'https://mediumvioletred-peafowl-682602.hostingersite.com/./imagenes_productos/IMG_4699.jpeg', 'https://mediumvioletred-peafowl-682602.hostingersite.com/./imagenes_productos/Diseño sin título (5).png', 'https://mediumvioletred-peafowl-682602.hostingersite.com/./imagenes_productos/Diseño sin título (5).png', '', '', '', '', '', '', '', '', '', '', '', '', 0, 1, '2025-10-14 22:09:09', '2', 2025, 'Automática', 'Gasolina', NULL, NULL, 49, 'grande', 33, 'liquido', 22, 22, 22, 'wda', 'awd', '123a', 2, 'awd', 'awd', 'kick', 22, 22, 'dd', 22, '20', 'nafta', 1),
(29, 'TRACKER RS AT 0KM\r\n\r\nModelo: Chevrolet Tracker\r\nVersión: RS AT6\r\nColor: Rojo\r\nAño: 2025\r\nKilometraje: 0\r\nMotor y combustible: 1.2 Turbo Nafta\r\n\r\n____________________________________\r\n\r\nPRECIO: $ 40.700.000\r\n____________________________________\r\n\r\n- Recibimos tu usado al mejor precio\r\n- FINANCIACION GPAT DIRECTA DE FABRICA - Hasta 12 millones a tasa 0%\r\n\r\nEstamos en Oncativo Cordoba.\r\n\r\n\r\n\r\n', 'TRACKER RS 0KM 2025', 40700000, 14, 'si', 'https://mediumvioletred-peafowl-682602.hostingersite.com/./imagenes_productos/2.png', 'https://mediumvioletred-peafowl-682602.hostingersite.com/./imagenes_productos/3.png', 'https://mediumvioletred-peafowl-682602.hostingersite.com/./imagenes_productos/4.png', '', '', '', '', '', '', '', '', '', '', '', '', 0, 1, '2025-10-15 20:35:29', '0', 2025, 'automatic', 'nafta', NULL, NULL, 3, '', 0, '', 0, 0, 0, '', '', '', 0, '', '', '', 0, 0, '', 0, '', '', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `idUsuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `rol` varchar(100) NOT NULL,
  `createdAt` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`idUsuario`, `nombre`, `email`, `contrasena`, `rol`, `createdAt`) VALUES
(1, 'admin', 'admin@gmail.com', '$2y$10$AauGeOHi71k69dLoEKpmUeUpJ9VcJyVy2EJFLYI7GjFHg9qM4vzDK', 'admin', '2025-07-02 14:24:39');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `banner`
--
ALTER TABLE `banner`
  ADD PRIMARY KEY (`idBanner`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`idCategoria`);

--
-- Indices de la tabla `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `codigos`
--
ALTER TABLE `codigos`
  ADD PRIMARY KEY (`idCodigo`);

--
-- Indices de la tabla `contacto`
--
ALTER TABLE `contacto`
  ADD PRIMARY KEY (`idContacto`);

--
-- Indices de la tabla `marcas`
--
ALTER TABLE `marcas`
  ADD PRIMARY KEY (`idMarca`);

--
-- Indices de la tabla `modelos`
--
ALTER TABLE `modelos`
  ADD PRIMARY KEY (`idModelo`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`idPedido`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`idProducto`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`idUsuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `banner`
--
ALTER TABLE `banner`
  MODIFY `idBanner` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `idCategoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `clients`
--
ALTER TABLE `clients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `codigos`
--
ALTER TABLE `codigos`
  MODIFY `idCodigo` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `contacto`
--
ALTER TABLE `contacto`
  MODIFY `idContacto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `marcas`
--
ALTER TABLE `marcas`
  MODIFY `idMarca` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT de la tabla `modelos`
--
ALTER TABLE `modelos`
  MODIFY `idModelo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `idPedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `idProducto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `idUsuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
