-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 27-10-2023 a las 05:13:59
-- Versión del servidor: 10.4.28-MariaDB
-- Versión de PHP: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `sistemaventa`
--
drop database if exists sistemaventa;
create database sistemaventa;
use sistemaventa;
-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id` int(11) NOT NULL,
  `dni` int(8) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `telefono` int(15) NOT NULL,
  `direccion` varchar(200) NOT NULL,
  `razon` varchar(200) NOT NULL,
  `fecha` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id`, `dni`, `nombre`, `telefono`, `direccion`, `razon`, `fecha`) VALUES
(1, 102836633, 'Carlos vilchez', 943141336, 'Av.Alvarez-358', 'Confecciones Vilchez S.A', '2023-10-27 03:12:28'),
(2, 71245678 , 'Isabela Casas', 943235611, 'Jr.Leoncio Prado-100', 'Isabela C.', '2023-10-27 03:12:28'),
(3, 109234557, 'Karen Cosme', 994572784, 'Jr.Real-564', 'Babys Style S.A.C', '2023-10-27 03:12:28'),
(4, 204748367, 'Efrain Lizarbe', 914131346, 'Av.Caceres-112', 'Efrain L.', '2023-10-27 03:12:28'),
(5, 71695800, 'Juan Pérez', 94565789, 'Av.Huancavelica-520', 'Juan P.', '2023-10-27 03:12:28'),
(6, 102456678, 'María González', 967834567, 'Jr.Piura-220', 'Viale E.I.R.l', '2023-08-27 04:12:28'),
(7, 75628946 ,'Luis Rodríguez', 981567830, 'Calle real-550', 'Luis R.', '2023-03-27 03:12:28'),
(8, 106789456, 'Ana Martínez', 902456721, 'Av.Ferrocarril-567', 'Confecciones Romo S.A', '2023-05-16 03:12:28'),
(9, 70984378, 'Hector Rivera', 911149600, 'Jr.Union-760', 'Hector R.', '2023-07-05 03:12:28'),
(10, 204567899, 'Laura López', 966334561, 'Real-670', 'Oruguitas S.A', '2023-03-12 03:12:28'),
(11, 71983468, 'Luis Alberto', 900178986, 'Ciudad Universitaria-120', 'Luis A.', '2023-03-12 03:12:28');


-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresa`
--

CREATE TABLE `empresa` (
  `id` int(11) NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `ruc` int(11) NOT NULL,
  `telefono` int(15) NOT NULL,
  `direccion` varchar(200) NOT NULL,
  `razon` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empresa`
--

INSERT INTO `empresa` (`id`, `nombre`, `ruc`, `telefono`, `direccion`, `razon`) VALUES
(1, 'Constantine', 10465162681, 924409282, 'Jr. Ica 123,Huancayo ', 'E.I.R.L.');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle`
--

CREATE TABLE `detalle` (
  `id` int(11) NOT NULL,
  `cod_pro` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `id_venta` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `codigo` varchar(30) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `proveedor` varchar(255) NOT NULL,
  `stock` int(3) NOT NULL,
  `precio` decimal(5,0) NOT NULL,
  `fecha` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `codigo`, `nombre`,`descripcion`, `proveedor`, `stock`, `precio`, `fecha`) VALUES
(1, 'P001', 'Polo','Material algodon de color verde,talla S y para dama','Confecciones Sara S.A', 100, 50, '2023-10-27 03:12:29'),
(2, 'P002', 'Pantalon','Material polistel de color negro,talla M-S-L para varon','Elegancy E.I.R.L', 130, 100, '2023-10-27 03:12:29'),
(3, 'P003', 'Camisa','Material Seda,modelo color entero para varon talla M-S-L','Mayoristas S.A', 90, 70, '2023-10-27 03:12:29'),
(4, 'P004', 'Polo','Material Piel de Durazno todos los colores y para dama','Moda Femenina S.A', 50, 80, '2023-10-27 03:12:29'),
(5, 'P005', 'Blusa','Material seda color rosado y blanco,para dama S-XS','Chicas Style S.A',200, 40, '2023-10-27 03:12:29'),
(6, 'P006', 'ChoMpa','Material Hilo ,negro y azul ,para varon ,talla M-L','Confeciones Miguelon S.A', 100, 50, '2023-10-27 03:12:29'),
(7, 'P007', 'Jeans','Material algodon de color azul,hielo y negro,para dama ,Talla 28-32','Moda Love S.A', 120, 200, '2023-10-27 03:12:29'),
(8, 'P008', 'Pantalon','Material Rigido ,color negro y azul , talla 30-36','Mayorits S.A', 100, 50, '2023-10-27 03:12:29'),
(9, 'P009', 'Camisa','Material algodon de color verde','Gamarra Camisas S.A', 100, 50, '2023-10-27 03:12:29'),
(10, 'P010', 'Polo','Material algodon modelo con estampado,para dama talla S-M','Julieta E.I.R.L', 100, 50, '2023-10-27 03:12:29');
-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedor`
--

CREATE TABLE `proveedor` (
  `id` int(11) NOT NULL,
  `ruc` int(20) NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `telefono` int(15) NOT NULL,
  `direccion` varchar(200) NOT NULL,
  `razon` varchar(200) NOT NULL,
  `fecha` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proveedor`
--

INSERT INTO `proveedor` (`id`, `ruc`, `nombre`, `telefono`, `direccion`, `razon`, `fecha`) VALUES
(1, 202345678, 'Confecciones Sara S.A', 917224842, 'La victoria-560', 'Confecciones Sara S.A', '2023-10-27 03:12:29'),
(2, 201467890, 'Elegancy E.I.R.L', 92344562, 'j.r Prado-560', 'Elegancy E.I.R.L', '2023-10-27 03:12:29'),
(3, 214748364, 'Mayoristas S.A', 999342123, 'Av.Leonidas-470', 'Mayoristas S.A', '2023-10-27 03:12:29'),
(4, 214748307, 'Moda Femenina S.A', 964741436, 'Jr. Real-120', 'Moda Femenina S.A', '2023-10-27 03:12:29'),
(5, 103456780, 'Chicas Style S.A', 987654321, 'Gamarra-860', 'Chicas Style S.A', '2023-10-27 03:12:29'),
(6, 207654321, 'Confeciones Miguelon S.A', 943141436, 'La victoria-750', 'Confeciones Miguelon S.A', '2023-10-27 03:12:29'),
(7, 105678900, 'Moda Love S.A', 917224841, 'Gamarra-340', 'Moda Love S.A.', '2023-10-27 03:12:29'),
(8, 205678921, 'Elegance Emporium S.A', 94911458, 'Av.Prado-560', 'Elegance Emporium S.A', '2023-10-27 03:12:29'),
(9, 102345679, 'TrendyThreads S.R.l', 956771150, 'Gamarra-340', 'TrendyThreads S.R.l', '2023-10-27 03:12:29'),
(10, 203892249, 'Urban Chic S.A', 964674801, 'Jr.Piura-430', 'Urban Chic S.A', '2023-10-27 03:12:29');


-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(4) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `pass` varchar(100) NOT NULL,
  `rol` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `correo`, `pass`, `rol`) VALUES
(1, 'Eucladiana', 'eu@gmail.com', '123', 'Administrador'),
(2, 'KarenCarhuas', 'elikacarhuas@gmail.com', '3938', 'Asistente'),
(3, 'Diandra', 'diandra@gmail.com', '123', 'Administrador'),
(4, 'Luis', 'luis@gmail.com', '123', 'Administrador');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas`
--

CREATE TABLE `ventas` (
  `id` int(11) NOT NULL,
  `cliente` varchar(100) NOT NULL,
  `vendedor` varchar(100) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `fecha` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `empresa`
--
ALTER TABLE `empresa`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `detalle`
--
ALTER TABLE `detalle`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `empresa`
--
ALTER TABLE `empresa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `detalle`
--
ALTER TABLE `detalle`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `ventas`
--
ALTER TABLE `ventas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
