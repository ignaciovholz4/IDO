-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 07, 2025 at 01:42 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `filoni_30_09_2025`
--

-- --------------------------------------------------------

--
-- Table structure for table `banner`
--

CREATE TABLE `banner` (
  `idBanner` int(11) NOT NULL,
  `imagen` varchar(900) NOT NULL,
  `createdAt` timestamp NULL DEFAULT current_timestamp(),
  `financiacion` tinyint(1) DEFAULT NULL,
  `isMobile` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banner`
--

INSERT INTO `banner` (`idBanner`, `imagen`, `createdAt`, `financiacion`, `isMobile`) VALUES
(50, 'https://mediumvioletred-peafowl-682602.hostingersite.com/./imagenes_banners/Diseño sin título (16).png', '2025-09-22 22:32:57', 0, 0),
(51, 'http://development.test/./imagenes_banners/pexels-a2pro-12225456.jpg', '2025-10-05 22:44:05', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `categorias`
--

CREATE TABLE `categorias` (
  `idCategoria` int(11) NOT NULL,
  `categoria` varchar(100) NOT NULL,
  `imagen` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categorias`
--

INSERT INTO `categorias` (`idCategoria`, `categoria`, `imagen`) VALUES
(10, 'SEDAN 5 PUERTAS', 'http://localhost/Filoni_ecommerce/public/./imagenes_productos/sedan.png'),
(12, 'UTILITARIO', 'http://localhost/Filoni_ecommerce/public/./imagenes_productos/utilitario2.webp'),
(13, 'PICKUPS', 'http://localhost/Filoni_ecommerce/public/./imagenes_productos/pickup.png'),
(14, 'SUV', 'http://localhost/Filoni_ecommerce/public/./imagenes_productos/suv.png');

-- --------------------------------------------------------

--
-- Table structure for table `clients`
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
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`id`, `nombre`, `apellido`, `email`, `telefono`, `mensaje`) VALUES
(2, 'Aute optio sit anim', 'Omnis ullamco ration', 'difewy@mailinator.com', '+1 (491) 881-6072', 'Labore quasi maxime'),
(5, 'Numquam duis dolore', 'Quisquam odio accusa', 'putapo@mailinator.com', 'Cupiditate et ipsum', 'Eiusmod doloremque v'),
(6, 'Non eum velit offic', 'Aliquid ducimus non', 'luwalo@mailinator.com', 'Mollit tempore comm', 'Voluptatem Laborios'),
(7, 'Proident ex impedit', 'Lorem voluptate mini', 'feqicibuve@mailinator.com', 'Irure cumque sit ex', 'Ut distinctio Fugia'),
(8, 'Iste qui dolore duis', 'Qui consequat Earum', 'qyhamudu@mailinator.com', '+1 (275) 284-9091', 'Voluptatum dolor fugsdfsd abdul');

-- --------------------------------------------------------

--
-- Table structure for table `codigos`
--

CREATE TABLE `codigos` (
  `idCodigo` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `descuento` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contacto`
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
-- Dumping data for table `contacto`
--

INSERT INTO `contacto` (`idContacto`, `nombre`, `telefono`, `instagram`, `email`, `direccion`, `facebook`) VALUES
(1, 'Filoni Consecionario Automotriz', '543517481000', 'https://www.instagram.com/ignaciovholz/', 'brunofiloni@filoni.com', 'No existe', 'facebook');

-- --------------------------------------------------------

--
-- Table structure for table `marcas`
--

CREATE TABLE `marcas` (
  `idMarca` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `marcas`
--

INSERT INTO `marcas` (`idMarca`, `nombre`) VALUES
(1, 'VW'),
(2, 'Peugeot'),
(3, 'Chevrolet'),
(4, 'Renault'),
(5, 'Toyota'),
(6, 'Audi'),
(7, 'BMW'),
(8, 'Citroën'),
(9, 'Chevrolet'),
(10, 'DS Automobiles'),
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
(48, 'Tesla');

-- --------------------------------------------------------

--
-- Table structure for table `modelos`
--

CREATE TABLE `modelos` (
  `idModelo` int(11) NOT NULL,
  `idMarca` int(11) NOT NULL DEFAULT 0,
  `nombre` varchar(50) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `modelos`
--

INSERT INTO `modelos` (`idModelo`, `idMarca`, `nombre`) VALUES
(1, 2, '306'),
(2, 5, 'corolla');

-- --------------------------------------------------------

--
-- Table structure for table `pedidos`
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

--
-- Dumping data for table `pedidos`
--

INSERT INTO `pedidos` (`idPedido`, `estado`, `productos`, `total`, `nota`, `nombre`, `codigo`, `email`, `entrega`, `telefono`, `pago`, `createdAt`) VALUES
(4, 'Entregado', '[{\"titulo\":\"VIANDA DIARIA\",\"cantidad\":1,\"item\":[\"\"],\"precio\":7900,\"imagen\":\"https://forestgreen-wombat-820133.hostingersite.com/./imagenes_productos/Diseño sin título (25).png\"}]', 7900.00, 'Tocar la puerta de mi casa negra la reja', 'Ignacio Nicolas Villagra holz', '', 'Nachoprogramando@gmail.com', 'Universal Boulevard, Orlando', '3517481000', 'efectivo', '2025-07-11 02:37:04'),
(5, 'Entregado', '[{\"titulo\":\"VIANDA DIARIA 2\",\"cantidad\":1,\"item\":[\"\"],\"precio\":8350,\"imagen\":\"https://forestgreen-wombat-820133.hostingersite.com/./imagenes_productos/Diseño sin título (32).png\"}]', 8350.00, '', 'Ignacio Nicolas Villagra Holz', '32819', 'Nachoprogramando@gmail.com', 'Universal Boulevard, Orlando', '03517481000', 'efectivo', '2025-07-21 21:15:34'),
(6, 'Pendiente', '[{\"titulo\":\"VIANDA DIARIA\",\"cantidad\":1,\"item\":[\"\"],\"precio\":7900,\"imagen\":\"https://forestgreen-wombat-820133.hostingersite.com/./imagenes_productos/Diseño sin título (25).png\"}]', 7900.00, 'Llamar 3517481000', 'Ignacio Nicolas Villagra Holz', '32819', 'Nachoprogramando@gmail.com', 'Balcarce 136', '3517481000', 'efectivo', '2025-07-25 21:14:00'),
(7, 'Pendiente', '[{\"titulo\":\"VIANDA DIARIA\",\"cantidad\":3,\"item\":[\"\"],\"precio\":7900,\"imagen\":\"https://forestgreen-wombat-820133.hostingersite.com/./imagenes_productos/Diseño sin título (25).png\"}]', 23700.00, '', 'Ignacio Nicolas Villagra Holz', '32819', 'Nachoprogramando@gmail.com', 'Universal Boulevard, Orlando', '3517481000', 'efectivo', '2025-07-25 21:15:40'),
(8, 'Pendiente', '[{\"titulo\":\"VIANDA DIARIA\",\"cantidad\":4,\"item\":[\"\"],\"precio\":7900,\"imagen\":\"https://forestgreen-wombat-820133.hostingersite.com/./imagenes_productos/Diseño sin título (25).png\"},{\"titulo\":\"VIANDA DIARIA 2\",\"cantidad\":4,\"item\":[\"\"],\"precio\":8350,\"imagen\":\"https://forestgreen-wombat-820133.hostingersite.com/./imagenes_productos/Diseño sin título (32).png\"}]', 65000.00, '', 'Ignacio Nicolas Villagra Holz', '32819', 'Nachoprogramando@gmail.com', 'Universal Boulevard, Orlando', '03517481000', 'efectivo', '2025-07-25 21:34:30'),
(9, 'Pendiente', '[{\"titulo\":\"VIANDA DIARIA 2\",\"cantidad\":5,\"item\":[\"\"],\"precio\":8350,\"imagen\":\"https://forestgreen-wombat-820133.hostingersite.com/./imagenes_productos/Diseño sin título (32).png\"}]', 41750.00, '', 'Ignacio villagra', 'Balcarce 136', 'nachoprogramando@gmail.com', 'Balcarce 136', '3517481000', 'efectivo', '2025-07-25 22:08:50');

-- --------------------------------------------------------

--
-- Table structure for table `productos`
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
-- Dumping data for table `productos`
--

INSERT INTO `productos` (`idProducto`, `descripcion`, `titulo`, `precio`, `idCategoria`, `masVendido`, `imagen1`, `imagen2`, `imagen3`, `imagen4`, `imagen5`, `item1`, `item2`, `item3`, `item4`, `item5`, `item6`, `item7`, `item8`, `item9`, `item10`, `precioAnterior`, `stock`, `createdAt`, `kilometros`, `anio`, `transmision`, `combustible`, `idModelo`, `modelo`, `idMarca`, `engine`, `width`, `cooling`, `height`, `seatHeight`, `displacement`, `frontWheel`, `maxPower`, `rearWheel`, `maxSpeed`, `frontBrake`, `rearBrake`, `starter`, `tank`, `weight`, `alarm`, `length`, `warranty`, `fuel`, `isMotorcycle`) VALUES
(11, 'test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle test detalle ', 'CLIO OKM', 15000000, 10, 'si', 'https://mediumvioletred-peafowl-682602.hostingersite.com/./imagenes_productos/Diseño sin título (19).png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18000, 3, '2025-08-22 10:48:55', NULL, 2024, 'manual', 'gnc', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 0),
(17, 'sdf', 'test', 12, 13, 'si', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', 'http://development.test/./imagenes_productos/Screenshot 2025-06-12 001032.png', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', 'http://development.test/./imagenes_productos/Screenshot 2025-06-12 001032.png', NULL, '1', '2', '', '', '', '', '', '', '', '', 15, 12, '2025-10-02 15:24:34', '12000', 2020, '5-speed-Manual', 'gnc', NULL, NULL, 1, 'sasd', 12, 'ssad', 12, 12, 23, 'dsfs', 'sdsd', 'dfsd', 12, 'sdsdf', 'sdfdsf', 'kick', 12, 12, 'dsf', 123, '12', 'dfsdf', 0),
(18, 'Modi consectetur tot', 'Id expedita et cum t', 94, 12, 'si', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', NULL, 'Cillum elit irure o', 'Voluptatem est nesc', 'Eiusmod aute volupta', 'Et doloremque fugiat', 'Dicta porro doloribu', 'Voluptas voluptate e', 'Quo voluptas qui vit', 'Totam fugiat tempora', 'Reprehenderit incid', 'Placeat distinctio', 95, 98, '2025-10-02 16:19:29', '94', 37, '5-speed-Manual', 'diesel', NULL, NULL, 5, 'Eos provident corp', 22, 'Reprehenderit conse', 54, 14, 40, 'Aliqua Ut qui esse ', 'Architecto repudiand', 'Voluptas eius duis s', 55, 'Reprehenderit accus', 'Blanditiis ratione p', '', 7, 73, 'Cupidatat similique ', 4, '30', 'Maiores eu quas occa', 0),
(19, 'Illo irure maxime di', 'Deleniti id dolor es', 28, 10, 'si', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', 'Consectetur rem maxi', 'Ea et velit elit r', 'Minus facere labore ', 'Magna nisi sit recus', 'Illo quia voluptate ', 'Ea libero ut delectu', 'Harum deleniti delen', 'Tenetur dolorem dolo', 'Culpa aut omnis id ', 'Libero non omnis off', 85, 15, '2025-10-02 17:05:21', '70', 16, '4-speed-Manual', 'nafta', NULL, NULL, 1, 'Dolor beatae dolorum', 72, 'Dolor non temporibus', 96, 47, 44, 'Molestiae maxime omn', 'Provident tempore ', 'Cillum velit dolor ', 17, 'Repudiandae aut repu', 'Sed omnis quis simil', 'electric', 60, 31, 'Proident culpa quib', 37, '97', 'Exercitationem et de', 1),
(20, 'Elit labore sed ea ', 'Totam ipsa providen', 80, 10, 'si', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', 'http://development.test/./imagenes_productos/Screenshot 2025-06-19 145334.png', 'http://development.test/./imagenes_productos/Screenshot 2025-06-19 145334.png', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', 'Porro aliquam maxime', 'Dolor aut deserunt i', 'Accusamus nihil mini', 'Repudiandae maiores ', 'Rerum accusantium es', 'Laborum deserunt iru', 'Quia officiis ea et ', 'Velit quibusdam ear', 'Dolores vel non offi', 'Odit do et aut enim ', 20, 94, '2025-10-02 17:10:40', '83', 22, '5-speed-Manual', 'nafta', NULL, NULL, 1, 'Dolorem nisi velit e', 23, 'Aut neque enim persp', 42, 31, 56, 'Non aliquid sunt cor', 'Velit eos aliqua L', 'Animi nihil occaeca', 40, 'Et est quo quis ist', 'Id sed facilis eum a', 'kick', 24, 62, 'Laudantium architec', 6, '51', 'Illum veniam et qu', 0),
(21, 'Ut odit rerum distin', 'Consequat Cillum at', 5, 10, 'si', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', 'http://development.test/./imagenes_productos/Screenshot 2025-04-01 024820.png', NULL, 'Similique et quia du', 'Nulla tempor ea beat', 'Nobis ipsum ratione ', 'Voluptas voluptatibu', 'Sed reprehenderit c', 'Aliquam qui laboris ', 'Et nostrud similique', 'Non et veniam nisi ', 'Voluptatum iusto at ', 'Ex quis voluptatem ', 87, 92, '2025-10-02 17:19:12', '48', 67, 'automatica', 'nafta', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 0),
(22, 'Ea dolores eligendi ', 'Velit sed eligendi e', 15, 10, 'si', 'http://development.test/./imagenes_productos/pexels-a2pro-12225456.jpg', 'http://development.test/./imagenes_productos/pexels-zion-17632042.jpg', 'http://development.test/./imagenes_productos/pexels-esmihel-18108310.jpg', 'http://development.test/./imagenes_productos/SampleJPGImage_10mbmb.jpg', 'http://development.test/./imagenes_productos/pexels-esmihel-18108310.jpg', 'Atque debitis sed in', 'Sequi voluptate quas', 'Voluptatem voluptas ', 'Non omnis error minu', 'Quo ratione adipisci', 'Sint porro ullamco n', 'Autem nihil dolorem ', 'Quod velit anim labo', 'Itaque aut consequat', 'Deleniti sed consequ', 66, 37, '2025-10-05 22:46:18', '92', 31, '4-speed-Manual', 'nafta', NULL, NULL, 1, 'Temporibus iusto lab', 60, 'Atque ab explicabo ', 15, 50, 69, 'Ut consequatur Exer', 'Id ex voluptatem t', 'Sunt dolores rerum o', 3, 'Labore officia culpa', 'Culpa obcaecati ea ', 'electric', 77, 87, 'Doloribus ipsam alia', 76, '83', 'Elit nulla enim vol', 0);

-- --------------------------------------------------------

--
-- Table structure for table `usuarios`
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
-- Dumping data for table `usuarios`
--

INSERT INTO `usuarios` (`idUsuario`, `nombre`, `email`, `contrasena`, `rol`, `createdAt`) VALUES
(1, 'admin', 'admin@gmail.com', '$2y$10$AauGeOHi71k69dLoEKpmUeUpJ9VcJyVy2EJFLYI7GjFHg9qM4vzDK', 'admin', '2025-07-02 14:24:39');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `banner`
--
ALTER TABLE `banner`
  ADD PRIMARY KEY (`idBanner`);

--
-- Indexes for table `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`idCategoria`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `codigos`
--
ALTER TABLE `codigos`
  ADD PRIMARY KEY (`idCodigo`);

--
-- Indexes for table `contacto`
--
ALTER TABLE `contacto`
  ADD PRIMARY KEY (`idContacto`);

--
-- Indexes for table `marcas`
--
ALTER TABLE `marcas`
  ADD PRIMARY KEY (`idMarca`);

--
-- Indexes for table `modelos`
--
ALTER TABLE `modelos`
  ADD PRIMARY KEY (`idModelo`);

--
-- Indexes for table `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`idPedido`);

--
-- Indexes for table `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`idProducto`);

--
-- Indexes for table `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`idUsuario`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `banner`
--
ALTER TABLE `banner`
  MODIFY `idBanner` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `categorias`
--
ALTER TABLE `categorias`
  MODIFY `idCategoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `codigos`
--
ALTER TABLE `codigos`
  MODIFY `idCodigo` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contacto`
--
ALTER TABLE `contacto`
  MODIFY `idContacto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `marcas`
--
ALTER TABLE `marcas`
  MODIFY `idMarca` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `modelos`
--
ALTER TABLE `modelos`
  MODIFY `idModelo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `idPedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `productos`
--
ALTER TABLE `productos`
  MODIFY `idProducto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `idUsuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
