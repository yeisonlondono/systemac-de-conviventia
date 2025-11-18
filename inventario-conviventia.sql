-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 29-10-2025 a las 20:57:35
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `inventario-conviventia`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `areas`
--

CREATE TABLE `areas` (
  `id_area` int(11) NOT NULL,
  `nombre_area` varchar(100) NOT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'ACTIVO'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `areas`
--

INSERT INTO `areas` (`id_area`, `nombre_area`, `estado`) VALUES
(1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO'),
(2, 'ADMINISTRATIVA', 'ACTIVO'),
(3, 'ADMINISTRATIVO', 'ACTIVO'),
(4, 'ASISTENTE RECURSOS FÍSICOS', 'ACTIVO'),
(5, 'BODEGA 1 PISO', 'ACTIVO'),
(6, 'CAFETERÍA', 'ACTIVO'),
(7, 'CAFETERÍA', 'ACTIVO'),
(8, 'CDA CARTAGENA', 'ACTIVO'),
(9, 'COCINA 1 PISO', 'ACTIVO'),
(10, 'COCINA PTI CARTAGENA', 'ACTIVO'),
(11, 'CONTABILIDAD', 'ACTIVO'),
(12, 'COORDINACIÓN EMPLEABILIDAD 3 PISO', 'ACTIVO'),
(13, 'COORDINACIÓN EMPRENDIMIENTO', 'ACTIVO'),
(14, 'COWORKING 2 PISO', 'ACTIVO'),
(15, 'GAF', 'ACTIVO'),
(16, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO'),
(17, 'GAF DIRECCIÓN CONTABLE', 'ACTIVO'),
(18, 'INFANCIA Y JUVENTUD', 'ACTIVO'),
(19, 'OFICINA 1 PISO', 'ACTIVO'),
(20, 'OFICINA 1 PISO', 'ACTIVO'),
(21, 'OFICINAS CDA CARTAGENA', 'ACTIVO'),
(22, 'PARLANTE MEETION', 'ACTIVO'),
(23, 'PATROCINIO', 'ACTIVO'),
(24, 'PELUQUERÍA', 'ACTIVO'),
(25, 'RECURSOS FÍSICOS', 'ACTIVO'),
(26, 'SALÓN 1A', 'ACTIVO'),
(27, 'SALÓN DE ALOJAMIENTO', 'ACTIVO'),
(28, 'SALONES DE CLASE', 'ACTIVO'),
(29, 'SECRETARÍA 1 PISO', 'ACTIVO'),
(30, 'SST', 'ACTIVO'),
(31, 'TALENTO HUMANO', 'ACTIVO');


-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `bajas`
--

CREATE TABLE `bajas` (
  `id_baja` int(11) NOT NULL,
  `id_bien` int(11) NOT NULL,
  `fecha_baja` date NOT NULL,
  `motivo_baja` varchar(100) NOT NULL,
  `descripcion_baja` text DEFAULT NULL,
  `responsable_baja` varchar(100) NOT NULL,
  `valor_bien` decimal(12,2) DEFAULT NULL,
  `sede` int(11) NOT NULL,
  `area` varchar(100) NOT NULL,
  `usuario_registro` varchar(50) NOT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `bajas`
--

INSERT INTO `bajas` (`id_baja`, `id_bien`, `fecha_baja`, `motivo_baja`, `descripcion_baja`, `responsable_baja`, `valor_bien`, `sede`, `area`, `usuario_registro`, `fecha_registro`) VALUES
(1, 35, '2025-10-29', 'OBSOLETO', 'YA NO HAY DEMANDA ', 'DIEGO ALEJANDRO VELANDIA LUGO', 0.00, 1, 'ADMINISTRATIVO ', 'DARWIN JOSE JIMENEZ CHAVEZ', '2025-10-29 19:46:12');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `bienes`
--

CREATE TABLE `bienes` (
  `id_bien` int(11) NOT NULL,
  `seriale` text NOT NULL,
  `color` text NOT NULL,
  `marca` text NOT NULL,
  `material` text NOT NULL,
  `sede` text NOT NULL,
  `nombre` text NOT NULL,
  `cantidad` int(10) NOT NULL,
  `ubicacion` text NOT NULL,
  `estado` text NOT NULL,
  `valor` decimal(11,0) NOT NULL,
  `valor_total` decimal(11,0) NOT NULL,
  `id_sede` int(11) NOT NULL,
  `fecha_registro` date NOT NULL,
  `responsable` varchar(100) NOT NULL,
  `cedula` int(15) NOT NULL,
  `observaciones` varchar(255) NOT NULL,
  `id_caracteristicas` int(11) NOT NULL,
  `cargo` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `bienes`
--

INSERT INTO `bienes` (`id_bien`, `seriale`, `color`, `marca`, `material`, `sede`, `nombre`, `cantidad`, `ubicacion`, `estado`, `valor`, `valor_total`, `id_sede`, `fecha_registro`, `responsable`, `cedula`, `observaciones`, `id_caracteristicas`, `cargo`) VALUES
(1, 'NA', 'Fresno', 'NA', 'Madera', '1', 'ESCRITORIO', 2, 'CONTABILIDAD', 'ACTIVO', 100000, 200000, 1, '2023-10-20', 'RAFAEL ANTONIO MONTES GROSSO', 4219027, 'BUEN ESTADO ', 21, 'ASISTENTE CONTABLE'),
(2, 'ADMON', 'Negro', 'NA', 'No Aplica', '1', 'ARCHIVADOR EN FORMICA 3 CAJONES ', 1, 'GAF DIRECCIÓN CONTABLE', 'ACTIVO', 150000, 150000, 1, '2023-10-20', 'RAFAEL ANTONIO MONTES GROSSO', 4219027, 'BUEN ESTADO ', 3, 'ASISTENTE CONTABLE'),
(3, 'NA', 'Negro', 'NA', 'No Aplica', '1', 'ARCHIVADOR EN FORMICA 3 CAJONES ', 1, 'GAF DIRECCIÓN CONTABLE', 'ACTIVO', 150000, 150000, 1, '2023-10-20', 'RAFAEL ANTONIO MONTES GROSSO', 4219027, 'BUEN ESTADO ', 3, 'ASISTENTE CONTABLE'),
(4, 'NA', 'Negro', 'NA', 'No Aplica', '1', 'ARCHIVADOR EN FORMICA 3 CAJONES ', 1, 'GAF DIRECCIÓN CONTABLE', 'ACTIVO', 150000, 150000, 1, '2023-10-20', 'RAFAEL ANTONIO MONTES GROSSO', 4219027, 'BUEN ESTADO ', 3, 'ASISTENTE CONTABLE'),
(5, 'NA', 'Gris', 'NA', 'Metal', '1', 'CALENTADOR ', 1, 'CONTABILIDAD ', 'ACTIVO', 80000, 80000, 1, '2023-10-20', 'RAFAEL ANTONIO MONTES GROSSO', 4219027, 'BUEN ESTADO ', 15, 'ASISTENTE CONTABLE'),
(6, 'NA', 'Negro', 'NA', 'Plastico', '1', 'SILLA GIRATORIA', 1, 'CONTABILIDAD ', 'ACTIVO', 399900, 399900, 1, '2023-10-20', 'RAFAEL ANTONIO MONTES GROSSO', 4219027, 'NUEVA ', 42, 'ASISTENTE CONTABLE'),
(7, 'NA', 'Fresno', 'NA', 'Metal', '1', 'ESCRITORIO', 1, 'CONTABILIDAD ', 'ACTIVO', 100000, 100000, 1, '2023-10-20', 'ANGELA YADIRA HUESO GONZALEZ', 1024523621, 'BUEN ESTADO ', 21, 'CONTADOR'),
(8, 'NA', 'Negro', 'NA', 'No Aplica', '1', 'ARCHIVADOR EN FORMICA 3 CAJONES ', 1, 'GAF DIRECCIÓN CONTABLE', 'ACTIVO', 50000, 50000, 1, '2023-10-20', 'ANGELA YADIRA HUESO GONZALEZ', 1024523621, 'BUEN ESTADO ', 3, 'CONTADOR'),
(9, 'NA', 'Gris', 'NA', 'Metal', '1', 'CALENTADOR ', 1, 'CONTABILIDAD ', 'ACTIVO', 80000, 80000, 1, '2023-10-20', 'ANGELA YADIRA HUESO GONZALEZ', 1024523621, 'BUEN ESTADO ', 15, 'CONTADOR'),
(10, 'NA ', 'Azul', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'CANECA DE BASURA ', 1, 'CONTABILIDAD ', 'ACTIVO', 10000, 10000, 1, '2023-10-20', 'ANGELA YADIRA HUESO GONZALEZ', 1024523621, 'BUEN ESTADO ', 16, 'CONTADOR'),
(11, 'NA', 'Negro', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'SILLA GIRATORIA', 1, 'CONTABILIDAD ', 'ACTIVO', 399900, 399900, 1, '2023-10-20', 'ANGELA YADIRA HUESO GONZALEZ', 1024523621, 'NUEVA ', 42, 'CONTADOR'),
(12, 'NA', 'Azul', 'NA', 'Metal', '1', 'SILLA EN PAÃÂÃÂÃÂÃÂO', 1, 'CONTABILIDAD ', 'ACTIVO', 20000, 20000, 1, '2023-10-20', 'ANGELA YADIRA HUESO GONZALEZ', 1024523621, 'BUEN ESTADO ', 41, 'CONTADOR'),
(13, 'NA ', 'Fresno', 'NA ', 'Metal', '1', 'ESCRITORIO', 2, 'CONTABILIDAD ', 'ACTIVO', 100000, 200000, 1, '2023-10-20', 'JOHAN ANDRES GONZALEZ HERNANDEZ', 1030618698, 'BUEN ESTADO ', 21, 'ASISTENTE CONTABLE'),
(14, 'NA ', 'Negro', 'NA ', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'SILLA GIRATORIA', 1, 'CONTABILIDAD ', 'ACTIVO', 399900, 399900, 1, '2023-10-20', 'JOHAN ANDRES GONZALEZ HERNANDEZ', 1030618698, 'NUEVA ', 42, 'ASISTENTE CONTABLE'),
(15, 'NA ', 'Azul', 'NA ', 'Metal', '1', 'SILLA GIRATORIA', 1, 'CONTABILIDAD ', 'ACTIVO', 30000, 30000, 1, '2023-10-20', 'JOHAN ANDRES GONZALEZ HERNANDEZ', 1030618698, 'BUEN ESTADO ', 42, 'ASISTENTE CONTABLE'),
(16, 'NA', 'Azul', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'CANECA DE BASURA ', 1, 'CONTABILIDAD ', 'ACTIVO', 10000, 10000, 1, '2023-10-20', 'JOHAN ANDRES GONZALEZ HERNANDEZ', 1030618698, 'BUEN ESTADO ', 16, 'ASISTENTE CONTABLE'),
(17, 'NA', 'Negro', 'NA', 'No Aplica', '1', 'ARCHIVADOR EN FORMICA 3 CAJONES ', 1, 'GAF DIRECCIÓN CONTABLE', 'ACTIVO', 50000, 50000, 1, '2023-10-20', 'JOHAN ANDRES GONZALEZ HERNANDEZ', 1030618698, 'BUEN ESTADO ', 3, 'ASISTENTE CONTABLE'),
(18, 'NA', 'Blanco', 'NA', 'Madera', '1', 'TABLERO', 1, 'CONTABILIDAD ', 'ACTIVO', 20000, 20000, 1, '2023-10-20', 'JOHAN ANDRES GONZALEZ HERNANDEZ', 1030618698, 'BUEN ESTADO ', 45, 'ASISTENTE CONTABLE'),
(19, 'NA', 'Fresno', 'NA', 'Metal', '1', 'ESCRITORIO', 2, 'CONTABILIDAD ', 'ACTIVO', 100000, 200000, 1, '2023-10-20', 'JHON EIDER ALVAREZ JIMENEZ', 1000221596, 'BUEN ESTADO ', 21, 'ASISTENTE CONTABLE'),
(20, 'NA', 'Negro', 'NA', 'Metal', '1', 'ARCHIVADOR EN FORMICA 3 CAJONES ', 1, 'GAF DIRECCIÓN CONTABLE', 'ACTIVO', 50000, 50000, 1, '2023-10-20', 'AIDA RUTH RIVERA GARZON', 51983375, 'BUEN ESTADO ', 3, 'ASISTENTE CONTABLE'),
(21, 'NA', 'Negro', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'SILLA GIRATORIA', 1, 'CONTABILIDAD ', 'ACTIVO', 399900, 399900, 1, '2023-10-20', 'JHON EIDER ALVAREZ JIMENEZ', 1000221596, 'NUEVA ', 42, 'ASISTENTE CONTABLE'),
(22, 'NA', 'Azul', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'SILLA EN PAÃÂÃÂÃÂÃÂO', 1, 'CONTABILIDAD ', 'ACTIVO', 20000, 20000, 1, '2023-10-20', 'JHON EIDER ALVAREZ JIMENEZ', 1000221596, 'BUEN ESTADO ', 41, 'ASISTENTE CONTABLE'),
(23, 'NA', 'Blanco', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'CANECA DE BASURA ', 1, 'CONTABILIDAD ', 'ACTIVO', 10000, 10000, 1, '2023-10-20', 'JHON EIDER ALVAREZ JIMENEZ', 1000221596, 'BUEN ESTADO ', 16, 'ASISTENTE CONTABLE'),
(24, 'NA ', 'Fresno', 'NA', 'Madera', '1', 'ESCRITORIO', 1, 'TALENTO HUMANO ', 'ACTIVO', 100000, 100000, 1, '2023-10-20', 'YESICA GUAYARA CUBILLOS', 1105780323, 'BUEN ESTADO ', 21, 'ASISTENTE ADMINISTRATIVO - NOMINA'),
(25, 'NA', 'Negro', 'NA', 'FÃÂÃÂÃÂÃÂ³rmica', '1', 'ARCHIVADOR EN FORMICA 3 CAJONES', 1, 'TALENTO HUMANO ', 'ACTIVO', 50000, 50000, 1, '2023-10-20', 'YESICA GUAYARA CUBILLOS', 1105780323, 'BUEN  ESTADO ', 3, 'ASISTENTE ADMINISTRATIVO - NOMINA'),
(26, 'NA', 'MarrÃÂÃÂÃÂÃÂ³n', 'NA ', 'Madera', '1', 'CANECA DE BASURA ', 1, 'TALENTO HUMANO ', 'ACTIVO', 10000, 10000, 1, '2023-10-20', 'YESICA GUAYARA CUBILLOS', 1105780323, 'BUEN ESTADO ', 16, 'ASISTENTE ADMINISTRATIVO - NOMINA'),
(27, 'NA ', 'Negro', 'NA ', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'SILLA GIRATORIA', 1, 'TALENTO HUMANO ', 'ACTIVO', 399900, 399900, 1, '2023-10-20', 'YESICA GUAYARA CUBILLOS', 1105780323, 'NUEVA ', 42, 'ASISTENTE ADMINISTRATIVO - NOMINA'),
(28, 'NA ', 'Azul', 'NA ', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'SILLA EN PAÃÂÃÂÃÂÃÂO', 1, 'TALENTO HUMANO ', 'ACTIVO', 20000, 20000, 1, '2023-10-20', 'YESICA GUAYARA CUBILLOS', 1105780323, 'BUEN ESTADO ', 41, 'ASISTENTE ADMINISTRATIVO - NOMINA'),
(29, 'NA ', 'Fresno', 'NA', 'Metal', '1', 'ESCRITORIO', 2, 'SST', 'ACTIVO', 100000, 200000, 1, '2023-10-20', 'LAURA YINETH BECERRA OBANDO', 1000988363, 'BUEN ESTADO ', 21, 'ASISTENTE DE SEGURIDAD Y SALUD EN EL TRABAJO'),
(30, 'NA ', 'Negro', 'NA ', 'Madera', '1', 'ARCHIVADOR EN FORMICA 3 CAJONES', 1, 'SST', 'ACTIVO', 50000, 50000, 1, '2023-10-20', 'LAURA YINETH BECERRA OBANDO', 1000988363, 'BUEN ESTADO ', 3, 'ASISTENTE DE SEGURIDAD Y SALUD EN EL TRABAJO'),
(31, 'NA ', 'Negro', 'NA ', 'Madera', '1', 'ARCHIVADOR FORMICA 3 CAJONES VERTICAL', 1, 'SST', 'ACTIVO', 50000, 50000, 1, '2023-10-20', 'LAURA YINETH BECERRA OBANDO', 1000988363, 'BUEN ESTADO', 3, 'ASISTENTE DE SEGURIDAD Y SALUD EN EL TRABAJO'),
(32, 'NA ', 'Negro', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'SILLA GIRATORIA', 1, 'SST', 'ACTIVO', 399900, 399900, 1, '2023-10-20', 'LAURA YINETH BECERRA OBANDO', 1000988363, 'NUEVA ', 42, 'ASISTENTE DE SEGURIDAD Y SALUD EN EL TRABAJO'),
(33, 'NA', 'Azul', 'NA', 'Metal', '1', 'SILLA EN PAÃÂÃÂÃÂÃÂO', 1, 'SST', 'ACTIVO', 20000, 20000, 1, '2023-10-20', 'LAURA YINETH BECERRA OBANDO', 1000988363, 'BUEN ESTADO', 41, 'ASISTENTE DE SEGURIDAD Y SALUD EN EL TRABAJO'),
(34, 'NA', 'Blanco', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'CANECA DE BASURA ', 1, 'SST', 'ACTIVO', 10000, 10000, 1, '2023-10-20', 'LAURA YINETH BECERRA OBANDO', 1000988363, 'BUEN ESTADO ', 16, 'ASISTENTE DE SEGURIDAD Y SALUD EN EL TRABAJO'),
(35, 'NA', 'Fresno', 'NA', 'Metal', '1', 'ESCRITORIO', 1, 'ADMINISTRATIVO ', 'DE BAJA', 100000, 100000, 1, '2023-10-20', 'DIEGO ALEJANDRO VELANDIA LUGO', 1073688179, 'BUEN ESTADO ', 21, 'CONDUCTOR'),
(36, 'NA', 'Negro', 'NA', 'Madera', '1', 'ARCHIVADOR EN FORMICA 3 CAJONES ', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 1, '2023-10-20', 'DIEGO ALEJANDRO VELANDIA LUGO', 1073688179, 'BUEN ESTADO ', 3, 'CONDUCTOR'),
(37, 'NA', 'Azul', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'SILLA GIRATORIA', 1, 'ADMINISTRATIVO ', 'ACTIVO', 30000, 30000, 1, '2023-10-20', 'DIEGO ALEJANDRO VELANDIA LUGO', 1073688179, 'BUEN ESTADO ', 42, 'CONDUCTOR'),
(38, 'NA', 'Fresno', 'NA', 'Madera', '1', 'ESCRITORIO', 2, 'ASISTENTE RECURSOS FÃÂÃÂÃÂÃÂSICOS ', 'ACTIVO', 100000, 200000, 1, '2023-10-20', 'SANDRA VIVIANA GONZALEZ LINARES', 1010225028, 'BUEN ESTADO ', 21, 'ASISTENTE ADMINISTRATIVA - RECURSOS FISICOS'),
(39, 'NA', 'Negro', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'SILLA GIRATORIA', 1, 'RECURSOS FÃÂÃÂÃÂÃÂSICOS ', 'ACTIVO', 399900, 399900, 1, '2023-10-20', 'SANDRA VIVIANA GONZALEZ LINARES', 1010225028, 'NUEVA ', 42, 'ASISTENTE ADMINISTRATIVA - RECURSOS FISICOS'),
(40, 'NA', 'Azul', 'NA', 'Madera', '1', 'SOFÃÂÃÂÃÂÃÂ', 1, 'RECURSOS FÃÂÃÂÃÂÃÂSICOS ', 'ACTIVO', 120000, 120000, 1, '2023-10-23', 'SANDRA VIVIANA GONZALEZ LINARES', 1010225028, 'BUEN ESTADO ', 44, 'ASISTENTE ADMINISTRATIVA - RECURSOS FISICOS'),
(41, 'NA', 'Negro', 'NA', 'FÃÂÃÂÃÂÃÂ³rmica', '1', 'ARCHIVADOR FORMICA 2 CAJONES', 1, 'RECURSOS FÃÂÃÂÃÂÃÂSICOS ', 'ACTIVO', 50000, 50000, 1, '2023-10-23', 'SANDRA CONSTANZA ROMERO SANCHEZ', 52473672, 'BUEN ESTADO ', 3, 'GESTOR DE MEJORA CONTINUA'),
(42, 'NA', 'Negro', 'NA', 'FÃÂÃÂÃÂÃÂ³rmica', '1', 'ARCHIVADOR EN FORMICA 3 CAJONES', 1, 'RECURSOS FÃÂÃÂÃÂÃÂSICOS ', 'ACTIVO', 50000, 50000, 1, '2023-10-23', 'SANDRA VIVIANA GONZALEZ LINARES', 1010225028, 'BUEN ESTADO ', 3, 'ASISTENTE ADMINISTRATIVA - RECURSOS FISICOS'),
(43, 'NA', 'Gris', 'NA', 'Metal', '1', 'CALENTADOR ', 1, 'RECURSOS FÃÂÃÂÃÂÃÂSICOS ', 'ACTIVO', 80000, 80000, 1, '2023-10-23', 'SANDRA VIVIANA GONZALEZ LINARES', 1010225028, 'BUEN ESTADO ', 15, 'ASISTENTE ADMINISTRATIVA - RECURSOS FISICOS'),
(44, 'NA', 'Azul', 'NA', 'Metal', '1', 'SILLA EN PAÃÂÃÂÃÂÃÂO', 1, 'RECURSOS FÃÂÃÂÃÂÃÂSICOS ', 'ACTIVO', 20000, 20000, 1, '2023-10-23', 'SANDRA VIVIANA GONZALEZ LINARES', 1010225028, 'BUEN ESTADO ', 41, 'ASISTENTE ADMINISTRATIVA - RECURSOS FISICOS'),
(45, 'NA', 'Azul', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'CANECA DE BASURA ', 1, 'RECURSOS FÃÂÃÂÃÂÃÂSICOS ', 'ACTIVO', 10000, 10000, 1, '2023-10-23', 'SANDRA VIVIANA GONZALEZ LINARES', 1010225028, 'BUEN ESTADO ', 16, 'ASISTENTE ADMINISTRATIVA - RECURSOS FISICOS'),
(46, 'NA', 'Negro', 'NA', 'FÃÂÃÂÃÂÃÂ³rmica', '1', 'ARCHIVADOR FORMICA 4 CAJONES VERTICAL', 2, 'RECURSOS FÃÂÃÂÃÂÃÂSICOS ', 'ACTIVO', 150000, 300000, 1, '2023-10-23', 'SANDRA VIVIANA GONZALEZ LINARES', 1010225028, 'BUEN ESTADO ', 7, 'ASISTENTE ADMINISTRATIVA - RECURSOS FISICOS'),
(47, 'NA', 'Blanco', 'NA', 'Madera', '1', 'TABLERO', 1, 'RECURSOS FÃÂÃÂÃÂÃÂSICOS ', 'ACTIVO', 20000, 20000, 1, '2023-10-23', 'SANDRA VIVIANA GONZALEZ LINARES', 1010225028, 'BUEN ESTADO ', 45, 'ASISTENTE ADMINISTRATIVA - RECURSOS FISICOS'),
(48, 'NA', 'Amarillo', 'NA', 'Madera', '1', 'PERCHERO', 1, 'RECURSOS FÃÂÃÂÃÂÃÂSICOS ', 'ACTIVO', 30000, 30000, 1, '2023-10-23', 'SANDRA VIVIANA GONZALEZ LINARES', 1010225028, 'BUEN ESTADO ', 36, 'ASISTENTE ADMINISTRATIVA - RECURSOS FISICOS'),
(49, 'NA', 'Negro', 'NA', 'Madera', '1', 'CUADRO', 1, 'RECURSOS FÃÂÃÂÃÂÃÂSICOS ', 'ACTIVO', 30000, 30000, 1, '2023-10-23', 'SANDRA VIVIANA GONZALEZ LINARES', 1010225028, 'BUEN ESTADO ', 19, 'ASISTENTE ADMINISTRATIVA - RECURSOS FISICOS'),
(50, 'NA', 'Fresno', 'NA', 'Metal', '1', 'ESCRITORIO', 2, 'ADMINISTRATIVO ', 'ACTIVO', 100000, 200000, 1, '2023-10-23', 'OLGA LUCIA MARIN ROJAS', 52880662, 'BUEN ESTADO ', 21, 'DIRECTOR ADMINISTRATIVO'),
(51, 'NA', 'Negro', 'NA ', 'Madera', '1', 'ARCHIVADOR FORMICA 4 CAJONES VERTICAL', 1, 'ADMINISTRATIVO ', 'ACTIVO', 150000, 150000, 1, '2023-10-23', 'OLGA LUCIA MARIN ROJAS', 52880662, 'BUEN ESTADO ', 7, 'DIRECTOR ADMINISTRATIVO'),
(52, 'NA', 'Negro', 'NA', 'Metal', '1', 'ARCHIVADOR EN FORMICA 3 CAJONES ', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 1, '2023-10-23', 'OLGA LUCIA MARIN ROJAS', 52880662, 'BUEN ESTADO ', 3, 'DIRECTOR ADMINISTRATIVO'),
(53, 'NA', 'Negro', 'NA', 'FÃÂÃÂÃÂÃÂ³rmica', '1', 'ARCHIVADOR FORMICA 2 CAJONES', 1, 'ADMINISTRATIVA ', 'ACTIVO', 50000, 50000, 1, '2023-10-23', 'OLGA LUCIA MARIN ROJAS', 52880662, 'BUEN ESTADO ', 3, 'DIRECTOR ADMINISTRATIVO'),
(54, 'NA', 'Amarillo', 'NA', 'Madera', '1', 'ESTANTE ARCHIVADOR EN TUBO MADERA 5 NIVELES ', 2, 'ADMINISTRATIVO ', 'ACTIVO', 100000, 200000, 1, '2023-10-23', 'OLGA LUCIA MARIN ROJAS', 52880662, 'BUEN ESTADO ', 24, 'DIRECTOR ADMINISTRATIVO'),
(55, 'NA', 'Negro', 'NA', 'Madera', '1', 'ARCHIVADOR FORMICA 4 CAJONES VERTICAL', 1, 'ADMINISTRATIVO ', 'ACTIVO', 150000, 150000, 1, '2023-10-23', 'OLGA LUCIA MARIN ROJAS', 52880662, 'BUEN ESTADO ', 7, 'DIRECTOR ADMINISTRATIVO'),
(56, 'NA', 'Negro', 'NA', 'Metal', '1', 'SILLA GIRATORIA', 1, 'ADMINISTRATIVA ', 'ACTIVO', 399900, 399900, 1, '2023-10-23', 'OLGA LUCIA MARIN ROJAS', 52880662, 'NUEVA ', 42, 'DIRECTOR ADMINISTRATIVO'),
(57, 'NA', 'Otro', 'NA', 'Otro', '1', 'SILLA EN PAÃÂÃÂÃÂÃÂÃÂÃÂÃÂÃÂO', 2, 'ADMINISTRATIVA ', 'ACTIVO', 20000, 40000, 1, '2023-10-23', 'OLGA LUCIA MARIN ROJAS', 52880662, 'BUEN ESTADO ', 41, 'DIRECTOR ADMINISTRATIVO'),
(58, 'NA', 'Azul', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'CANECA DE BASURA ', 1, 'ADMINISTRATIVO ', 'ACTIVO', 10000, 10000, 1, '2023-10-23', 'OLGA LUCIA MARIN ROJAS', 52880662, 'BUEN ESTADO ', 16, 'DIRECTOR ADMINISTRATIVO'),
(59, 'NA', 'Fresno', 'NA', 'Metal', '1', 'ESCRITORIO', 2, 'CONTABILIDAD ', 'ACTIVO', 100000, 200000, 1, '2023-10-23', 'LINA XIMENA RIVERA GARZON', 52085402, 'BUEN ESTADO ', 21, 'DIRECTOR FINANCIERO Y CONTABLE'),
(60, 'NA', 'Negro', 'NA', 'FÃÂÃÂÃÂÃÂ³rmica', '1', 'ARCHIVADOR FORMICA 2 CAJONES', 1, 'CONTABILIDAD ', 'ACTIVO', 50000, 50000, 1, '2023-10-23', 'LINA XIMENA RIVERA GARZON', 52085402, 'BUEN ESTADO ', 3, 'DIRECTOR FINANCIERO Y CONTABLE'),
(61, 'NA', 'Negro', 'NA', 'Metal', '1', 'SILLA GIRATORIA', 1, 'CONTABILIDAD ', 'ACTIVO', 399900, 399900, 1, '2023-10-23', 'LINA XIMENA RIVERA GARZON', 52085402, 'BUEN ESTADO ', 42, 'DIRECTOR FINANCIERO Y CONTABLE'),
(62, 'NA', 'Amarillo', 'NA', 'Madera', '1', 'PERCHERO', 1, 'CONTABILIDAD ', 'ACTIVO', 30000, 30000, 1, '2023-10-23', 'LINA XIMENA RIVERA GARZON', 52085402, 'BUEN ESTADO ', 36, 'DIRECTOR FINANCIERO Y CONTABLE'),
(63, 'NA', 'Azul', 'NA', 'Madera', '1', 'CANECA DE BASURA ', 1, 'CONTABILIDAD ', 'ACTIVO', 10000, 10000, 1, '2023-10-23', 'LINA XIMENA RIVERA GARZON', 52085402, 'BUEN ESTADO ', 16, 'DIRECTOR FINANCIERO Y CONTABLE'),
(64, 'NA', 'Negro', 'NA', 'FÃÂÃÂÃÂÃÂ³rmica', '1', 'ARCHIVADOR FORMICA 4 CAJONES VERTICAL', 1, 'cartagena', 'ACTIVO', 150000, 150000, 3, '2023-10-23', 'AIDA RUTH RIVERA GARZON', 52085402, 'BUEN ESTADO ', 7, 'DIRECTOR FINANCIERO Y CONTABLE'),
(65, 'NA', 'Blanco', 'NA', 'Madera', '1', 'TABLERO', 1, 'INFANCIA Y JUVENTUD ', 'ACTIVO', 289170, 289170, 1, '2023-10-23', 'LILIANA MARIA GIRALDO BAYONA', 52901024, 'NUEVO ', 45, 'OFICIAL DE PROGRAMA - INFANCIA Y JUVENTUD'),
(66, 'NA', 'Otro', 'NA', 'Madera', '1', 'RETABLO', 2, 'INFANCIA Y JUVENTUD ', 'ACTIVO', 50000, 100000, 1, '2023-10-23', 'LILIANA MARIA GIRALDO BAYONA', 52901024, 'BUEN ESTADO ', 40, 'OFICIAL DE PROGRAMA - INFANCIA Y JUVENTUD'),
(67, 'NA', 'Otro', 'NA', 'Madera', '1', 'CARTELERA EN CORCHO ', 3, 'INFANCIA Y JUVENTUD ', 'ACTIVO', 20000, 60000, 1, '2023-10-23', 'LILIANA MARIA GIRALDO BAYONA', 52901024, 'BUEN ESTADO ', 17, 'OFICIAL DE PROGRAMA - INFANCIA Y JUVENTUD'),
(68, 'NA', 'Negro', 'NA', 'Madera', '1', 'ARCHIVADOR CUADRADO DE 4 CAJONES', 2, 'INFANCIA Y JUVENTUD ', 'ACTIVO', 100000, 200000, 1, '2023-10-23', 'LILIANA MARIA GIRALDO BAYONA', 52901024, 'BUEN ESTADO ', 11, 'OFICIAL DE PROGRAMA - INFANCIA Y JUVENTUD'),
(69, 'NA', 'Gris', 'NA', 'Metal', '1', 'ESTANTE METÃÂÃÂÃÂÃÂLICO 5 NIVELES', 1, 'INFANCIA Y JUVENTUD ', 'ACTIVO', 100000, 100000, 1, '2023-10-23', 'LILIANA MARIA GIRALDO BAYONA', 52901024, 'BUEN ESTADO ', 25, 'OFICIAL DE PROGRAMA - INFANCIA Y JUVENTUD'),
(70, 'NA', 'Negro', 'NA', 'Metal', '1', 'SILLA GIRATORIA', 1, 'INFANCIA Y JUVENTUD ', 'ACTIVO', 399900, 399900, 1, '2023-10-23', 'LILIANA MARIA GIRALDO BAYONA', 52901024, 'NUEVO ', 42, 'OFICIAL DE PROGRAMA - INFANCIA Y JUVENTUD'),
(71, 'NA', 'Azul', 'NA', 'Metal', '1', 'SILLA GIRATORIA', 1, 'INFANCIA Y JUVENTUD ', 'ACTIVO', 30000, 30000, 1, '2023-10-23', 'LILIANA MARIA GIRALDO BAYONA', 52901024, 'BUEN ESTADO ', 42, 'OFICIAL DE PROGRAMA - INFANCIA Y JUVENTUD'),
(72, 'NA', 'Negro', 'NA', 'FÃÂÃÂÃÂÃÂ³rmica', '1', 'ARCHIVADOR FORMICA 3 CAJONES', 1, 'PATROCINIO ', 'ACTIVO', 50000, 50000, 1, '2023-10-24', 'LUISA FERNANDA ORTIZ RINCON', 1136888465, 'BUEN ESTADO ', 3, 'GESTOR NACIONAL DE PATROCINIO'),
(73, 'NA', 'Negro', 'NA', 'Metal', '1', 'SILLA GIRATORIA', 1, 'PATROCINIO ', 'ACTIVO', 399900, 399900, 1, '2023-10-24', 'LUISA FERNANDA ORTIZ RINCON', 1136888465, 'NUEVA ', 42, 'GESTOR NACIONAL DE PATROCINIO'),
(74, 'NA', 'Azul', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'SILLA GIRATORIA', 1, 'PATROCINIO ', 'ACTIVO', 30000, 30000, 1, '2023-10-24', 'LUISA FERNANDA ORTIZ RINCON', 1136888465, 'BUEN ESTADO ', 42, 'GESTOR NACIONAL DE PATROCINIO'),
(75, 'NA', 'Blanco', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'CANECA DE BASURA ', 1, 'PATROCINIO ', 'ACTIVO', 10000, 10000, 1, '2023-10-24', 'LUISA FERNANDA ORTIZ RINCON', 1136888465, 'BUEN ESTADO ', 16, 'GESTOR NACIONAL DE PATROCINIO'),
(76, 'NA', 'Otro', 'NA', 'Madera', '1', 'CARTELERA EN CORCHO ', 1, 'PATROCINIO ', 'ACTIVO', 20000, 20000, 1, '2023-10-24', 'LUISA FERNANDA ORTIZ RINCON', 1136888465, 'BUEN ESTADO', 17, 'GESTOR NACIONAL DE PATROCINIO'),
(77, 'NA', 'Negro', 'NA', 'Metal', '1', 'SILLA GIRATORIA', 1, 'PATROCINIO ', 'ACTIVO', 399900, 399900, 1, '2023-10-24', 'SANDRA ELIZABETH CA?ON OSORIO', 52884268, 'NUEVA ', 42, 'DIRECTOR DE PATROCINIO INTERNACIONAL'),
(78, 'NA', 'Gris', 'NA', 'Aluminio', '1', 'CAJA FUERTE ', 1, 'CONTABILIDAD ', 'ACTIVO', 800000, 800000, 1, '2023-10-24', 'AIDA RUTH RIVERA GARZON', 51983375, 'BUEN ESTADO ', 14, 'GERENTE ADMINISTRATIVO Y FINANCIERO'),
(79, 'NA', 'Negro', 'NA', 'Madera', '1', 'CUADRO', 1, 'CONTABILIDAD ', 'ACTIVO', 30000, 30000, 1, '2023-10-24', 'AIDA RUTH RIVERA GARZON', 51983375, 'BUEN ESTADO ', 19, 'GERENTE ADMINISTRATIVO Y FINANCIERO'),
(80, 'NA', 'MarrÃÂÃÂÃÂÃÂ³n', 'NA', 'Madera', '1', 'CANECA DE BASURA ', 1, 'CONTABILIDAD ', 'ACTIVO', 10000, 10000, 1, '2023-10-24', 'AIDA RUTH RIVERA GARZON', 51983375, 'BUEN ESTADO ', 16, 'GERENTE ADMINISTRATIVO Y FINANCIERO'),
(81, 'NA', 'Negro', 'NA', 'Metal', '1', 'MICROONDAS', 1, 'CAFETERIA ', 'ACTIVO', 30000, 30000, 1, '2023-10-24', 'CARMEN YAMILE GONZALEZ', 52457968, 'BUEN ESTADO ', 33, 'SERVICIOS GENERALES'),
(82, 'NA', 'Gris', 'NA', 'Metal', '1', 'GRECA', 1, 'CAFETERÃÂÃÂÃÂÃÂA ', 'ACTIVO', 800000, 800000, 1, '2023-10-24', 'CARMEN YAMILE GONZALEZ', 52457968, 'BUEN ESTADO ', 28, 'SERVICIOS GENERALES'),
(83, 'NA', 'Gris', 'NA', 'Metal', '1', 'CANECA DE BASURA ', 1, 'CAFETERÃÂÃÂÃÂÃÂA ', 'ACTIVO', 30000, 30000, 1, '2023-10-24', 'CARMEN YAMILE GONZALEZ', 52457968, 'BUEN ESTADO ', 16, 'SERVICIOS GENERALES'),
(84, 'NA', 'Negro', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'CAFETERA', 1, 'CAFETERÃÂÃÂÃÂÃÂA ', 'ACTIVO', 70000, 70000, 1, '2023-10-24', 'CARMEN YAMILE GONZALEZ', 52457968, 'BUEN ESTADO ', 13, 'SERVICIOS GENERALES'),
(85, 'NA', 'Otro', 'NA', 'Vidrio', '1', 'FLORERO', 1, 'CAFETERÃÂÃÂÃÂÃÂA ', 'ACTIVO', 20000, 20000, 1, '2023-10-24', 'CARMEN YAMILE GONZALEZ', 52457968, 'BUEN ESTADO ', 27, 'SERVICIOS GENERALES'),
(86, 'NA', 'Blanco', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'CAFETERA', 1, 'CAFETERÃÂÃÂÃÂÃÂA ', 'ACTIVO', 140000, 140000, 1, '2023-10-24', 'CARMEN YAMILE GONZALEZ', 52457968, 'BUEN ESTADO ', 13, 'SERVICIOS GENERALES'),
(87, 'NA', 'Gris', 'NA', 'Metal', '1', 'DISPENSADOR', 1, 'CAFETERÃÂÃÂÃÂÃÂA ', 'ACTIVO', 20000, 20000, 1, '2023-10-24', 'CARMEN YAMILE GONZALEZ', 52457968, 'BUEN ESTADO ', 20, 'SERVICIOS GENERALES'),
(88, 'NA', 'Fresno', 'NA', 'Madera', '1', 'REPISA', 4, 'CAFETERÃÂÃÂÃÂÃÂA ', 'ACTIVO', 120000, 480000, 1, '2023-10-24', 'CARMEN YAMILE GONZALEZ', 52457968, 'BUEN ESTADO ', 39, 'SERVICIOS GENERALES'),
(89, 'NA', 'Gris', 'NA', 'Metal', '1', 'DISPENSADOR', 1, 'CAFETERÃÂÃÂÃÂÃÂA ', 'ACTIVO', 80000, 80000, 1, '2023-10-24', 'CARMEN YAMILE GONZALEZ', 52457968, 'BUEN ESTADO ', 20, 'SERVICIOS GENERALES'),
(90, 'NA', 'Negro', 'NA', 'Metal', '1', 'NEVERA', 1, 'CAFETERÃÂÃÂÃÂÃÂA ', 'ACTIVO', 2800000, 2800000, 1, '2023-10-24', 'CARMEN YAMILE GONZALEZ', 52457968, 'BUEN ESTADO ', 35, 'SERVICIOS GENERALES'),
(91, 'NA', 'Negro', 'NA', 'Madera', '1', 'SILLA EN PAÃÂÃÂÃÂÃÂO', 12, 'CAFETERÃÂÃÂÃÂÃÂA ', 'ACTIVO', 94900, 1138800, 1, '2023-10-24', 'CARMEN YAMILE GONZALEZ', 52457968, 'BUEN ESTADO ', 41, 'SERVICIOS GENERALES'),
(92, 'NA', 'Otro', 'NA', 'Vidrio', '1', 'TABLERO', 3, 'CAFETERÃÂÃÂÃÂÃÂA ', 'ACTIVO', 196000, 588000, 1, '2023-10-24', 'CARMEN YAMILE GONZALEZ', 52457968, 'BUEN ESTADO ', 45, 'SERVICIOS GENERALES'),
(93, 'NA', 'Fresno', 'NA', 'Madera', '1', 'MESA', 3, 'CAFETERÃÂÃÂÃÂÃÂA ', 'ACTIVO', 700000, 2100000, 1, '2023-10-24', 'CARMEN YAMILE GONZALEZ', 52457968, 'BUEN ESTADO ', 31, 'SERVICIOS GENERALES'),
(94, 'NA', 'Negro', 'NA', 'PlÃÂÃÂÃÂÃÂ¡stico', '1', 'CAFETERA', 1, 'CAFETERÃÂÃÂÃÂÃÂA ', 'ACTIVO', 120000, 120000, 1, '2023-10-24', 'CARMEN YAMILE GONZALEZ', 52457968, 'BUEN ESTADO ', 13, 'SERVICIOS GENERALES'),
(95, '', 'Blanco', 'N/A', 'Plástico', '3', 'TABLERO', 27, 'SALONES DE CLASE', 'ACTIVO', 300000, 8, 3, '2024-05-13', 'CARLOS POSADA', 73186428, 'ESTOS TABLEROS SE ENCUENTRAN DISTRIBUIDOS EN LOS ALONES DE PREESCOLAR A BACHILLERATO', 45, 'DOCENTE'),
(96, 'GRTG', 'Gris', 'RIMAS', 'Metal', '3', 'SILLA 9A', 1, 'SALON 1A', 'ACTIVO', 5000, 5000, 3, '2024-05-14', 'JUAN ', 1337467, '\r\nSE ENTREGA FUNCIONAL', 51, 'DOCENTE'),
(97, '', 'Negro', 'NA', 'Plástico', '3', 'SILLAS DE ESCRITORIO', 28, 'OFICINAS CDA CARTAGENA', 'ACTIVO', 360000, 10080000, 3, '2024-05-16', 'CARLOS POSADA', 73186428, 'ESTAS 28 SILLAS SE ENCUENTRAN DISTRIBUIDAS EN TODAS LAS OFICINAS DEL COLEGIO CARTAGENA,CABE RESALTAR QUE TIENE DIFERENTES COLORES', 2, 'COORD. LOGISTICO'),
(101, 'N/A', 'NEGRO', '', 'PLASTICOS CON TELA', '3', 'SILLA GIRATORIA', 12, 'CDA-CARTAGENA', 'Bueno', 179000, 2148000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 42, 'Coord. Logistico'),
(102, 'N/A', 'AZUL', '', 'METAL', '3', 'ARCHIVADOR FLOTANTE', 2, 'CDA-CARTAGENA', 'Bueno', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 149, 'Coord. Logistico'),
(103, 'N/A', 'MADERA', '', 'MADERA', '3', 'ARCHIVADOR MADERA 2 PUESTOS', 1, 'CDA-CARTAGENA', 'Bueno', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 150, 'Coord. Logistico'),
(104, 'N/A', 'AZUL', '', 'PLASTICO Y METAL', '3', 'SILLA INTERLOCUTOR', 4, 'CDA-CARTAGENA', 'regular', 209000, 836000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 43, 'Coord. Logistico'),
(105, 'N/A', 'GRIS', '', 'METAL', '3', 'ARCHIVADOR 3 PUESTO', 2, 'CDA-CARTAGENA', 'regular', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 149, 'Coord. Logistico'),
(108, 'N/A', 'blanco', 'BIGSTORION', 'PLASTICO Y METAL', '3', 'AIRE Minisplit', 1, 'CDA-CARTAGENA', 'Bueno', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 147, 'Coord. Logistico'),
(109, 'N/A', 'BLANCO', 'SANKEY', 'PLASTICO Y METAL', '3', 'AIRE Minisplit', 1, 'CDA-CARTAGENA', 'Bueno', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 147, 'Coord. Logistico'),
(110, 'N/A', 'BLANCO', 'MIRAGE', 'PLASTICO Y METAL', '3', 'AIRE Minisplit', 1, 'CDA-CARTAGENA', 'Bueno', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 147, 'Coord. Logistico'),
(111, 'N/A', 'BLANCOS', 'KDK', 'METAL', '3', 'ABANICO DE TECHO', 8, 'CDA-CARTAGENA', 'regular', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 143, 'Coord. Logistico'),
(112, 'N/A', 'BLANCIO', 'ALTESKA', 'PLASTICO', '3', 'ABANICO PARED', 2, 'CDA-CARTAGENA', 'Bueno', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 144, 'Coord. Logistico'),
(114, 'N/A', 'NEGRO', 'CALENNGER43\"109CM SMART FHD', 'PLASTICO Y METAL', '3', 'TELEVISOR', 5, 'CDA-CARTAGENA', 'Bueno', 700000, 3500000, 3, '2023-07-24', 'Gina Torres Martinez', 45523968, '', 140, 'Coord. Logistico'),
(115, 'N/A', 'AZUL', 'MADEFLEX', 'MADERA', '3', 'RECEPCION', 1, 'CDA-CARTAGENA', 'regular', 800000, 800000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 231, 'Coord. Logistico'),
(117, 'N/A', 'MADERA', '', 'MADERA', 'CDA-CARTAGENA', 'NOCHERO', 1, 'CDA-CARTAGENA', 'Bueno', 169000, 169000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 214, 'Coord. Logistico'),
(118, 'N/A', 'BLANCA', '', 'TELA', '3', 'CORTINAS', 2, 'CDA-CARTAGENA', 'Bueno', 70000, 140000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 182, 'Coord. Logistico'),
(121, 'N/A', 'BLANCO', '', 'TELA', '3', 'PLUMON EXTRA 225 X 220', 1, 'CDA-CARTAGENA', 'BUENO', 169900, 169900, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 225, 'Coord. Logistico'),
(122, 'N/A', 'BLANCO', '', 'TELA', '3', 'PROTECTOR DE ALMOHADA', 4, 'CDA-CARTAGENA', 'Bueno', 25126, 100504, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 229, 'Coord. Logistico'),
(123, 'N/A', 'AZUL Y NEGRO', '', 'PLASTICO Y METAL', '3', 'SILLA GIRATORIA', 7, 'CDA-CARTAGENA', 'Bueno', 179000, 1253000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 42, 'Coord. Logistico'),
(125, 'N/A', 'MADERA', '', 'MADERA', '3', 'ARCHIVADOR MADERA 2 PUESTOS', 2, 'CDA-CARTAGENA', 'regular', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 150, 'Coord. Logistico'),
(126, 'N/A', 'GRIS', '', 'METAL', '3', 'ARCHIVADOR 4 PUESTOS', 1, 'CDA-CARTAGENA', 'Bueno', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 149, 'Coord. Logistico'),
(129, 'N/A', 'AZUL', '', 'METAL', '3', 'ARCHICADOR FLOTANTE', 4, 'CDA-CARTAGENA', 'BUENO', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 149, 'Coord. Logistico'),
(131, 'N/A', 'HUESO', '', 'METAL', '3', 'CAJILLA DE SEGURIDAD', 1, 'CDA-CARTAGENA', 'Bueno', 180, 180, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 166, 'Coord. Logistico'),
(132, 'N/A', 'AZUL', '', 'PLASTICO Y METAL', '3', 'SILLA INTERLOCUTOR', 4, 'CDA-CARTAGENA', 'regular', 129000, 516000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 43, 'Coord. Logistico'),
(133, 'N/A', 'MADERA', 'MADERA', '', '3', 'PAPELERA', 2, 'CDA-CARTAGENA', 'Bueno', 50000, 100000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 16, 'Coord. Logistico'),
(135, 'N/A', 'AZUL', '', 'PLASTICO Y METAL', '3', 'SILLA CON BRAZOS', 30, 'CDA-CARTAGENA', 'Bueno', 140140, 4204200, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 41, 'Coord. Logistico'),
(136, 'N/A', 'AZUL', '', 'PLASTI', '3', 'SILLA SIN BRAZO', 32, 'CDA-CARTAGENA', 'regular', 39000, 1248000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 2, 'Coord. Logistico'),
(137, 'N/A', 'BLANCA', '', 'PLASTICO', '3', 'SILLA SIN BRAZO', 33, 'CDA-CARTAGENA', 'regular', 39000, 1287000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 2, 'Coord. Logistico'),
(138, 'N/A', 'BLANCO', 'KDK', 'METAL', '3', 'ABANICO TECHO', 4, 'CDA-CARTAGENA', 'BUENO', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 143, 'Coord. Logistico'),
(139, 'N/A', 'NEGRO', 'SAMSUNG', 'PLASTICO Y METAL', '3', 'TV pantalla plana marca samsung 42\"', 1, 'CDA-CARTAGENA', 'Bueno', 1200000, 1200000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 142, 'Coord. Logistico'),
(140, 'N/A', 'BLANCO', '', 'ACRILICO METAL', '3', 'tablero acrilico con soporte', 1, 'CDA-CARTAGENA', 'Bueno', 100000, 100000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 45, 'Coord. Logistico'),
(141, 'N/A', 'BLANCO', '', 'METAL', 'CDA-CARTAGENA', 'mesas rectangulares de aluminio', 4, 'CDA-CARTAGENA', 'Bueno', 275000, 1100000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 31, 'Coord. Logistico'),
(142, 'N/A', 'BLANCO', '', 'PLASTICO', 'CDA-CARTAGENA', 'mesas plegables rectangulres blancas', 5, 'CDA-CARTAGENA', 'Bueno', 279000, 1395000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 31, 'Coord. Logistico'),
(144, 'N/A', 'NEGRA', 'HOME', 'METAL Y VIDRIO', '3', 'CAFETERA', 1, 'CDA-CARTAGENA', 'regular', 80, 80, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 13, 'Coord. Logistico'),
(146, 'N/A', 'BLANCO', '', 'PLASTICO', '3', 'tablas de picar grandes', 2, 'CDA-CARTAGENA', 'regular', 10000, 20000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 238, 'Coord. Logistico'),
(148, 'N/A', 'VERDE', '', 'PLASTICO', '3', 'tanques de 5 Lt', 1, 'CDA-CARTAGENA', 'regular', 5000, 5000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 239, 'Coord. Logistico'),
(151, 'N/A', 'GRIS', '', 'METAL', '3', 'cucharas grandes', 22, 'CDA-CARTAGENA', 'Bueno', 5000, 110000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 184, 'Coord. Logistico'),
(152, 'N/A', 'GRIS', '', 'METAL', '3', 'cucharas grandes', 1, 'CDA-CARTAGENA', 'Bueno', 15000, 15000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 184, 'Coord. Logistico'),
(153, 'N/A', 'GRIS', '', 'METAL', '3', 'abrelatas', 1, 'CDA-CARTAGENA', 'Bueno', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 145, 'Coord. Logistico'),
(155, 'N/A', 'GRIS', '', 'METAL', 'CDA-CARTAGENA', 'mezcladores', 3, 'CDA-CARTAGENA', 'Bueno', 11000, 33000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 210, 'Coord. Logistico'),
(157, 'N/A', 'GRIS', '', 'METAL', '3', 'pinzas', 1, 'CDA-CARTAGENA', 'Bueno', 10000, 10000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 222, 'Coord. Logistico'),
(160, 'N/A', 'GRIS', 'DULCE INCA', 'METAL', '3', 'CUCHARA 1958 DULCE INCA', 17, 'CDA-CARTAGENA', 'Bueno', 2689, 45713, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 184, 'Coord. Logistico'),
(161, 'N/A', 'GRIS', '', 'METAL', '3', 'CUCHILLO 1958 MESA', 22, 'CDA-CARTAGENA', 'Bueno', 6471, 142362, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 185, 'Coord. Logistico'),
(162, 'N/A', 'GRIS', '', 'META', '3', 'TENEDOR 1958 MESA', 22, 'CDA-CARTAGENA', 'Bueno', 3277, 72094, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 243, 'Coord. Logistico'),
(163, 'N/A', 'GRIS', 'WINCO', 'METAL', '3', 'SACACORCHO CO-712 WINCO', 5, 'CDA-CARTAGENA', 'Bueno', 27311, 136555, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 186, 'Coord. Logistico'),
(164, 'N/A', 'MADERA Y VIDRIO', '', 'MADERA Y VIDRIO', '3', 'PIMENTERO DE MADERA 10 CM', 1, 'CDA-CARTAGENA', 'Bueno', 32353, 32353, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 223, 'Coord. Logistico'),
(165, 'N/A', 'TRANSPARENTE', '', 'VIDRIO', '3', 'as para vino tinto', 12, 'CDA-CARTAGENA', '', 3697, 44364, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 180, 'Coord. Logistico'),
(167, 'N/A', 'BLANCO', '', 'VIDRIO', '3', 'Plato pando 27 cm', 14, 'CDA-CARTAGENA', '', 31059, 434826, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 224, 'Coord. Logistico'),
(168, 'N/A', 'BLANCO', '', 'VIDRIO', '3', 'Plato pando 31 cm', 10, 'CDA-CARTAGENA', '', 48500, 485000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 224, 'Coord. Logistico'),
(169, 'N/A', 'BLANCO', '', 'VIDRIO', '3', 'Vaso av liso lexington', 9, 'CDA-CARTAGENA', '', 4622, 41598, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 246, 'Coord. Logistico'),
(170, 'N/A', 'BLANCO', '', 'VIDRIO', '3', 'Vaso av liso herradura', 3, 'CDA-CARTAGENA', '', 2689, 8067, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 246, 'Coord. Logistico'),
(173, 'N/A', 'TRANSPARENTE', '', 'VIDRIO', '3', 'Vaso Largo cervecero', 5, 'CDA-CARTAGENA', 'Bueno', 5000, 25000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 247, 'Coord. Logistico'),
(174, 'N/A', 'TRANSPARENTE', '', 'VIDRIO', '3', 'Plato Hondo 18.7 cm', 9, 'CDA-CARTAGENA', 'Bueno', 25000, 225000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 224, 'Coord. Logistico'),
(175, 'N/A', 'BLANCO', '', 'PVC', '3', 'barra de bar', 1, 'CDA-CARTAGENA', 'regular', 1, 1, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 158, 'Coord. Logistico'),
(176, 'N/A', 'BLANCO', '', 'MADEFLEX', 'CDA-CARTAGENA', 'mueble para cristaleria y bebidas', 1, 'CDA-CARTAGENA', 'regular', 300000, 300000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 34, 'Coord. Logistico'),
(177, 'N/A', 'BLANCO', '', 'MDF', '3', 'TABLERO ACRILICO', 1, 'CDA-CARTAGENA', 'Bueno', 180000, 180000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 45, 'Coord. Logistico'),
(178, 'N/A', 'BLANCO', 'YORK', 'METAL Y PLASTICO', '3', 'AIRE ACONDICIONADO YHFE24ZJMXAORX', 2, 'CDA-CARTAGENA', 'Bueno', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 148, 'Coord. Logistico'),
(180, 'N/A', 'NEGRO', '', 'METAL', '3', 'UPC', 1, 'CDA-CARTAGENA', 'BUENO', 1500000, 1500000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 245, 'Coord. Logistico'),
(183, 'N/A', 'NEGRO', '', 'METAL', '3', 'CPU', 18, 'CDA-CARTAGENA', 'regular', 280000, 5040000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 178, 'Coord. Logistico'),
(184, 'N/A', 'AZUL', '', 'PLASTICO', '3', 'SILLAS PLASTICAS', 28, 'CDA-CARTAGENA', 'regular', 37000, 1036000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 51, 'Coord. Logistico'),
(185, 'N/A', 'ARENA', '', 'MDF', 'CDA-CARTAGENA', 'MESAS DE MADERA', 23, 'CDA-CARTAGENA', 'MALO', 100000, 2300000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 31, 'Coord. Logistico'),
(187, 'N/A', 'NEGROS', '', 'PLASTICOS CON TELA', '3', 'TECLADOS', 21, 'CDA-CARTAGENA', 'Bueno', 17000, 357000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 242, 'Coord. Logistico'),
(188, 'N/A', 'NEGROS', '', 'PLASTICO', 'CDA-CARTAGENA', 'MOUSE', 20, 'CDA-CARTAGENA', 'Bueno', 17000, 340000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 213, 'Coord. Logistico'),
(189, 'N/A', 'BLANCO', '', 'METAL', '3', 'Silver plancha a vapor manual completa', 2, 'CDA-CARTAGENA', '', 130000, 260000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 136, 'Coord. Logistico'),
(190, 'N/A', 'BEIGS', 'Siruba', 'METAL', '3', 'Siruba recubridora industrial lubricación aromatica motor', 1, 'CDA-CARTAGENA', '', 1400000, 1400000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 135, 'Coord. Logistico'),
(191, 'N/A', 'ARENA', 'Siruba', 'METAL', '3', 'Siruba maquina encauchadora 4 agujas', 1, 'CDA-CARTAGENA', '', 1400000, 1400000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 135, 'Coord. Logistico'),
(192, 'N/A', 'ARENA', 'Siruba', 'METAL', '3', 'Sirubia maquina plana costura recta lubricación automatica', 15, 'CDA-CARTAGENA', '', 1400000, 21000000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 135, 'Coord. Logistico'),
(193, 'N/A', 'ARENA', '', 'METAL', '3', 'Yamata cortadora 8\" vertical', 1, 'CDA-CARTAGENA', '', 950000, 950000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 96, 'Coord. Logistico'),
(194, 'N/A', 'ARENA', '', 'METAL', 'CDA-CARTAGENA', 'Mesa de corte 12 x 180 patas metalicas', 1, 'CDA-CARTAGENA', 'REGULAR', 400000, 400000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 31, 'Coord. Logistico'),
(195, 'N/A', 'BLANCA MORADA', '', 'METAL', '3', 'Plancha marca oster', 1, 'CDA-CARTAGENA', 'REGULAR', 75000, 75000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 136, 'Coord. Logistico'),
(198, 'N/A', 'MADERA', '', 'MADERA', '3', 'Silla de recibo con brazo tapizadas en cordoban', 1, 'CDA-CARTAGENA', 'Bueno', 145000, 145000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 41, 'Coord. Logistico'),
(200, 'N/A', 'BLANCO', '', 'ACRILICO METAL', '3', 'Tablero acrilico de 2,40 x 1,20', 1, 'CDA-CARTAGENA', 'BUENO', 220000, 220000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 45, 'Coord. Logistico'),
(202, 'N/A', 'BLANCO', '', 'MADERA', '3', 'Reglas de modisteria', 2, 'CDA-CARTAGENA', 'BUENO', 40000, 80000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 232, 'Coord. Logistico'),
(203, 'N/A', 'BLANCO', '', 'METAL', 'CDA-CARTAGENA', 'Mesas de aplanchar', 2, 'CDA-CARTAGENA', 'BUENO', 60000, 120000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 31, 'Coord. Logistico'),
(208, 'N/A', 'GRIS', 'INCOLME', 'METAL', '3', 'Tijeras metalicas-INCOLME ref 150m', 9, 'CDA-CARTAGENA', 'BUENO', 15000, 135000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 244, 'Coord. Logistico'),
(209, 'N/A', 'BLANCO', 'INNOVAIR', 'METAL', '3', 'Aire acondicionado', 1, 'CDA-CARTAGENA', 'BUENO', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 148, 'Coord. Logistico'),
(211, 'N/A', 'BLANCO', '', 'METAL', '3', 'Cortador circular', 1, 'CDA-CARTAGENA', 'BUENO', 300000, 300000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 181, 'Coord. Logistico'),
(212, 'N/A', 'BLANCO', 'SEW KING 75', '', '3', 'SEW KING 757 FILT IND 5 HILOS', 1, 'CDA-CARTAGENA', 'BUENO', 1800000, 1800000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 236, 'Coord. Logistico'),
(213, 'N/A', 'BLANCO', 'SEW KING', '', '3', 'SEW KING PLANA', 1, 'CDA-CARTAGENA', 'BUENO', 1300000, 1300000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 236, 'Coord. Logistico'),
(214, 'N/A', 'TRANSPARENTE', '', 'METAL', '3', 'pinzas crobrar maquina fileteadora', 1, 'CDA-CARTAGENA', 'BUENO', 35000, 35000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 222, 'Coord. Logistico'),
(216, 'N/A', 'ROJOS', '', 'MADERA', '3', 'brocha pequeña', 2, 'CDA-CARTAGENA', 'BUENO', 20, 40, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 164, 'Coord. Logistico'),
(217, 'N/A', 'BLANCO', '', 'METAL', '3', 'cajas de bobinas', 8, 'CDA-CARTAGENA', 'BUENO', 15, 120, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 165, 'Coord. Logistico'),
(218, 'N/A', 'METAL', 'incolma', 'METAL', '3', 'tijera de mango plastico marca incolma', 2, 'CDA-CARTAGENA', 'BUENO', 7000, 14000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 244, 'Coord. Logistico'),
(221, 'N/A', 'TRANSPARENTE', '', 'METAL', '3', 'paquete herramientas mtto maquinas', 1, 'CDA-CARTAGENA', 'BUENO', 50000, 50000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 218, 'Coord. Logistico'),
(227, 'N/A', 'MADERA', '', 'MADERA', 'CDA-CARTAGENA', 'mesa auxiliar de madera', 1, 'CDA-CARTAGENA', 'BUENO', 539000, 539000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 31, 'Coord. Logistico'),
(228, 'N/A', 'MADERA', '', 'MADERA Y METAL', '3', 'banquillo de madera', 1, 'CDA-CARTAGENA', 'BUENO', 178, 178, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 156, 'Coord. Logistico'),
(231, 'N/A', 'MADERA', 'MADERA', '', '3', 'par de moldes en madera para zapatos', 17, 'CDA-CARTAGENA', 'BUENO', 98000, 1666000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 219, 'Coord. Logistico'),
(236, 'N/A', 'PLATA ROJO', '', 'METAL', '3', 'BATIDORA INDUSTRIAL', 1, 'CDA-CARTAGENA', 'REGULAR', 2, 2, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 160, 'Coord. Logistico'),
(238, 'N/A', 'PLATA', '', 'ACERO', 'CDA-CARTAGENA', 'MESON PARA ESTUDIANTES DE COCINA', 1, 'CDA-CARTAGENA', 'Bueno', 700000, 700000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 209, 'Coord. Logistico'),
(239, 'N/A', 'PLATA', '', 'ACERO', 'CDA-CARTAGENA', 'MESON PARA ESTUDIANTES DE COCINA', 1, 'CDA-CARTAGENA', 'Bueno', 700000, 700000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 209, 'Coord. Logistico'),
(240, 'N/A', 'PLATA', '', 'ACERO', 'CDA-CARTAGENA', 'MESON PARA LAVAR PLATO CON MUEBLE', 1, 'CDA-CARTAGENA', 'Bueno', 1200000, 1200000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 209, 'Coord. Logistico'),
(241, 'N/A', 'GRIS', '', 'PLASTICO', 'CDA-CARTAGENA', 'MUEBLE PARA ALMACENAMIENTO', 1, 'CDA-CARTAGENA', 'Bueno', 350000, 350000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 101, 'Coord. Logistico'),
(242, 'N/A', 'PLATA', '', 'ACERO', 'CDA-CARTAGENA', 'MOTOR EXTRACTOR', 1, 'CDA-CARTAGENA', 'Bueno', 200000, 200000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 198, 'Coord. Logistico'),
(243, 'N/A', 'PLATA', '', 'ACERO', 'CDA-CARTAGENA', 'MOLINO PARA CARNE', 1, 'CDA-CARTAGENA', 'Bueno', 250000, 250000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 212, 'Coord. Logistico'),
(244, 'N/A', 'PLATA', '', 'ACERO', '3', 'SAMOVARES', 1, 'CDA-CARTAGENA', 'Bueno', 165000, 165000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 186, 'Coord. Logistico'),
(245, 'N/A', 'BLANCO', '', 'HIERRO', '3', 'ABANICO DE TECHO', 2, 'CDA-CARTAGENA', 'Bueno', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 143, 'Coord. Logistico'),
(248, 'N/A', 'NEGRO', '', 'ALUMINIO', '3', 'CALDERO', 3, 'CDA-CARTAGENA', 'REGULAR', 20, 60, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 167, 'Coord. Logistico'),
(249, 'N/A', 'NERGO', '', 'ALUMINIO', '3', 'CALDERO', 1, 'CDA-CARTAGENA', 'REGULAR', 20, 20, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 167, 'Coord. Logistico'),
(250, 'N/A', 'ROJO', '', 'ACERO', '3', 'BATIDOR MANUAL', 1, 'CDA-CARTAGENA', 'BUENO', 10, 10, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 159, 'Coord. Logistico'),
(251, 'N/A', 'PLATA', '', 'PLASTICO', '3', 'RODILLO PLASTICO', 1, 'CDA-CARTAGENA', 'REGULAR', 10000, 10000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 233, 'Coord. Logistico'),
(252, 'N/A', 'TRANSPARANTE', '', 'PLASTICO', '3', 'VASO DE LICUADORA', 1, 'CDA-CARTAGENA', 'REGULAR', 30000, 30000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 246, 'Coord. Logistico'),
(254, 'N/A', 'PLATA', '', 'ALUMINIO', 'CDA-CARTAGENA', 'OLLA APRESION', 1, 'CDA-CARTAGENA', 'BUENO', 80000, 80000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 215, 'Coord. Logistico'),
(255, 'N/A', 'ROJA', '', 'METAL', '3', 'BASCULA GRANDE', 1, 'CDA-CARTAGENA', 'BUENO', 150, 150, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 157, 'Coord. Logistico'),
(256, 'N/A', 'BLANCO', '', 'PLASTICO METAL', '3', 'BASCULA PEQUEÑA', 1, 'CDA-CARTAGENA', 'BUENO', 25, 25, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 157, 'Coord. Logistico'),
(257, 'N/A', 'GRIS', '', 'ALUMINIO', 'CDA-CARTAGENA', 'OLLAS MEDIANAS', 1, 'CDA-CARTAGENA', 'REGULAR', 15000, 15000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 215, 'Coord. Logistico'),
(259, 'N/A', 'GRIS', '', 'ACERO', '3', 'CUCHILLO PANADERO CON MANGO NEGRO', 1, 'CDA-CARTAGENA', 'BUENO', 20000, 20000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 185, 'Coord. Logistico'),
(260, 'N/A', 'ROJO', '', 'PLASTICO', 'CDA-CARTAGENA', 'MEDIDOR', 1, 'CDA-CARTAGENA', 'BUENO', 5000, 5000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 208, 'Coord. Logistico'),
(261, 'N/A', 'ROJA', '', 'PLASTICA', '3', 'BANDEJA ROJAS', 2, 'CDA-CARTAGENA', 'REGULAR', 8, 16, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 155, 'Coord. Logistico'),
(263, 'N/A', 'CREMA', '', 'PLASTICAS', '3', 'BANDEJAS MEDIANAS', 1, 'CDA-CARTAGENA', 'BUENO', 9, 9, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 155, 'Coord. Logistico'),
(264, 'N/A', 'AZUL', '', 'PLASTICAS', '3', 'BANDEJAS PEQUEÑAS', 2, 'CDA-CARTAGENA', 'BUENO', 5, 10, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 155, 'Coord. Logistico'),
(265, 'N/A', 'SURTIDAS', '', 'PLASTICAS', '3', 'SET DE CUCHARAS MEDIDORAS PEQUEÑAS', 2, 'CDA-CARTAGENA', 'BUENO', 5000, 10000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 184, 'Coord. Logistico'),
(267, 'N/A', 'TRANSPARENTE', '', 'VIDRIO', '3', 'TAPAS DE VIDRIO TEMPRALDO', 15, 'CDA-CARTAGENA', 'BUENAS', 8000, 120000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 240, 'Coord. Logistico'),
(268, 'N/A', 'GRIS CON NEGRO', '', 'PLASTICA', '3', 'CUCHARA PLASTICA DE ARROZ', 1, 'CDA-CARTAGENA', 'BUENAS', 8000, 8000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 184, 'Coord. Logistico'),
(269, 'N/A', 'BLANCO', '', 'ACRICLICOS', '3', 'PLATO CUADRADO GRANDES', 5, 'CDA-CARTAGENA', 'REGULAR', 7000, 35000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 224, 'Coord. Logistico'),
(270, 'N/A', 'NEGRO', '', 'HIERRO', '3', 'SARTENES LINEA DOMESTICA', 1, 'CDA-CARTAGENA', 'MALO', 15000, 15000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 235, 'Coord. Logistico'),
(271, 'N/A', 'NEGRO', '', 'HIERRO', '3', 'SARTENES LINEA PROFESIONAL', 5, 'CDA-CARTAGENA', 'MALO', 20000, 100000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 235, 'Coord. Logistico'),
(272, 'N/A', 'NEGRO', '', 'HIERRO', '3', 'SARTEN WOK', 1, 'CDA-CARTAGENA', 'BUENO', 40000, 40000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 235, 'Coord. Logistico'),
(273, 'N/A', 'NEGRO', '', 'CRISTAL', '3', 'POCILLOS NEGROS', 1, 'CDA-CARTAGENA', 'REGULAR', 8000, 8000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 226, 'Coord. Logistico'),
(274, 'N/A', 'NEGRO', '', 'CRISTAL', '3', 'PLATOS NEGROS GRANDES', 8, 'CDA-CARTAGENA', 'REGULAR', 15000, 120000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 224, 'Coord. Logistico'),
(275, 'N/A', 'NEGRO', '', 'CRISTAL', '3', 'PLATOS MEDIANOS NEGROS', 4, 'CDA-CARTAGENA', 'REGULAR', 12000, 48000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 224, 'Coord. Logistico'),
(276, 'N/A', 'BLANCO', '', 'CRISTAL', '3', 'PLATO PEQUEÑO BLANCO', 20, 'CDA-CARTAGENA', 'BUENO', 5000, 100000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 224, 'Coord. Logistico'),
(277, 'N/A', 'SURTIDAS', '', 'PLASTICO', '3', 'TASAS', 15, 'CDA-CARTAGENA', 'REGULAR', 4000, 60000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 241, 'Coord. Logistico'),
(278, 'N/A', 'BLANCO', '', 'METAL', '3', 'BOTIQUIN', 1, 'CDA-CARTAGENA', 'BUENO', 30, 30, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 162, 'Coord. Logistico'),
(282, 'N/A', 'GRIS', '', 'ACERO', '3', 'ABRE LATA', 1, 'CDA-CARTAGENA', 'BUENO', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 145, 'Coord. Logistico'),
(283, 'N/A', 'GRIS', '', 'ACERO', '3', 'CUCHARA ESPUMADORA PEQUEÑA', 2, 'CDA-CARTAGENA', 'BUENAS', 8000, 16000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 184, 'Coord. Logistico'),
(284, 'N/A', 'GRIS', '', 'ALUMINIO', 'CDA-CARTAGENA', 'OLLAS GRANDES', 2, 'CDA-CARTAGENA', 'MALO', 10000, 20000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 215, 'Coord. Logistico'),
(285, 'N/A', 'GRIS', '', 'ALUMINIO', 'CDA-CARTAGENA', 'OLLAS PEQUEÑAS', 5, 'CDA-CARTAGENA', 'REGULAR', 10000, 50000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 215, 'Coord. Logistico'),
(286, 'N/A', 'GRIS', '', 'ALUMINIO', '3', 'PINZA GRANDE', 1, 'CDA-CARTAGENA', 'BUENA', 12000, 12000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 222, 'Coord. Logistico'),
(287, 'N/A', 'GRIS', '', 'ALUMINIO', '3', 'PINZAS PARA ENSALADAS', 3, 'CDA-CARTAGENA', 'BUENAS', 8000, 24000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 222, 'Coord. Logistico'),
(288, 'N/A', 'GRIS', '', 'ALUMINIO', '3', 'PINZAS HIELERAS', 2, 'CDA-CARTAGENA', 'BUENAS', 3000, 6000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 222, 'Coord. Logistico'),
(289, 'N/A', 'BIEGS', '', 'CERAMICA', '3', 'PLATOS MEDIANOS', 36, 'CDA-CARTAGENA', 'BUENOS', 8000, 288000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 224, 'Coord. Logistico'),
(290, 'N/A', 'ROJA', '', 'PLASTICO', '3', 'PONCHERA ROJA', 1, 'CDA-CARTAGENA', 'MALA', 7000, 7000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 227, 'Coord. Logistico'),
(291, 'N/A', 'PLATA', '', 'METAL', '3', 'RALLADORES METALICOS', 3, 'CDA-CARTAGENA', 'REGULAR', 7000, 21000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 230, 'Coord. Logistico'),
(292, 'N/A', 'PLATA', '', 'METAL', '3', 'SACA CORCHO', 1, 'CDA-CARTAGENA', 'BUENO', 8000, 8000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 186, 'Coord. Logistico'),
(293, 'N/A', 'BLANCO', '', 'PLASTICO', '3', 'TABLA PARA PICAR', 4, 'CDA-CARTAGENA', 'BUENO', 9000, 36000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 238, 'Coord. Logistico'),
(294, 'N/A', 'PLATA', '', 'METAL', '3', 'CUCHARA PARA PASTAS', 1, 'CDA-CARTAGENA', 'BUENO', 8000, 8000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 184, 'Coord. Logistico'),
(295, 'N/A', 'PLATA', '', 'METAL', '3', 'CUCHARAS SOPERAS', 5, 'CDA-CARTAGENA', 'BUENO', 2000, 10000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 184, 'Coord. Logistico'),
(300, 'N/A', 'GRIS', '', 'ACERO', '3', 'CUCHARON DE ACERO', 3, 'CDA-CARTAGENA', 'BUENO', 10000, 30000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 184, 'Coord. Logistico'),
(301, 'N/A', 'SURTIDAS', '', 'PLASTICO', '3', 'SET DE CUCHARAS MEDIDORAS RUBBER', 1, 'CDA-CARTAGENA', 'BUENO', 9000, 9000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 184, 'Coord. Logistico'),
(302, 'N/A', 'PLATA', 'IKOS', 'METAL', '3', 'ABRE LATA REFORZADO IKOS', 1, 'CDA-CARTAGENA', 'BUENO', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 146, 'Coord. Logistico'),
(303, 'N/A', 'PLATA', '', 'ALUMINIO', 'CDA-CARTAGENA', 'PAILA EN ALUMINIO', 2, 'CDA-CARTAGENA', 'REGULAR', 20000, 40000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 216, 'Coord. Logistico'),
(305, 'N/A', 'BLANCO', '', 'ACRILICO METAL', '3', 'TABLERO', 1, 'CDA-CARTAGENA', 'BUENO', 150000, 150000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 45, 'Coord. Logistico'),
(306, 'N/A', 'GRIS', '', 'METAL', '3', 'PELA PAPAS', 1, 'CDA-CARTAGENA', 'REGULAR', 5000, 5000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 220, 'Coord. Logistico'),
(307, 'N/A', 'NEGRO', 'TERMO-CAFÉ', 'PLASTICO', '3', 'BOLSO MANOS LIBRES', 1, 'CDA-CARTAGENA', 'regular', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 151, 'Coord. Logistico'),
(308, 'N/A', 'VERDE', '', 'METAL', '3', 'CORTADOR DE PIZZA VERDE', 2, 'CDA-CARTAGENA', 'REGULAR', 4000, 8000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 181, 'Coord. Logistico'),
(309, 'N/A', 'BLANCO', '', 'PLASTICO', '3', 'PORTA ESCOBA', 1, 'CDA-CARTAGENA', 'BUENO', 5000, 5000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 228, 'Coord. Logistico'),
(311, 'N/A', 'AZUL', '', 'PLASTIZAS', '3', 'SILLAS RIMAX', 16, 'CDA-CARTAGENA', 'BUENO', 21000, 336000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 136, 'Coord. Logistico');
INSERT INTO `bienes` (`id_bien`, `seriale`, `color`, `marca`, `material`, `sede`, `nombre`, `cantidad`, `ubicacion`, `estado`, `valor`, `valor_total`, `id_sede`, `fecha_registro`, `responsable`, `cedula`, `observaciones`, `id_caracteristicas`, `cargo`) VALUES
(312, 'N/A', 'BLANCA', '', 'METAL PLASTICO', 'CDA-CARTAGENA', 'NEVERA VERTICAL ENFRIADORA', 1, 'CDA-CARTAGENA', 'BUENO', 1500000, 1500000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 35, 'Coord. Logistico'),
(313, 'N/A', 'NEGRO', '', 'HIERRO', '3', 'WOK 32 CM PROFESIONAL IMUSA', 2, 'CDA-CARTAGENA', 'BUENO', 90756, 181512, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 99, 'Coord. Logistico'),
(314, 'N/A', 'NEGRA', '', 'CERAMICA', '3', 'TAZA CONSOME 300 CC', 12, 'CDA-CARTAGENA', 'BUENO', 19545, 234540, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 241, 'Coord. Logistico'),
(315, 'N/A', 'GRIS', '', 'ACERO', '3', 'CUCHARA SOPA', 24, 'CDA-CARTAGENA', 'BUENO', 3277, 78648, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 184, 'Coord. Logistico'),
(316, 'N/A', 'GRIS', '', 'ACERO', '3', 'CUCHARA DULCE', 24, 'CDA-CARTAGENA', 'BUENO', 2689, 64536, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 184, 'Coord. Logistico'),
(317, 'N/A', 'GRIS', '', 'METAL', '3', 'PINZA 14 CLASICA', 4, 'CDA-CARTAGENA', 'BUENO', 11429, 45716, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 222, 'Coord. Logistico'),
(318, 'N/A', '', '', 'ACERO', '3', 'BOWL NOVA 18 CM', 1, 'CDA-CARTAGENA', 'BUENO', 8, 8, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 163, 'Coord. Logistico'),
(319, 'N/A', '', '', 'ACERO', '3', 'BOWL NOVA 32 CM', 1, 'CDA-CARTAGENA', 'BUENO', 26, 26, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 163, 'Coord. Logistico'),
(320, 'N/A', '', '', 'ACERO', '3', 'BOWL NOVA 26 CM', 1, 'CDA-CARTAGENA', 'BUENO', 17, 17, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 163, 'Coord. Logistico'),
(321, 'N/A', '', '', 'ACERO', '3', 'BOWL NOVA 22CM', 1, 'CDA-CARTAGENA', 'BUENO', 12, 12, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 163, 'Coord. Logistico'),
(322, 'N/A', 'AZUL', '', 'PLASTICO', '3', 'TABLA PARA PICAR 30X45 AZUL', 1, 'CDA-CARTAGENA', 'BUENO', 87647, 87647, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 238, 'Coord. Logistico'),
(323, 'N/A', 'BLANCA', '', 'PLASTICO', '3', 'TABLA PARA PICAR 45X30X1.3 BLANCA', 1, 'CDA-CARTAGENA', 'BUENO', 87647, 87647, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 238, 'Coord. Logistico'),
(325, 'N/A', 'PLATA', '', 'ALUMINIO', 'CDA-CARTAGENA', 'OLLA PRESION MAGNA 15L', 1, 'CDA-CARTAGENA', 'BUENO', 399160, 399160, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 215, 'Coord. Logistico'),
(326, 'N/A', 'GRIS', '', 'METAL', '3', 'CUCHARA INDUSTRIAL', 4, 'CDA-CARTAGENA', 'BUENO', 18319, 73276, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 184, 'Coord. Logistico'),
(327, 'N/A', 'NEGRO', 'IMUSA', 'HIERRO', '3', 'SARTEN 30CM PROFESIONAL IMUSA', 2, 'CDA-CARTAGENA', 'BUENO', 97479, 194958, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 235, 'Coord. Logistico'),
(330, 'N/A', 'AZUL', '', 'METAL', '3', 'Rallador grande', 3, 'CDA-CARTAGENA', 'BUENO', 8000, 24000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 230, 'Coord. Logistico'),
(331, 'N/A', 'BLANCO', '', 'METAL', '3', 'Rallador pequeño', 3, 'CDA-CARTAGENA', 'BUENO', 5000, 15000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 230, 'Coord. Logistico'),
(332, 'N/A', 'NEGRO', '', 'HIERRO', '3', 'Sarten 30 Cm', 1, 'CDA-CARTAGENA', 'REGULAR', 60000, 60000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 234, 'Coord. Logistico'),
(333, 'N/A', 'SURTIDAS', '', 'PLASTICOS', '3', 'Cuchara medidora x 5 unidades', 1, 'CDA-CARTAGENA', 'BUENO', 7000, 7000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 184, 'Coord. Logistico'),
(334, 'N/A', 'BLANCA', 'PLASTICOS', '', '3', 'Palas medidora juego x 2 blanca', 2, 'CDA-CARTAGENA', 'BUENO', 7000, 14000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 217, 'Coord. Logistico'),
(335, 'N/A', 'PLATA', '', 'ALUMINO', 'CDA-CARTAGENA', 'Moldes para pudin x 25 unidades', 2, 'CDA-CARTAGENA', 'BUENO', 30000, 60000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 211, 'Coord. Logistico'),
(337, 'N/A', 'BLANCO', '', 'PLASTICOS', '3', 'Rodillo plastico grande', 1, 'CDA-CARTAGENA', 'BUENO', 20000, 20000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 233, 'Coord. Logistico'),
(338, 'N/A', 'BLANCO', '', 'PLASTICOS', '3', 'Rodillos plasticos pequeños', 3, 'CDA-CARTAGENA', 'BUENO', 12000, 36000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 233, 'Coord. Logistico'),
(339, 'N/A', 'GRIS', '', 'ACERO', '3', 'Cortador de galleta plastico', 75, 'CDA-CARTAGENA', 'BUENO', 2000, 150000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 181, 'Coord. Logistico'),
(340, 'N/A', 'GRIS', '', 'ACERO', '3', 'Cortador de galleta mediano', 32, 'CDA-CARTAGENA', 'BUENO', 2000, 64000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 181, 'Coord. Logistico'),
(341, 'N/A', 'ROJO', '', 'HIERRO', '3', 'Peso de mesa', 1, 'CDA-CARTAGENA', 'BUENO', 100000, 100000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 157, 'Coord. Logistico'),
(344, 'N/A', 'PLATA', '', 'ALUMINIO', 'CDA-CARTAGENA', 'Molde para pie desmoldable', 1, 'CDA-CARTAGENA', 'BUENO', 10000, 10000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 211, 'Coord. Logistico'),
(345, 'N/A', 'PLATA', '', 'ALUMINIO', 'CDA-CARTAGENA', 'Molde para pudin desmoldable 1 libra', 1, 'CDA-CARTAGENA', 'BUENO', 15000, 15000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 211, 'Coord. Logistico'),
(346, 'N/A', 'GRIS', '', 'ACERO', '3', 'ARTESA ACERO PEQUEÑA', 1, 'CDA-CARTAGENA', 'BUENO', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 152, 'Coord. Logistico'),
(348, 'N/A', 'AZUL', '', 'PLASTICAS', '3', 'Sillas plasticas', 16, 'CDA-CARTAGENA', 'BUENO', 37000, 592000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 2, 'Coord. Logistico'),
(350, 'N/A', 'GRIS PLOMO', '', 'TEFLON', 'CDA-CARTAGENA', 'Moldes rectangular autiaderente', 2, 'CDA-CARTAGENA', 'BUENO', 12000, 24000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 211, 'Coord. Logistico'),
(351, 'N/A', 'AZUL', '', 'PLASTICO', '3', 'Tasa Plastica mediana azules', 1, 'CDA-CARTAGENA', 'BUENO', 7000, 7000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 241, 'Coord. Logistico'),
(352, 'N/A', 'ROJA', '', 'PLASTICO', '3', 'Tasa plastica grande roja', 1, 'CDA-CARTAGENA', 'BUENO', 8000, 8000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 241, 'Coord. Logistico'),
(353, 'N/A', 'ROJO', 'IMUSA', 'ALUMINIO', '3', 'CUCHARON DE ARROZ', 2, 'CDA-CARTAGENA', 'BUENO', 5000, 10000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 186, 'Coord. Logistico'),
(356, 'N/A', 'BLANCA', '', 'PLASTICO', '3', 'TABL P/CORTAR ARO BCA 50X30X1,4CM', 1, 'CDA-CARTAGENA', 'BUENO', 24900, 24900, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 238, 'Coord. Logistico'),
(357, 'N/A', 'GRIS', 'ACCESO', 'ALUMINIO', '3', 'PAILA EN ALUMINIO NORTH 32 CM', 1, 'CDA-CARTAGENA', 'BUENO', 40000, 40000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 216, 'Coord. Logistico'),
(358, 'N/A', 'BLANCO', 'TRAMONTINA', 'METAL', '3', 'CUCHILLO JAMON 10\"PROFI TRAMONTINA', 1, 'CDA-CARTAGENA', 'BUENO', 23900, 23900, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 185, 'Coord. Logistico'),
(360, 'N/A', 'GRIS', '', 'METAL', '3', 'ABRELATAS REFORZADO ILKO', 1, 'CDA-CARTAGENA', 'BUENO', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 146, 'Coord. Logistico'),
(362, 'N/A', 'BLANCA', 'ELECTROLUX', 'METAL', '3', 'VITRINA REFRIGE ELECTROLUX 318L', 1, 'CDA-CARTAGENA', 'BUENO', 1383919, 1383919, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 247, 'Coord. Logistico'),
(363, 'N/A', 'BLANCA', 'OSTER', 'PLASTICO', '3', 'BATIDORA INMERSION OSTER', 1, 'CDA-CARTAGENA', 'BUENO', 99, 99, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 160, 'Coord. Logistico'),
(367, 'N/A', 'VERDE', '', 'ACERO', '3', 'CORTADOR PIZZA verde y blanco', 3, 'CDA-CARTAGENA', 'BUENO', 6900, 20700, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 181, 'Coord. Logistico'),
(370, 'N/A', 'GRIS', '', 'ALUMINIO', 'CDA-CARTAGENA', 'MOLDES EXAGONALES PARA PUDIN', 5, 'CDA-CARTAGENA', 'BUENO', 14000, 70000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 211, 'Coord. Logistico'),
(371, 'N/A', 'GRIS', '', 'ALUMINIO', 'CDA-CARTAGENA', 'MOLDES REDONDOS PARA PUDIN', 3, 'CDA-CARTAGENA', 'BUENO', 14000, 42000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 211, 'Coord. Logistico'),
(373, 'N/A', 'AZUL', '', 'ALUMINIO', '3', 'CUARTO DE CRECIMINETO', 1, 'CDA-CARTAGENA', 'BUENO', 3000000, 3000000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 183, 'Coord. Logistico'),
(380, 'N/A', 'GRIS', '', 'ACERO', 'CDA-CARTAGENA', 'MESON DE TRABAJO', 1, 'CDA-CARTAGENA', 'BUENO', 700000, 700000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 209, 'Coord. Logistico'),
(381, 'N/A', 'ROJA', '', 'HIERRO', '3', 'PICADORA DE 36 PUESTOS', 1, 'CDA-CARTAGENA', 'BUENO', 1000000, 1000000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 221, 'Coord. Logistico'),
(382, 'N/A', 'GRIS', '', 'ACERO', 'CDA-CARTAGENA', 'MESA PARA LAVAR PLATO', 1, 'CDA-CARTAGENA', 'BUENO', 800000, 800000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 31, 'Coord. Logistico'),
(383, 'N/A', 'GRIS', '', 'ALUMINIO', 'CDA-CARTAGENA', 'MOLDE RECTANGULARES', 2, 'CDA-CARTAGENA', 'BUENO', 12000, 24000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 211, 'Coord. Logistico'),
(384, 'N/A', 'GRIS', '', 'ALUMINIO', 'CDA-CARTAGENA', 'MOLDE CUADRADOS', 4, 'CDA-CARTAGENA', 'BUENO', 12000, 48000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 211, 'Coord. Logistico'),
(385, 'N/A', 'GRIS', '', 'ACERO', '3', 'BOQUILLAS', 7, 'CDA-CARTAGENA', 'BUENO', 5, 35, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 161, 'Coord. Logistico'),
(386, 'N/A', 'BLANCOS', 'KDK', 'HIERRO', '3', 'ABANICO DE TECHO', 2, 'CDA-CARTAGENA', 'BUENO', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 143, 'Coord. Logistico'),
(387, 'N/A', 'GRIS', '', 'ACERO', '3', 'PINZA METALICA PARA HIELO', 2, 'CDA-CARTAGENA', 'BUENO', 3000, 6000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 222, 'Coord. Logistico'),
(388, 'N/A', 'GRIS', '', 'ACERO', '3', 'BATIDORA INDUSTRIAL', 1, 'CDA-CARTAGENA', 'BUENO', 500, 500, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 160, 'Coord. Logistico'),
(389, 'N/A', 'GRIS', '', 'ACERO', '3', 'ARTESA', 2, 'CDA-CARTAGENA', 'BUENO', 0, 0, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 152, 'Coord. Logistico'),
(390, 'N/A', 'GRIS', '', 'ALUMINIO', 'CDA-CARTAGENA', 'MOLDE CORAZON', 3, 'CDA-CARTAGENA', 'BUENO', 10000, 30000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 211, 'Coord. Logistico'),
(391, 'N/A', 'GRIS', '', 'ALUMINIO', 'CDA-CARTAGENA', 'MOLDE REDONDO GRANDE', 2, 'CDA-CARTAGENA', 'BUENO', 15000, 30000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 211, 'Coord. Logistico'),
(396, 'N/A', 'BLANCO', '', 'PLASTICO', '3', 'SOPORTE PARA ELEMENTOS DE ASEO', 1, 'CDA-CARTAGENA', 'BUENO', 5000, 5000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 237, 'Coord. Logistico'),
(397, 'N/A', 'BLANCO', '', 'MDF', '3', 'TABLERO EN ACRILICO', 1, 'CDA-CARTAGENA', 'BUENO', 68000, 68000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 45, 'Coord. Logistico'),
(398, 'N/A', 'AMARILLO', '', 'PLASTICAS', '3', 'TAZA PLASTICA AMARILLA', 1, 'CDA-CARTAGENA', 'BUENO', 9000, 9000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 241, 'Coord. Logistico'),
(399, 'N/A', 'VERDE', '', 'PLASTICAS', '3', 'TAZA PLASTICA VERDE', 1, 'CDA-CARTAGENA', 'BUENO', 15000, 15000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 241, 'Coord. Logistico'),
(404, 'N/A', 'GRIS', '', 'ALIMINIO', '3', 'CUCHARA HELADERA', 3, 'CDA-CARTAGENA', 'BUENO', 10000, 30000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 184, 'Coord. Logistico'),
(405, 'N/A', 'BLANCO', '', 'PLASTICOS', '3', 'RODILLOS MEDIANOS', 2, 'CDA-CARTAGENA', 'BUENO', 21000, 42000, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 233, 'Coord. Logistico'),
(406, 'N/A', 'GRIS', '', 'METAL', '3', 'BATIDOR MANUAL', 4, 'CDA-CARTAGENA', 'BUENO', 8, 32, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 159, 'Coord. Logistico'),
(407, 'N/A', 'GRIS', '', 'ACERO', 'CDA-CARTAGENA', 'MESON PARA TRABAJO EN ACERO INOX', 1, 'CDA-CARTAGENA', 'BUENO', 250000, 250000, 3, '2024-02-28', 'Gina Torres Martinez', 45523968, '', 209, 'Coord. Logistico'),
(429, 'N/A', 'PLATA', '', 'METAL', '3', 'CALDERO GRANDE', 1, 'CDA-CARTAGENA', 'BUENO', 60, 60, 3, '0000-00-00', 'Gina Torres Martinez', 45523968, '', 167, 'Coord. Logistico'),
(430, '0000UK300', 'Blanco', 'SAMURAI', 'Plástico', '2', 'PUEBA 2', 1, 'PELUQUERIA ', 'DE BAJA', 2000, 2000, 2, '2024-08-13', 'SONIA ROCIO ROJAS SUAREZ', 1014189421, '', 1, 'OFICIAL DE PROGRAMA - INCLUSION PRODUCTIVA'),
(431, '', 'Marrón', 'GENERICA', 'Madera', '7', 'PERCHERO 7 PUESTOS DE MADERA COLOR WENGUE ', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 150000, 150000, 7, '2024-08-28', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 248, 'DIRECTOR CONECTA '),
(432, '', 'No Aplica', 'HP', 'No Aplica', '7', 'PORTATIL HP PROBOOK 455G1', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 600000, 600000, 7, '2024-08-28', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 249, 'DIRECTOR CONECTA '),
(433, '', 'No Aplica', 'TOSHIBA', 'No Aplica', '7', 'PORTATIL TOSHIBA SATELLITE L745-SP4251LL', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 600000, 600000, 7, '2024-08-28', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 250, 'DIRECTOR CONECTA '),
(434, '', 'No Aplica', 'EPSON', 'No Aplica', '7', 'PROYECTOR EPSON POWERLITE S18+', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 7, '2024-08-28', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA PROYECTOR PRESTADO DE PTI BOGOTA', 251, 'DIRECTOR CONECTA '),
(435, '', 'No Aplica', 'HIKVISION', 'No Aplica', '7', 'HIKVISION FACE RECOGNITION TERMINAL', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 600000, 600000, 7, '2024-08-28', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 252, 'DIRECTOR CONECTA '),
(436, '', 'No Aplica', 'LG', 'No Aplica', '7', 'MONITOR LG 20M38H-B 801NTGYE8863', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 300000, 300000, 7, '2024-08-28', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 253, 'DIRECTOR CONECTA '),
(437, '', 'Gris', 'DELL', 'No Aplica', '8', 'PORTATIL DELL VOSTRO 3405 MODEL: P132G MFGYR:2021 ST:F0BSXF3', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 1700000, 1700000, 8, '2024-09-14', 'CARLOS ANDRES ALVAREZ SANCHEZ ', 1031120748, 'ESTADO BUENO', 350, 'COORDINADOR ACADÉMICO '),
(438, '', 'Gris', 'DELL', 'No Aplica', '8', 'PORTATIL DELL VOSTRO 3405 MODEL: P132G MFGYR:2021 ST:G8LX3G3', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 1700000, 1700000, 8, '2024-09-14', 'BRIGITH ZORANLLY TORRES GONZÁLEZ ', 1001175173, 'ESTADO BUENO, CARGADOR CON FALLA', 351, 'COORDINADORA DE DESARROLLO HUMANO '),
(439, '', 'Gris', 'DELL', 'No Aplica', '8', 'PORTATIL DELL VOSTRO 3405 MODEL: P132G MFGYR:2023 ST:63T1BX3', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 1700000, 1700000, 8, '2024-09-14', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, 'ESTADO BUENO', 352, 'DIRECTOR PTI BOGOTÁ '),
(440, '', 'Negro', 'HP', 'No Aplica', '8', 'PORTATIL HP PROBOOK SERIAL NUMBER 2CE34810JD', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 1700000, 1700000, 8, '2024-09-14', 'BRYAN CAMILO CARDENAS GUEVARA', 1010228564, 'ESTADO BUENO', 353, 'COORDINADOR LOGÍSTICO'),
(441, '', 'Gris', 'ASUS', 'No Aplica', '8', 'PORTATIL ASUS NOTEBOOK PC MODEL: P1412CE SERIAL NUMBER N7NXCV19D66730C', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 2000000, 2000000, 8, '2024-09-14', 'JENNY ACOSTA CELI', 52383776, 'ESTADO BUENO', 355, 'COORDINADORA DE HABILIDADES BLANDAS'),
(442, '', 'Gris', 'DELL', 'No Aplica', '8', 'PORTATIL DELL VOSTRO 3405 MODEL: P132G MFGYR:2021 ST:3TGS3G3', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 1700000, 1700000, 8, '2024-09-14', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, 'ESTADO BUENO', 349, 'COORDINADOR DE GESTION LABORAL'),
(443, '', 'Negro', 'HP', 'No Aplica', '8', 'PORTATIL HP PROBOOK SERIAL NUMBER CND5042R9H', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 1700000, 1700000, 8, '2024-09-14', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, 'ESTADO BUENO', 354, 'DIRECTOR PTI BOGOTÁ '),
(444, '', 'Negro', 'HP', 'No Aplica', '8', 'TORRE HP PRODESK 400 G2.5 SERIAL NUMBER MXL5410KN4', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 1000000, 1000000, 8, '2024-09-14', 'EDIT BARRETO ARCINIEGAS ', 39766584, 'ESTADO BUENO', 372, 'SECRETARIA ADMINISTRATIVA '),
(445, '', 'Negro', 'HP', 'No Aplica', '8', 'MONITOR HP V193B L4S23A SERIAL NUMBER 3CQ5322P8H', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-09-14', 'EDIT BARRETO ARCINIEGAS ', 39766584, 'ESTADO BUENO', 371, 'SECRETARIA ADMINISTRATIVA '),
(446, '', 'Azul', 'XIAOMI', 'No Aplica', '8', 'CELULAR XIAOMI REDMI A2 MODELO 23026RN54G', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-09-14', 'EDIT BARRETO ARCINIEGAS ', 39766584, 'ESTADO BUENO', 79, 'SECRETARIA ADMINISTRATIVA '),
(447, '', 'Gris', 'DELL', 'No Aplica', '7', 'PORTATIL DELL VOSTRO 3405 DP/N PRNGC A02', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 1700000, 1700000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 345, 'DIRECTOR CONECTA '),
(448, '', 'Negro', 'LENOVO', 'No Aplica', '7', 'LENOVO S400Z ALL IN ONE 1S10HB0054LSP901JGPV', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 2000000, 2000000, 7, '2024-09-14', 'NELLY ESPERANZA COGUA ESPITIA ', 52194317, 'SEDE CONECTA SOACHA', 333, 'COORDIANDORA DE EMPLEABILIDAD '),
(449, '', 'Blanco', 'MOTOROLA', 'No Aplica', '7', 'CELULAR MOTOROLA E13 BLANCO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 300000, 300000, 7, '2024-09-14', 'NELLY ESPERANZA COGUA ESPITIA ', 52194317, 'SEDE CONECTA SOACHA', 331, 'COORDIANDORA DE EMPLEABILIDAD '),
(450, '', 'Negro', 'GENIUS', 'No Aplica', '7', 'TECLADO GENIUS PRO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 30000, 30000, 7, '2024-09-14', 'JOHAN ANDRES GONZALEZ HERNANDEZ', 1030618698, 'SEDE CONECTA SOACHA', 348, 'ASISTENTE FINANCIERO IP '),
(451, '', 'Negro', 'LG', 'No Aplica', '7', 'MONITOR LG 22MK400H-B 101NTAB01896', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 7, '2024-09-14', 'JOHAN ANDRES GONZALEZ HERNANDEZ', 1030618698, 'SEDE CONECTA SOACHA', 289, 'ASISTENTE FINANCIERO IP '),
(452, '', 'Gris', 'HP', 'No Aplica', '7', 'PORTATIL HP 15-DA2027LA RTL8821CE', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 1700000, 1700000, 7, '2024-09-14', 'JOHAN ANDRES GONZALEZ HERNANDEZ', 1030618698, 'SEDE CONECTA SOACHA', 322, 'ASISTENTE FINANCIERO IP '),
(453, '', 'Negro', 'LENOVO', 'No Aplica', '7', 'LENOVO S400Z ALL IN ONE 1S10HB0054LSP901JHB2', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 2000000, 2000000, 7, '2024-09-14', 'YILBER ANDRES RIVERA SALAZAR', 1022957918, 'SEDE CONECTA SOACHA', 332, 'COORDINADOR DE EMPRENDIMIENTO'),
(454, '', 'Azul', 'SAMSUNG', 'No Aplica', '7', 'CELULAR SAMSUNG GALAXY A10S AZUL', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 800000, 800000, 7, '2024-09-14', 'ELKIS XIOMARA FLORIAN', 1072189163, 'SEDE CONECTA SOACHA', 337, 'COORDINADOR DE EMPRENDIMIENTO'),
(455, 'XXXXX', 'Gris', 'HOMEDEPOT', 'Aluminio', '1', 'SILLA', 10, 'GAF', 'ACTIVO', 60000, 600000, 1, '2024-09-17', 'AIDA RUTH RIVERA GARZON', 51983375, 'Se hace entrega de los elementos al momento de la inducción al cargo', 373, 'GERENTE ADMINISTRATIVO Y FINANCIERO'),
(456, 'BAR -08-P1-PTI', 'Blanco', 'RIMAX', 'Plástico', '3', 'MESA ', 4, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 172300, 689200, 3, '2024-10-03', 'GINA TORRES MARTINEZ', 45523968, 'GMZE1', 31, 'COORD. LOGISTICA'),
(457, ' ALO-010-P2-PTI ', 'Gris', 'RIMAX', 'Plástico', '3', 'CLOSET O ARMARIO ', 1, 'SALON DE ALOJAMIENTO ', 'ACTIVO', 489000, 489000, 3, '2024-10-03', 'GINA TORRES MARTINEZ', 45523968, '', 374, 'COORD. LOGISTICA'),
(460, '', 'Negro', 'SONIVOX', 'No Aplica', '7', 'PARLANTE SONIVOX', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'CONECTA SEDE SOACHA', 255, 'DIRECTOR CONECTA '),
(461, '', 'Negro', 'SAMSUNG', 'No Aplica', '7', 'MONITOR SAMSUNG 932NW LS19PENSF/XBM', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 800000, 800000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 254, 'DIRECTOR CONECTA '),
(462, '', 'Negro', 'MEETION', 'No Aplica', '7', 'PARLANTE MEETION', 1, 'PARLANTE MEETION', 'ACTIVO', 200000, 200000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 256, 'DIRECTOR CONECTA '),
(463, '', 'Negro', 'SAMSUNG', 'No Aplica', '7', 'MONITOR SAMSUNG S24C200BL', 1, '	GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 257, 'DIRECTOR CONECTA '),
(464, '', 'Negro', 'SAMSUNG', 'No Aplica', '7', 'MONITOR SAMSUNG S24C200BL RECEPCIÓN', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 7, '2024-09-14', 'ELKIS XIOMARA FLORIAN', 1072189163, 'SEDE CONECTA SOACHA', 258, 'ORIENTADORA DE SERVICIOS '),
(465, '', 'Negro', 'CANON', 'No Aplica', '7', 'IMPRESORA CANON PIXMA G3110', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 600000, 600000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 259, 'DIRECTOR CONECTA '),
(466, '', 'Marrón', 'GENERICA', 'No Aplica', '7', 'MUEBLE DE IMPRESORA CON RUEDAS ESTRUCTURA EN MADERA Y METAL', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 260, 'DIRECTOR CONECTA '),
(467, '', 'Negro', 'X-ACTO', 'No Aplica', '7', 'TAJALAPIZ ELÉCTRICO X-ACTO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 60000, 60000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 261, 'DIRECTOR CONECTA '),
(468, '', 'Negro', 'MEETION', 'No Aplica', '7', 'TECLADO MEETION', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 262, 'DIRECTOR CONECTA '),
(469, '', 'Negro', 'DELL', 'No Aplica', '7', 'TORRE DELL OPTIPLEX 9020 BNXMDZ1', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 800000, 800000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 263, 'DIRECTOR CONECTA '),
(470, '', 'Negro', 'GENIUS', 'No Aplica', '7', 'TECLADO GENIUS ', 4, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 20000, 80000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 264, 'DIRECTOR CONECTA '),
(471, '', 'Gris', 'GRECAS Y REPUESTOS', 'No Aplica', '7', 'GRECAS Y REPUESTOS 110 V 500 WATIOS', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 300000, 300000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 265, 'DIRECTOR CONECTA '),
(472, '', 'Negro', 'SAMSUNG', 'No Aplica', '7', 'TELEVISOR SAMSUNG LE-26B450 CON SOPORTE A PARED', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 400000, 400000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 266, 'DIRECTOR CONECTA '),
(473, '', 'Marrón', 'GENERICA', 'No Aplica', '7', 'MESA DE JUNTAS EN FORMICA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 267, 'DIRECTOR CONECTA '),
(474, '', 'Negro', 'GENERICA', 'No Aplica', '7', 'SILLA EJECUTIVA NEGRA SIN BRAZOS', 6, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 300000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 268, 'DIRECTOR CONECTA '),
(475, '', 'No Aplica', 'GENERICA', 'No Aplica', '7', 'CUADRO GRANDE MAPA MUNDI MARCO NEGRO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 100000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 269, 'DIRECTOR CONECTA '),
(476, '', 'No Aplica', 'GENERICA', 'Vidrio', '7', 'TABLERO EN VIDRIO', 2, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 400000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 270, 'DIRECTOR CONECTA '),
(477, '', 'No Aplica', 'GENERICA', 'Madera', '7', 'CUADRO DECORATIVO MARCO EN MADERA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 271, 'DIRECTOR CONECTA '),
(478, '', 'Negro', 'LENOVO', 'No Aplica', '7', 'TECLADO LENOVO', 4, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 70000, 280000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 272, 'DIRECTOR CONECTA '),
(479, '', 'Marrón', 'GENERICA', 'Madera', '7', 'MESA REDONDA DE MADERA CON VIDRIO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 273, 'DIRECTOR CONECTA '),
(480, '', 'Marrón', 'GENERICA', 'Madera', '7', 'SILLA DE MADERA COJIN DE CUERO', 6, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 1200000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 274, 'DIRECTOR CONECTA '),
(481, '', 'No Aplica', 'GENERICA', 'Metal', '7', 'PUPITRE EN PLASTICO ESTRUCTURA METALICA NEGRA ASIENTO Y ESPALDAR EN AZUL BRAZO FIJO EN GRIS', 23, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 70000, 1610000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 275, 'DIRECTOR CONECTA '),
(482, '', 'Negro', 'GENERICA', 'Madera', '7', 'MESA OVALADA EN MADERA NEGRA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 400000, 400000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 276, 'DIRECTOR CONECTA '),
(483, '', 'Marrón', 'GENERICA', 'Metal', '7', 'ESCRITORIO EN ESTRUCTURA METALICA NEGRA 3 CAJONES ', 2, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 400000, 800000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 277, 'DIRECTOR CONECTA '),
(484, '', 'Negro', 'GENERICA', 'Metal', '7', 'SILLA INTERLOCUTORA ESTRUCTURA METALICA ASIENTO Y ESPALDAR NEGRO', 30, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 1500000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 278, 'DIRECTOR CONECTA '),
(485, '', 'Negro', 'CHALLENGER', 'No Aplica', '7', 'TELEVISOR CHALLENGER CON SOPORTE A LA PARED', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 1500000, 1500000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 279, 'DIRECTOR CONECTA '),
(486, '', 'Marrón', 'GENERICA', 'Madera', '7', 'ESPEJO MARCO DE MADERA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 80000, 80000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 280, 'DIRECTOR CONECTA '),
(487, '', 'Marrón', 'GENERICA', 'Madera', '7', 'ESPEJO AUXILIAR MARCO DE MADERA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 70000, 70000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 281, 'DIRECTOR CONECTA '),
(488, '', 'Negro', 'GENERICA', 'Madera', '7', 'ARMARIO EN FORMICA NEGRO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 282, 'DIRECTOR CONECTA '),
(489, '', 'Azul', 'GENERICA', 'No Aplica', '7', 'SILLÓN TAPIZADO COLOR AZUL', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 300000, 300000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 283, 'DIRECTOR CONECTA '),
(490, '', 'Azul', 'GENERICA', 'No Aplica', '7', 'SOFÁ TAPIZADO COLOR AZUL', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 284, 'DIRECTOR CONECTA '),
(491, '', 'Negro', 'HP', 'No Aplica', '7', 'IMPRESORA MULTIFUNCIÓN HP LASERJET PRO SERIE CM1415', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 285, 'DIRECTOR CONECTA '),
(492, '', 'Gris', 'GENERICA', 'Vidrio', '7', 'VITRINA EN VIDRIO VERTICAL ', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 286, 'DIRECTOR CONECTA '),
(493, '', 'Blanco', 'GENERICA', 'No Aplica', '7', 'TABLERO ACRÍLICO CON TRIPODE', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 287, 'DIRECTOR CONECTA '),
(494, '', 'Negro', 'HP', 'No Aplica', '7', 'MONITOR HP V190', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 288, 'DIRECTOR CONECTA '),
(495, '', 'Negro', 'HP', 'No Aplica', '7', 'TORRE HP COMPAQ DC5700 MICROTOWER MXJ73502GG', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'DE BAJA', 400000, 400000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'ENTREGADO AL AREA DE TICS', 290, 'DIRECTOR CONECTA '),
(496, '', 'Negro', 'GENERICA', 'Madera', '7', 'MUEBLE ARCHIVADOR EN FORMICA NEGRO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 150000, 150000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 291, 'DIRECTOR CONECTA '),
(497, '', 'Negro', 'GENERICA', 'No Aplica', '7', 'SILLA TANDEM 3 PUESTOS', 3, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 600000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 292, 'DIRECTOR CONECTA '),
(498, '', 'Azul', 'GENERICA', 'No Aplica', '7', 'SILLA DE OFICINA AZUL CON RUEDAS', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 80000, 80000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 293, 'DIRECTOR CONECTA '),
(499, '', 'Gris', 'GENERICA', 'No Aplica', '7', 'JARDINERA ACANALADA GRIS', 2, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 400000, 800000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 294, 'DIRECTOR CONECTA '),
(500, '', 'Marrón', 'GENERICA', 'Madera', '7', 'MESA DE CENTRO EN MADERA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 80000, 80000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 295, 'DIRECTOR CONECTA '),
(501, '', 'Naranja', 'GENERICA', 'No Aplica', '7', 'CAMILLA E INMOVILIZADOR DE CABEZA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 296, 'DIRECTOR CONECTA '),
(502, '', 'Gris', 'HP', 'No Aplica', '7', 'PORTATIL HP PAVILION RTL8723BE', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 1500000, 1500000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 297, 'DIRECTOR CONECTA '),
(503, '', 'Negro', 'MEETION', 'No Aplica', '7', 'MOUSE MEETION', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 20000, 20000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 298, 'DIRECTOR CONECTA '),
(504, '', 'Gris', 'HP', 'No Aplica', '7', 'IMPRESORA HP LASERJET P1006', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA IMPRESORA PRESTADO DE PTI BOGOTA', 299, 'DIRECTOR CONECTA '),
(505, '', 'Gris', 'WHIRLPOOL', 'No Aplica', '7', 'MICROONDAS WHIRLPOOL ', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 300, 'DIRECTOR CONECTA '),
(506, '', 'Negro', 'GENERICA', 'No Aplica', '7', 'BASE REFRIGERANTE CON VENTILADOR', 3, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 150000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 301, 'DIRECTOR CONECTA '),
(507, '', 'Negro', 'GENERICA', 'No Aplica', '7', 'SILLA EJECUTIVA NEGRA CON BRAZOS', 7, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 80000, 560000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 302, 'DIRECTOR CONECTA '),
(508, '', 'Negro', 'GENERICA', 'Madera', '7', 'ARCHIVADOR PEQUEÑO EN FORMICA NEGRA 2 CAJONES', 2, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 90000, 180000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 303, 'DIRECTOR CONECTA '),
(509, '', 'Blanco', 'GENERICA', 'Metal', '7', 'GUILLOTINA METALICA PARA PAPEL B4 ', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 80000, 80000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 304, 'DIRECTOR CONECTA '),
(510, '', 'Negro', 'GENERICA', 'Metal', '7', 'CAJA MENOR CON CLAVE', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 305, 'DIRECTOR CONECTA '),
(511, '', 'Negro', 'GENERICA', 'No Aplica', '7', 'PUPITRE CON ASIENTO Y ESPALDAR COLOR NEGRO', 30, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 80000, 2400000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 306, 'DIRECTOR CONECTA '),
(512, '', 'No Aplica', 'GENERICA', 'No Aplica', '7', 'MATERA NEGRA CON TRONCO DE LA FELICIDAD', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 307, 'DIRECTOR CONECTA '),
(513, '', 'Marrón', 'GENERICA', 'No Aplica', '7', 'MESA EN ESTRUCTURA METALICA NEGRA Y MADERA OSCURA ', 2, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 100000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 308, 'DIRECTOR CONECTA '),
(514, '', 'Gris', 'GENERICA', 'Plástico', '7', 'CANECA REDONDA COLOR GRIS', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 309, 'DIRECTOR CONECTA '),
(515, '', 'No Aplica', 'GENERICA', 'No Aplica', '7', 'CUADRO LOGO CONECTA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 310, 'DIRECTOR CONECTA '),
(516, '', 'No Aplica', 'GENERICA', 'No Aplica', '7', 'MATERA NEGRA CON BROMELIA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 311, 'DIRECTOR CONECTA '),
(517, '', 'Negro', 'GENERICA', 'Plástico', '7', 'MATERA NEGRA SIN PLANTA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 30000, 30000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 312, 'DIRECTOR CONECTA '),
(518, '', 'No Aplica', 'GENERICA', 'No Aplica', '7', 'MATERA NEGRA CON PLANTA DEL DINERO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 313, 'DIRECTOR CONECTA '),
(519, '', 'Negro', 'GENERICA', 'No Aplica', '7', 'MATERA NEGRA CON NEPHROLEPIS ', 4, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 200000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 314, 'DIRECTOR CONECTA '),
(520, '', 'No Aplica', 'GENERICA', 'No Aplica', '7', 'MATERA NEGRA CON DIEFFENBACHIA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 30000, 30000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 315, 'DIRECTOR CONECTA '),
(521, '', 'Negro', 'GENERICA', 'Plástico', '7', 'MATERA NEGRA CON PLANTA BILLETES', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 80000, 80000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 316, 'DIRECTOR CONECTA '),
(522, '', 'No Aplica', 'GENERICA', 'No Aplica', '7', 'MATERA NEGRA CON PINO', 2, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 100000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 317, 'DIRECTOR CONECTA '),
(523, '', 'No Aplica', 'GENERICA', 'No Aplica', '7', 'MATERA NEGRA CON DRACAENA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 318, 'DIRECTOR CONECTA '),
(524, '', 'Marrón', 'GENERICA', 'Madera', '7', 'MUEBLE RECEPCIÓN CON ARCHIVADOR Y DILATACIONES EN FORMICA ALUMINIZADA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 319, 'DIRECTOR CONECTA '),
(525, '', 'No Aplica', 'GENERICA', 'Plástico', '7', 'AVISO EN ACRILICO PRINCIPAL CONECTA ', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 320, 'DIRECTOR CONECTA '),
(526, '', 'No Aplica', 'GENERICA', 'No Aplica', '7', 'AVISO EN ACRILICO PRINCIAL CONVIVENTIA ', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 321, 'DIRECTOR CONECTA '),
(527, '', 'Marrón', 'GENERICA', 'Madera', '7', 'ESCRITORIO EN MADERA RUSTICA CON 7 CAJONES COLOR NATURAL CON VIDRIO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 300000, 300000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 323, 'DIRECTOR CONECTA '),
(528, '', 'Negro', 'GENERICA', 'Plástico', '7', 'MATERA NEGRA PEQUEÑA SANSEVIERIA ', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 20000, 20000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 324, 'DIRECTOR CONECTA '),
(529, '', 'Negro', 'GENERICA', 'Plástico', '7', 'CANECA VAIVEN NEGRA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 325, 'DIRECTOR CONECTA '),
(530, '', 'Gris', 'HOME ELEMENTS', 'Metal', '7', 'TERMO BOMBA EN ACERO HOME ELEMENTS', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 326, 'DIRECTOR CONECTA '),
(531, '', 'Blanco', 'RIMAX', 'Plástico', '7', 'SILLA RIMAX SIN BRAZOS BLANCA', 2, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 20000, 40000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 327, 'DIRECTOR CONECTA '),
(532, '', 'No Aplica', 'GENERICA', 'No Aplica', '7', 'AFICHE EN ACRILICO VERSICULO BIBLICO CONVIVENTIA', 1, 'BOGOTA', 'ACTIVO', 20000, 20000, 10, '2024-09-14', 'AGUEDA PATIÑO GOMEZ ', 1018406739, 'SEDE CONECTA SOACHA', 328, 'DIRECTOR CONECTA '),
(533, '', 'Gris', 'HACEB', 'No Aplica', '7', 'ESTUFA ELECTRICA 1 PUESTO HACEB', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 329, 'DIRECTOR CONECTA '),
(534, '', 'Negro', 'GENERICA', 'Metal', '7', 'PARRILLA/BRASERO ASADOR A CARBÓN DESARMABLE', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 150000, 150000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 330, 'DIRECTOR CONECTA '),
(535, '', 'Negro', 'LENOVO', 'No Aplica', '7', 'LENOVO S400Z ALL IN ONE 1S10HB0054LSP901JGHD', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 1700000, 1700000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 334, 'DIRECTOR CONECTA '),
(536, '', 'Negro', 'LENOVO', 'No Aplica', '7', 'LENOVO S400Z ALL IN ONE 1S10HB0054LSP901JGSL', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 1700000, 1700000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 335, 'DIRECTOR CONECTA '),
(537, '', 'Gris', 'HP', 'No Aplica', '7', 'PORTATIL HP RTL8723BENF TX2-RTL8723BE', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 1500000, 1500000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 336, 'DIRECTOR CONECTA '),
(538, '', 'No Aplica', 'GENERICA', 'Vidrio', '7', 'ESCRITORIO EN VIDRIO CON ARCHIVADOR 3 CAJONES', 6, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 1500000, 9000000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 338, 'DIRECTOR CONECTA '),
(539, '', 'Negro', 'GENERICA', 'Metal', '7', 'ARCHIVADOR EN VIDRIO ESTRUCTURA METALICA NEGRA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 80000, 80000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 340, 'DIRECTOR CONECTA '),
(540, '', 'Negro', 'HP', 'No Aplica', '7', 'MONITOR HP S1933 CNC044NXCW', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 339, 'DIRECTOR CONECTA '),
(541, '', 'Negro', 'GENERICA', 'Metal', '7', 'PERCHERO EN METAL NEGRO 6 PUESTOS', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 80000, 80000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 341, 'DIRECTOR CONECTA '),
(542, '', 'Rojo', 'GENERICA', 'No Aplica', '7', 'SILLA DE OFICINA ROJA CON RUEDAS', 2, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 80000, 160000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 342, 'DIRECTOR CONECTA '),
(543, '', 'Negro', 'HP', 'No Aplica', '7', 'TECLADO HP ', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 30000, 30000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 343, 'DIRECTOR CONECTA '),
(544, '', 'Negro', 'HP', 'No Aplica', '7', 'TORRE HP PRO HEWLETT PACKARD MXL05118NP', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 800000, 800000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 344, 'DIRECTOR CONECTA '),
(545, '', 'Negro', 'SAMSUNG', 'No Aplica', '7', 'CELULAR GALAXY S4 NEGRO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 100000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 346, 'DIRECTOR CONECTA '),
(546, '', 'Negro', 'DELL', 'No Aplica', '7', 'TORRE DELL OPTIPLEX 9020 BNHPDZ1', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 600000, 600000, 7, '2024-09-14', 'ELKIS XIOMARA FLORIAN', 1072189163, 'SEDE CONECTA SOACHA', 347, 'ORIENTADORA DE SERVICIOS '),
(547, '', 'No Aplica', 'GENERICA', 'Vidrio', '7', 'MESA DE VIDRIO REDONDA CON ESTRUCTURA METALICA', 2, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 600000, 1200000, 7, '2024-09-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 370, 'DIRECTOR CONECTA '),
(548, '', 'Negro', 'LENOVO', 'No Aplica', '7', 'TORRE LENOVO 1S7269D9SMJKAV51', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 7, '2024-10-09', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, 'SEDE CONECTA SOACHA', 375, 'DIRECTOR CONECTA '),
(549, '', 'Blanco', 'EPSON', 'No Aplica', '8', 'PROYECTOR EPSON LCD MODELO H553A', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 52, 'DIRECTOR PTI BOGOTÁ '),
(550, '', 'Negro', 'VIEWSONIC', 'No Aplica', '8', 'PROYECTOR VIEWSONIC PJD 5255 MODELO VS15875', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 53, 'DIRECTOR PTI BOGOTÁ '),
(551, '', 'Blanco', 'OPTOMA', 'No Aplica', '8', 'PROYECTOR OPTOMA SERIAL NO. Q8TU319AAAAAC0559', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 55, 'DIRECTOR PTI BOGOTÁ '),
(552, '', 'Negro', 'VIEWSONIC', 'No Aplica', '8', 'PROYECTOR VIEWSONIC PJD 5153 MODELO VS15872', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 56, 'DIRECTOR PTI BOGOTÁ '),
(553, '', 'Negro', 'GENERICA', 'Madera', '8', 'BIBLIOTECA NEGRA FORMICA 10 DIVISIONES', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 57, 'DIRECTOR PTI BOGOTÁ '),
(554, '', 'Marrón', 'GENERICA', 'Madera', '8', 'BIBLIOTECA EN MADERA 8 DIVISIONES Y 2 CAJONES CON PUERTA DOBLE COLOR CAOBA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 300000, 300000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 58, 'DIRECTOR PTI BOGOTÁ '),
(555, '', 'Negro', 'GENERICA', 'Madera', '8', 'ARCHIVADOR GRANDE EN FORMICA NEGRA 3 CAJONES', 2, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 400000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 59, 'DIRECTOR PTI BOGOTÁ '),
(556, '', 'Negro', 'GENERICA', 'Madera', '8', 'ARCHIVADOR PEQUEÑO EN FORMICA NEGRA 3 CAJONES', 2, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 1000000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 60, 'DIRECTOR PTI BOGOTÁ '),
(557, '', 'Marrón', 'GENERICA', 'Madera', '8', 'ARCHIVADOR DE MADERA RUSTICA 2 CAJONES', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 61, 'DIRECTOR PTI BOGOTÁ '),
(558, '', 'Blanco', 'RICOH', 'No Aplica', '8', 'IMPRESORA MULTIFUNCION RICOH IM 430F', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 62, 'DIRECTOR PTI BOGOTÁ '),
(559, '', 'Negro', 'EPSON', 'No Aplica', '8', 'IMPRESORA EPSON ECOTANK L355', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 63, 'DIRECTOR PTI BOGOTÁ '),
(560, '', 'Negro', 'HP', 'No Aplica', '8', 'HP LASERJET PRO MFP M225DW', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 64, 'DIRECTOR PTI BOGOTÁ '),
(561, '', 'Gris', 'GENERICA', 'Metal', '8', 'CAJA FUERTE DE SEGURIDAD LUJAVI', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 65, 'DIRECTOR PTI BOGOTÁ '),
(562, '', 'Negro', 'PANASONIC', 'No Aplica', '8', 'TELÉFONO CONMUTADOR PARA PLANTA PANASONIC KX-T7730 EJECUTIVO COLOR NEGRO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 70000, 70000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 66, 'DIRECTOR PTI BOGOTÁ '),
(563, '', 'Blanco', 'GENERICA', 'Madera', '8', 'MESA EN FORMICA BLANCA ESTRUCTURA METALICA NEGRA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 67, 'DIRECTOR PTI BOGOTÁ '),
(564, '', 'Gris', 'GENERICA', 'Metal', '8', 'CAJA METALICA DE SERVIDOR Y CABLEADO CON RUEDAS', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 68, 'DIRECTOR PTI BOGOTÁ '),
(565, '', 'Marrón', 'GENERICA', 'Madera', '8', 'PERCHERO EN MADERA RUSTICA COLOR NARUTAL DE 4 PUESTOS ', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 69, 'DIRECTOR PTI BOGOTÁ '),
(566, '', 'Blanco', 'SAMSUNG', 'No Aplica', '8', 'SAMSUNG GALAXY TAB A7 LITE BLANCO', 2, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 1400000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 70, 'DIRECTOR PTI BOGOTÁ '),
(567, '', 'Negro', 'GENERICA', 'No Aplica', '8', 'CAMARA WEB FULL HD 1080P', 6, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 1200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 71, 'DIRECTOR PTI BOGOTÁ '),
(568, '', 'Negro', 'GENERICA', 'No Aplica', '8', 'STEREN  WEBCAM USB 2K ELITELINE', 4, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 800000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 72, 'DIRECTOR PTI BOGOTÁ '),
(569, '', 'Negro', 'GENERICA', 'No Aplica', '8', 'STEREN MICRÓFONO USB DE CONDENSADOR PARA COMPUTADORA MIC-550', 4, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 73, 'DIRECTOR PTI BOGOTÁ '),
(570, '', 'Negro', 'PANASONIC', 'No Aplica', '8', 'TELEFONO PANASONIC FIJO DE MESA ALAMBRICO TS500', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 120000, 120000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 75, 'DIRECTOR PTI BOGOTÁ '),
(571, '', 'Negro', 'LEXMANA', 'No Aplica', '8', 'LEXMANA DETECTOR DE BILLETES FALSOS', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 20000, 20000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 76, 'DIRECTOR PTI BOGOTÁ '),
(572, '', 'Negro', 'GENERICA', 'No Aplica', '8', 'CTEL PROGRAM CONTROL TELEPHONE EXCHANGER', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 77, 'DIRECTOR PTI BOGOTÁ '),
(573, '', 'Gris', 'GENERICA', 'No Aplica', '8', 'LAMINADORA PAVO A4 PIXMASTER ANTI-JAM', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 78, 'DIRECTOR PTI BOGOTÁ '),
(574, '', 'Negro', 'GENERICA', 'Otro', '8', 'HDTV SPLITTER 4KX2K HDTV 1X2 NICOLS', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 120000, 120000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 80, 'DIRECTOR PTI BOGOTÁ '),
(575, '', 'Negro', 'GENERICA', 'No Aplica', '8', 'PC-V REGULADOR AUTOMÁTICO DE VOLTAGE NEW LINE', 2, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 81, 'DIRECTOR PTI BOGOTÁ '),
(576, '', 'Negro', 'GENERICA', 'No Aplica', '8', 'REGULADOR UNITEC PS-1200', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 100000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 82, 'DIRECTOR PTI BOGOTÁ '),
(577, '', 'No Aplica', 'FWE', 'No Aplica', '8', 'BALANZA DIGITAL FWE ', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 83, 'DIRECTOR PTI BOGOTÁ '),
(578, '', 'Gris', 'GM', 'No Aplica', '8', 'HORNO ROTATORIO GM ', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 1000000, 1000000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 84, 'DIRECTOR PTI BOGOTÁ '),
(579, '', 'Gris', 'GENERICA', 'No Aplica', '8', 'HORNO INDUSTRIAL ELÉCTRICO GM', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 85, 'DIRECTOR PTI BOGOTÁ '),
(580, '', 'Gris', 'GENERICA', 'Metal', '8', 'CUARTO DE CRECIMIENTO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 100000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 86, 'DIRECTOR PTI BOGOTÁ ');
INSERT INTO `bienes` (`id_bien`, `seriale`, `color`, `marca`, `material`, `sede`, `nombre`, `cantidad`, `ubicacion`, `estado`, `valor`, `valor_total`, `id_sede`, `fecha_registro`, `responsable`, `cedula`, `observaciones`, `id_caracteristicas`, `cargo`) VALUES
(581, '', 'Gris', 'GENERICA', 'Metal', '8', 'FREIDORA INDUSTRIAL', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 100000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 87, 'DIRECTOR PTI BOGOTÁ '),
(582, '', 'Gris', 'GENERICA', 'Metal', '8', 'ESTUFA INDUSTRIAL', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 88, 'DIRECTOR PTI BOGOTÁ '),
(583, '', 'Gris', 'GENERICA', 'Metal', '8', 'MESA METALICA PANADERIA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 89, 'DIRECTOR PTI BOGOTÁ '),
(584, '', 'Gris', 'GENERICA', 'Metal', '8', 'MESA ARTESA METALICA PANADERIA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 90, 'DIRECTOR PTI BOGOTÁ '),
(585, '', 'Gris', 'GENERICA', 'Metal', '8', 'PORTA BANDEJAS METALICA 20 PUESTOS', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 91, 'DIRECTOR PTI BOGOTÁ '),
(586, '', 'Gris', 'GENERICA', 'Metal', '8', 'PORTA BANDEJAS METALICA 10 PUESTOS', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 100000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 92, 'DIRECTOR PTI BOGOTÁ '),
(587, '', 'Gris', 'GENERICA', 'Metal', '8', 'PORTA BANDEJAS METALICA 14 PUESTOS', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 100000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 93, 'DIRECTOR PTI BOGOTÁ '),
(588, '', 'Gris', 'MORESCO', 'Metal', '8', 'BALANZA MECÁNICA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 94, 'DIRECTOR PTI BOGOTÁ '),
(589, '', 'Gris', 'GENERICA', 'Metal', '8', 'CILINDRADORA PARA PANADERIA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 95, 'DIRECTOR PTI BOGOTÁ '),
(590, '', 'Gris', 'GENERICA', 'Metal', '8', 'CORTADORA PARA PANADERIA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 96, 'DIRECTOR PTI BOGOTÁ '),
(591, '', 'Gris', 'GENERICA', 'Metal', '8', 'LOCKER 6 PUESTOS METALICO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 100000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 97, 'DIRECTOR PTI BOGOTÁ '),
(592, '', 'Blanco', 'LG', 'Metal', '8', 'NEVERA LG BEST CHOICE 2 PUERTAS', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 98, 'DIRECTOR PTI BOGOTÁ '),
(593, '', 'Gris', 'GENERICA', 'Metal', '8', 'VITRINA VERTICAL PANORAMICA PARA PANADERIA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 99, 'DIRECTOR PTI BOGOTÁ '),
(594, '', 'Blanco', 'GENERICA', 'Madera', '8', 'ESCRITORIO DE RECECPCIÓN EN FORMICA BLANCA Y PAÑO AZUL', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 100, 'DIRECTOR PTI BOGOTÁ '),
(595, '', 'Negro', 'GENERICA', 'Metal', '8', 'MUEBLE DE ARCHIVO EN FORMICA NEGRA 4 PUERTAS DESLIZANTES', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 101, 'DIRECTOR PTI BOGOTÁ '),
(596, '', 'Marrón', 'GENERICA', 'Madera', '8', 'PERCHERO EN MADERA RUSTICA COLOR NARUTAL DE 6 PUESTOS', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 100000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 102, 'DIRECTOR PTI BOGOTÁ '),
(597, '', 'Azul', 'GENERICA', 'No Aplica', '8', 'SOFA EN CUERO COLOR AZUL 3 PUESTOS BASE MADERA FORRADA CON 2 CONJINES COLOR NARANJA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 103, 'DIRECTOR PTI BOGOTÁ '),
(598, '', 'Azul', 'GENERICA', 'No Aplica', '8', 'SOFA EN CUERO COLOR AZUL 1 PUESTO BASE MADERA FORRADA CON COJIN COLOR NARANJA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 104, 'DIRECTOR PTI BOGOTÁ '),
(599, '', 'Verde', 'GENERICA', 'Vidrio', '8', 'MESA DE CENTRO MADERA RUSTICA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 100000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 105, 'DIRECTOR PTI BOGOTÁ '),
(600, '', 'Gris', 'GENERICA', 'Metal', '8', 'GUANTE ANTI-CORTE HILO ACERO INOXIDABLE', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 106, 'DIRECTOR PTI BOGOTÁ '),
(601, '', 'Blanco', 'JONTEX', 'Metal', '8', 'CORTADORA DE TEXTILES JONTEX RSD-100', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 107, 'DIRECTOR PTI BOGOTÁ '),
(602, '', 'Amarillo', 'FHS', 'Metal', '8', 'CORTADORA CIRCULAR FHS MODEL RSD-70', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 100000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 108, 'DIRECTOR PTI BOGOTÁ '),
(603, '', 'Azul', 'YAMATA', 'No Aplica', '8', 'CORTADOR RECTO DE TELA DE CUCHILLO YAMATA CLASS CZD-3', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 109, 'DIRECTOR PTI BOGOTÁ '),
(604, '', 'No Aplica', 'JONTEX', 'No Aplica', '8', 'MAQUINA DE COSER ZIG ZAG JONTEX JT-20U53/0801033', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 110, 'DIRECTOR PTI BOGOTÁ '),
(605, '', 'No Aplica', 'SIRUBA', 'No Aplica', '8', 'MAQUINA PLANA SIRUBA L818F-M1/15348123 ', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 111, 'DIRECTOR PTI BOGOTÁ '),
(606, '', 'No Aplica', 'SIRUBA', 'No Aplica', '8', 'MAQUINA FILETEADORA SIRUBA 505F1-04/9322374', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 112, 'DIRECTOR PTI BOGOTÁ '),
(607, '', 'No Aplica', 'PEGASUS', 'No Aplica', '8', 'MAQUINA FILETEADORA PEGASUS M732-38/8106926', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 113, 'DIRECTOR PTI BOGOTÁ '),
(608, '', 'No Aplica', 'SIRUBA', 'No Aplica', '8', 'MAQUINA PLANA SIRUBA L818F-M1/2371965', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-02-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 115, 'DIRECTOR PTI BOGOTÁ '),
(609, '', 'No Aplica', 'SIRUBA', 'No Aplica', '8', 'MAQUINA PLANA SIRUBA L818F-M1/1305393 ', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 114, 'DIRECTOR PTI BOGOTÁ '),
(610, '', 'No Aplica', 'BROTHER', 'No Aplica', '8', 'MAQUINA 3 PASOS BROTHER LZ2-B854-3/C1602116', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 116, 'DIRECTOR PTI BOGOTÁ '),
(611, '', 'No Aplica', 'SIRUBA', 'No Aplica', '8', 'MAQUINA PLANA SIRUBA L818F-M1/2371964', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 117, 'DIRECTOR PTI BOGOTÁ '),
(612, '', 'No Aplica', 'SINGER', 'No Aplica', '8', 'MAQUINA ZIG ZAG SINGER 20U83/UO43705179', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 118, 'DIRECTOR PTI BOGOTÁ '),
(613, '', 'No Aplica', 'SIRUBA', 'No Aplica', '8', 'MAQUINA PLANA SIRUBA L818F-M1/1305690', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 119, 'DIRECTOR PTI BOGOTÁ '),
(614, '', 'No Aplica', 'JAKI', 'No Aplica', '8', 'MAQUINA PLANA JAKI JR6-28/70328441', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 120, 'DIRECTOR PTI BOGOTÁ '),
(615, '', 'No Aplica', 'TYPICAL', 'No Aplica', '8', 'MAQUINA PLANA TYPICAL GC6-18H/371200782', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 121, 'DIRECTOR PTI BOGOTÁ '),
(616, '', 'No Aplica', 'SIRUBA', 'No Aplica', '8', 'MAQUINA COLLARIN SIRUBA W222-356/0169862', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 122, 'DIRECTOR PTI BOGOTÁ '),
(617, '', 'No Aplica', 'KINGTER', 'No Aplica', '8', 'MAQUINA FILETEADORA KINGTER KT757F/1508040049', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 123, 'DIRECTOR PTI BOGOTÁ '),
(618, '', 'No Aplica', 'KINGTER', 'No Aplica', '8', 'MAQUINA PLANA ELECTRÓNICA KINGTER KT-9800D-4/1405260281', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 124, 'DIRECTOR PTI BOGOTÁ '),
(619, '', 'No Aplica', 'KINGTER', 'No Aplica', '8', 'MAQUINA PLANA ELECTRÓNICA KINGTER KT-9620D-4H/1601110400', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 125, 'DIRECTOR PTI BOGOTÁ '),
(620, '', 'No Aplica', 'SIRUBA', 'No Aplica', '8', 'MAQUINA PLANA SIRUBA L818F-M1/1305689', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 126, 'DIRECTOR PTI BOGOTÁ '),
(621, '', 'No Aplica', 'SIRUBA', 'No Aplica', '8', 'MAQUINA PLANA SIRUBA L818F-M1/2371928', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 127, 'DIRECTOR PTI BOGOTÁ '),
(622, '', 'No Aplica', 'SIRUBA', 'No Aplica', '8', 'MAQUINA DOS AGUJAS SIRUBA T828-42-064ML/4432203', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 128, 'DIRECTOR PTI BOGOTÁ '),
(623, '', 'No Aplica', 'SIRUBA', 'No Aplica', '8', 'MAQUINA DOS AGUJAS SIRUBA T828-42-064ML/4432199', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 129, 'DIRECTOR PTI BOGOTÁ '),
(624, '', 'No Aplica', 'SIRUBA', 'No Aplica', '8', 'MAQUINA PLANA SIRUBA L818F-M1/1305984', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 130, 'DIRECTOR PTI BOGOTÁ '),
(625, '', 'No Aplica', 'SIRUBA', 'No Aplica', '8', 'MAQUINA PLANA SIRUBA L818F-M1/1305346', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 131, 'DIRECTOR PTI BOGOTÁ '),
(626, '', 'No Aplica', 'SIRUBA', 'No Aplica', '8', 'MAQUINA PLANA SIRUBA L818F-M1/1305361', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 132, 'DIRECTOR PTI BOGOTÁ '),
(627, '', 'Gris', 'GENERICA', 'Metal', '8', 'MESA AUXILIAR METALICA 2 NIVELES', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 359, 'DIRECTOR PTI BOGOTÁ '),
(628, '', 'No Aplica', 'JAKI', 'No Aplica', '8', 'MAQUINA PLANA JAKI JR6-28/70328472', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 133, 'DIRECTOR PTI BOGOTÁ '),
(629, '', 'No Aplica', 'KAIXUAN', 'No Aplica', '8', 'MAQUINA FILETEADORA KAIXUAN KX757516M2-35/0810121', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 134, 'DIRECTOR PTI BOGOTÁ '),
(630, '', 'No Aplica', 'SIRUBA', 'No Aplica', '8', 'MAQUINA ENCAUCHADORA SIRUBA VC008/04085P', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 135, 'DIRECTOR PTI BOGOTÁ '),
(631, '', 'No Aplica', 'SILVER STAR', 'No Aplica', '8', 'PLANCHA SILVER STAR ES-300 SER NO. 232928', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 600000, 600000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 136, 'DIRECTOR PTI BOGOTÁ '),
(632, '', 'Gris', 'GENERICA', 'Metal', '8', 'LOCKER 12 PUESTOS METALICO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 137, 'DIRECTOR PTI BOGOTÁ '),
(633, '', 'Marrón', 'GENERICA', 'Madera', '8', 'VITRINA 3 NIVELES Y 2 CAJONES MADERA COLOR CARAMELO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 138, 'DIRECTOR PTI BOGOTÁ '),
(634, '', 'No Aplica', 'GENERICA', 'No Aplica', '8', 'ESPEJO MARCO DE MADERA COLOR WENGUE', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 100000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 139, 'DIRECTOR PTI BOGOTÁ '),
(635, '', 'Negro', 'CHALLENGER', 'No Aplica', '8', 'TELEVISOR CHALLENGER 43\" PULGADAS FHD LED', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 140, 'DIRECTOR PTI BOGOTÁ '),
(636, '', 'Negro', 'SONY', 'No Aplica', '8', 'TELEVISOR SONY COLOR NEGRO MODELO 48W607B', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 700000, 700000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 141, 'DIRECTOR PTI BOGOTÁ '),
(637, '', 'Negro', 'SAMSUNG', 'No Aplica', '8', 'TELEVISOR SAMSUNG MODELO UN40EH5300M', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 142, 'DIRECTOR PTI BOGOTÁ '),
(638, '', 'Marrón', 'GENERICA', 'No Aplica', '8', 'ESPEJO MARCO DE MADERA COLOR NATURAL', 4, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 400000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 356, 'DIRECTOR PTI BOGOTÁ '),
(639, '', 'Marrón', 'GENERICA', 'No Aplica', '8', 'ESPEJO MARCO DE MADERA COLOR NATURAL 3 DIVISIONES', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 400000, 400000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 357, 'DIRECTOR PTI BOGOTÁ '),
(640, '', 'Blanco', 'GENERICA', 'Madera', '8', 'MESA EN MDF EMPOTRADA A LA PARED CON UN CAJON COLOR AZUL ', 5, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 358, 'DIRECTOR PTI BOGOTÁ '),
(641, '', 'Azul', 'GENERICA', 'No Aplica', '8', 'SILLA DE PELUQUERIA CON RUEDAS EN COJINERIA DE CUERO COLOR AZUL', 4, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 60000, 240000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 360, 'DIRECTOR PTI BOGOTÁ '),
(642, '', 'Blanco', 'GENERICA', 'Madera', '8', 'MESA AUXILIAR EN MDF CON UN CAJON COLOR AZUL', 8, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 80000, 640000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 361, 'DIRECTOR PTI BOGOTÁ '),
(643, '', 'Azul', 'GENERICA', 'No Aplica', '8', 'SILLA AUXILIAR EN ESTRUCTURA METALICA NEGRA EN COJINERIA DE CUERO COLOR AZUL', 10, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 362, 'DIRECTOR PTI BOGOTÁ '),
(644, '', 'Azul', 'GENERICA', 'No Aplica', '8', 'SILLA PARA PEDICURE EN ESTRUCTURA METALICA NEGRA EN COJINERIA DE CUERO COLOR AZUL', 6, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 600000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 363, 'DIRECTOR PTI BOGOTÁ '),
(645, '', 'No Aplica', 'FALCON', 'No Aplica', '8', 'ESTERILIZADOR U.V. FALCON 2004 BOX', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 300000, 300000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 364, 'DIRECTOR PTI BOGOTÁ '),
(646, '', 'No Aplica', 'GENERICA', 'No Aplica', '8', 'CABEZA DE MANIQUI PARA PRACTICA', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 80000, 80000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 365, 'DIRECTOR PTI BOGOTÁ '),
(647, '', 'Negro', 'GENERICA', 'No Aplica', '8', 'SILLA LAVA CABELLO EN PLASTICO NEGRA', 3, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 600000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 366, 'DIRECTOR PTI BOGOTÁ '),
(648, '', 'Blanco', 'GENERICA', 'Madera', '8', 'VITRINA Y MUEBLE DE VENTA DE PRODUCTOS DE PELUQUERIA EN MDF', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 100000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 367, 'DIRECTOR PTI BOGOTÁ '),
(649, '', 'Blanco', 'GENERICA', 'Madera', '8', 'REVISTERO EN MDF', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 368, 'DIRECTOR PTI BOGOTÁ '),
(650, '', 'Azul', 'GENERICA', 'No Aplica', '8', 'SILLA TANDEM 4 PUESTOS CUERO AZUL', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 150000, 150000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 369, 'DIRECTOR PTI BOGOTÁ '),
(651, '', 'No Aplica', 'YAMAHA', 'No Aplica', '8', 'CONSOLA DE SONIDO YAMAHA MAXING CONSOLE MG16/4', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 500000, 500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 376, 'DIRECTOR PTI BOGOTÁ '),
(652, '', 'No Aplica', 'ULTRA DRIVE PRO', 'No Aplica', '8', 'ULTRA DRIVE PRO -PROFESSIONAL LOUDSPEAKER MANAGEMENT SYSTEM MODEL DCX2496', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 100000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 377, 'DIRECTOR PTI BOGOTÁ '),
(653, '', 'Negro', 'LG', 'No Aplica', '8', 'DIVIDI FREE HDMI MARCA LG COLOR NEGRO REF HT805', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 80000, 80000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 378, 'DIRECTOR PTI BOGOTÁ '),
(654, '', 'Negro', 'GENERICA', 'No Aplica', '8', 'BAFLE DE SONIDO COLOR NEGRO', 6, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 200000, 1200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 379, 'DIRECTOR PTI BOGOTÁ '),
(655, '', 'Negro', 'LG', 'No Aplica', '8', 'MINIBAFLES LG COLOR NEGRO', 4, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 380, 'DIRECTOR PTI BOGOTÁ '),
(656, '', 'Gris', 'AGUILA', 'Metal', '8', 'GRECA AGUILA 30 TINTOS CHUPA 3S', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 539000, 539000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 382, 'DIRECTOR PTI BOGOTÁ '),
(657, '', 'Gris', 'HACEB', 'Metal', '8', 'ESTUFA ELECTRICA HACEB 2 PUESTOS', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 162900, 162900, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 383, 'DIRECTOR PTI BOGOTÁ '),
(658, '', 'Azul', 'GENERICA', 'Metal', '8', 'SILLA INTERLOCUTORA ESTRUCTURA NEGRA METALICA CON COJIN DE CUERO AZUL', 6, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 300000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 384, 'DIRECTOR PTI BOGOTÁ '),
(659, '', 'Negro', 'GENERICA', 'No Aplica', '8', 'PUPITRE EN ESTRUCTURA METALICA NEGRA ASIENTO EN AZUL BRAZO FIJO EN BLANCO', 16, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 800000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 385, 'DIRECTOR PTI BOGOTÁ '),
(660, '', 'Azul', 'GENERICA', 'No Aplica', '8', 'PUPITRE EN ESTRUCTURA METALICA NEGRA ESPALDAR Y ASIENTO EN AZUL BRAZO FIJO EN GRIS', 30, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 1500000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 386, 'DIRECTOR PTI BOGOTÁ '),
(661, '', 'Gris', 'GENERICA', 'Metal', '8', 'SILLA METALICA PARA EXTERIORES', 16, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 800000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 387, 'DIRECTOR PTI BOGOTÁ '),
(662, '', 'Blanco', 'RIMAX', 'Plástico', '8', 'SILLA RIMAX BLANCA', 10, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 40000, 400000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 388, 'DIRECTOR PTI BOGOTÁ '),
(663, '', 'Verde', 'RIMAX', 'Plástico', '8', 'SILLA RIMAX VERDE', 26, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 70000, 1820000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 389, 'DIRECTOR PTI BOGOTÁ '),
(664, '', 'Azul', 'GENERICA', 'Metal', '8', 'SILLA METALICA COJINERIA AZUL', 60, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 40000, 2400000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 390, 'DIRECTOR PTI BOGOTÁ '),
(665, '', 'Negro', 'GENERICA', 'Metal', '8', 'SILLA METALICA CON TRAMADO', 18, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 70000, 1260000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 391, 'DIRECTOR PTI BOGOTÁ '),
(666, '', 'Negro', 'GENERICA', 'Metal', '8', 'MESA METALICA CON TRAMADO', 4, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 392, 'DIRECTOR PTI BOGOTÁ '),
(667, '', 'Blanco', 'HACEB', 'No Aplica', '8', 'MICROONDAS HACEB BLANCO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 300000, 300000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 393, 'DIRECTOR PTI BOGOTÁ '),
(668, '', 'Blanco', 'GENERICA', 'Madera', '8', 'MESA EN MDF FORMA DE TRAPEZOIDE', 12, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 30000, 360000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 394, 'DIRECTOR PTI BOGOTÁ '),
(669, '', 'Blanco', 'GENERICA', 'Madera', '8', 'ESCRITORIO EN MDF ', 2, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 100000, 200000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 395, 'DIRECTOR PTI BOGOTÁ '),
(670, '', 'Azul', 'GENERICA', 'Plástico', '8', 'SILLA INTERLOCUTORA ESPALDAR Y ASIENTO EN PLASTICO AZUL', 60, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 40000, 2400000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 396, 'DIRECTOR PTI BOGOTÁ '),
(671, '', 'Azul', 'GENERICA', 'Metal', '8', 'SILLA INTERLOCUTORA ESPALDAR Y ASIENTO EN COJINERIA AZUL', 27, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 1350000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 397, 'DIRECTOR PTI BOGOTÁ '),
(672, '', 'Azul', 'GENERICA', 'Metal', '8', 'SILLA INTERLOCUTORA COJINERIA AZUL SALA DE JUNTAS', 6, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 40000, 240000, 8, '2024-08-17', 'LUIS ANGEL TICORA GONZÁLEZ ', 1109385875, '', 398, 'DIRECTOR PTI BOGOTÁ '),
(673, 'COC-P1-003-PTI', 'Blanco', 'KALLEY', 'Aluminio', '3', 'NEVERA  ', 1, 'COCINA PTI CARTAGENA ', 'ACTIVO', 1899000, 1899000, 3, '2024-11-20', 'GINA TORRES MARTINEZ', 45523968, '', 35, 'COORD. LOGISTICA'),
(674, '', 'Blanco', 'N/A', 'Otro', '7', 'TABLERO', 1, 'GAF DIRECCIÓN ADMINISTRATIVA', 'ACTIVO', 50000, 50000, 7, '2025-03-12', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, '', 45, 'DIRECTOR CONECTA '),
(675, '', 'Naranja', 'N/A', 'Aluminio', '7', 'OLLETA CHOCOLATERA EN ACERO INOXIDABLE EXTERIOR NARANJA ', 1, 'COCINA 1 PISO ', 'ACTIVO', 20000, 20000, 7, '2025-03-12', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, '', 399, 'DIRECTOR CONECTA '),
(676, '', 'Negro', 'N/A', 'Aluminio', '7', 'CASEROLA PEQUEÑA CON TAPA', 1, 'COCINA 1 PISO', 'ACTIVO', 10000, 10000, 7, '2025-03-12', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, '', 400, 'DIRECTOR CONECTA '),
(677, '', 'Gris', 'NA', 'Aluminio', '7', 'OLLA PEQUEÑA EN ACERO INOXIDABLE CON TAPA', 1, 'COCINA 1 PISO ', 'ACTIVO', 10000, 10000, 7, '2025-03-12', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, '', 401, 'DIRECTOR CONECTA '),
(678, '', 'Otro', 'NA', 'Plástico', '7', 'RECIPIENTE PLASTICO PARA GUARDAR EL CAFÉ ', 1, 'COCINA 1 PISO', 'ACTIVO', 10000, 10000, 7, '2025-03-12', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, '', 402, 'DIRECTOR CONECTA '),
(679, '', 'Gris', 'NA', 'Aluminio', '7', 'OLLA GRIS CON TAPA', 1, 'COCINA 1 PISO', 'ACTIVO', 20000, 20000, 7, '2025-03-12', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, '', 403, 'DIRECTOR CONECTA '),
(680, '', 'Azul', 'NA', 'Plástico', '7', 'CANECA REDONDA COLOR AZUL ', 1, 'COWORKING 2 PISO', 'ACTIVO', 10000, 10000, 7, '2025-03-12', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, '', 404, 'DIRECTOR CONECTA '),
(681, '', 'Negro', 'NA', 'Otro', '7', 'SILLA EJECUTIVA EN CUERO CON RUEDAS NEGRA CON POSA BRAZOS ', 1, 'COORDINACIÓN EMPRENDIMIENTO', 'ACTIVO', 20000, 20000, 7, '2025-03-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, '', 405, 'DIRECTOR CONECTA '),
(682, '', 'Negro', 'NA', 'Metal', '7', 'ARCHIVADOR METALICO DOS PUERTAS- COLOR NEGRO ', 1, 'COORDINACIÓN EMPLEABILIDAD 3 PISO', 'ACTIVO', 30000, 30000, 7, '2025-03-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, '', 406, 'DIRECTOR CONECTA '),
(683, '', 'Negro', 'GENIUS', 'No Aplica', '7', 'MOUSE INALAMBRICO GENIUS', 3, 'COORDINACION EMPLEABILIDAD 3 PISO', 'ACTIVO', 35000, 105000, 7, '2025-03-14', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, '', 407, 'DIRECTOR CONECTA '),
(684, 'VZ29748', 'Azul', 'INSTAX', 'No Aplica', '8', 'CÁMARA INSTANTÁNEA FUJIFILM', 1, 'SECRETARÍA 1 PISO', 'ACTIVO', 680900, 680900, 8, '2025-03-17', 'EDIT BARRETO ARCINIEGAS ', 39766584, '', 408, 'SECRETARIA ADMINISTRATIVA '),
(685, 'ES-M1', 'Negro', 'Empire sound', 'No Aplica', '8', 'SET DE MICRÓFONOS INALÁMBRICOS', 1, 'SECRETARÍA 1 PISO', 'ACTIVO', 899000, 899000, 8, '2025-03-17', 'EDIT BARRETO ARCINIEGAS ', 39766584, 'SET DE 2 MICROFONOS ', 409, 'SECRETARIA ADMINISTRATIVA '),
(686, '', 'No Aplica', 'NA', 'Madera', '7', 'TABLERO DE CORCHO MARCO DE MADERA', 1, 'OFICINA DE 1 PISO', 'ACTIVO', 20000, 20000, 7, '2025-03-18', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, '', 410, 'DIRECTOR CONECTA '),
(687, '', 'Negro', 'GENIUS', 'No Aplica', '7', 'TECLADO GENIUS MODEL KB-06XE', 1, 'OFICINA 1 PISO', 'ACTIVO', 15000, 15000, 7, '2025-03-18', 'JONATHAN FERNÁNDEZ MOZO', 1018406739, '', 411, 'DIRECTOR CONECTA '),
(688, '', 'No Aplica', 'NA', 'Madera', '7', 'MESA EN FORMICA  MADERA ESTRUCTURA METALICA NEGRA', 1, 'BODEGA 1 PISO', 'ACTIVO', 20000, 20000, 7, '2025-03-18', 'YOLANDA BORJA BALLESTEROS ', 51894179, '', 412, 'SERVICIOS GENERALES '),
(689, '', 'No Aplica', 'NA', 'Madera', '7', 'MESA EN FORMICA  MADERA ESTRUCTURA METALICA NEGRA', 1, 'BODEGA 1 PISO', 'ACTIVO', 20000, 20000, 7, '2025-03-20', 'YOLANDA BORJA BALLESTEROS ', 51894179, '', 412, 'SERVICIOS GENERALES '),
(690, '555', '', '', '0', 'PROYECTO TECNICO INTERGRAL -BGTA', 'SILLAS DE ESCRITORIO', 18, 'ADMINISTRATIVA ', 'ACTIVO', 500, 9000, 8, '2025-10-29', 'CARLOS ANDRES ALVAREZ SANCHEZ ', 1031120748, '', 2, 'COORDINADOR ACADÉMICO '),
(691, '', '', '', '0', 'ADMINISTRATIVO', 'SILLA MODERNA', 5, 'PELUQUERIA ', 'ACTIVO', 200, 1000, 1, '2025-10-29', 'OLGA LILIANA BARRERA AVELLANEDA', 1019065861, '', 413, 'COORDINADOR DE PROYECTOS MISION FAMILIA Y LIDERAZGO'),
(692, '', '', '', '0', 'CDA-CARTAGENA', 'MESA MODERNA', 5, 'BOGOTA', 'ACTIVO', 200, 1000, 5, '2025-10-29', 'AIDA RUTH RIVERA GARZON', 17286859, '', 414, 'SERVICIOS GENERALES - MANTENIMIENTO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `caracteristicas_producto`
--

CREATE TABLE `caracteristicas_producto` (
  `id_caracteristicas` int(11) NOT NULL,
  `codigo` int(10) NOT NULL,
  `descripcion` text NOT NULL,
  `imagen` blob NOT NULL,
  `observaciones` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `caracteristicas_producto`
--

INSERT INTO `caracteristicas_producto` (`id_caracteristicas`, `codigo`, `descripcion`, `imagen`, `observaciones`) VALUES
(1, 2, 'PUEBA 2', '', 'NINGUNA'),
(2, 2, 'SILLAS DE ESCRITORIO', '', 'NINGUNA'),
(3, 10002, 'ARCHIVADOR EN FORMICA 3 CAJONES ', '', 'NINGUNA'),
(4, 10003, 'ARCHIVADOR EN MADERA 2 CAJONES ', '', 'NINGUNA'),
(5, 10004, 'ARCHIVADOR FORMICA 2 CAJONES', '', 'NINGUNA'),
(6, 10005, 'ARCHIVADOR FORMICA 3 CAJONES VERTICAL', '', 'NINGUNA'),
(7, 10006, 'ARCHIVADOR FORMICA 4 CAJONES VERTICAL', '', 'NINGUNA'),
(8, 10007, 'ARCHIVADOR MADERA RUSTICO 2 CAJONES ', '', 'NINGUNA'),
(9, 10008, 'ARCHIVADOR MADERA VERTICAL 2 PUERTAS ', '', 'NINGUNA'),
(10, 10009, 'ARCHIVADOR RECTANGULAR DE 2 PUERTAS', '', 'NINGUNA'),
(11, 10010, 'ARCHIVADOR CUADRADO DE 4 CAJONES', '', 'NINGUNA'),
(12, 10011, 'BUZÃN DE SUGERENCIA', '', 'NINGUNA'),
(13, 10012, 'CAFETERA', '', 'NINGUNA'),
(14, 10013, 'CAJA FUERTE ', '', 'NINGUNA'),
(15, 10014, 'CALENTADOR ', '', 'NINGUNA'),
(16, 10015, 'CANECA DE BASURA ', '', 'NINGUNA'),
(17, 10016, 'CARTELERA EN CORCHO ', '', 'NINGUNA'),
(18, 10017, 'CÃMODA EN MADERA RUSTICA PIRAMIDAL CAJÃN 3 PUERTAS ', '', 'NINGUNA'),
(19, 10018, 'CUADRO', '', 'NINGUNA'),
(20, 10019, 'DISPENSADOR', '', 'NINGUNA'),
(21, 10020, 'ESCRITORIO ', '', 'NINGUNA'),
(22, 10021, 'ESCRITORIO EN L RUSTICO CON 2 VIDRIOS ', '', 'NINGUNA'),
(23, 10022, 'ESQUINERO DE 3 NIVELES RUSTICO ', '', 'NINGUNA'),
(24, 10023, 'ESTANTE ARCHIVADOR EN TUBO MADERA 5 NIVELES ', '', 'NINGUNA'),
(25, 10024, 'ESTANTE METÃLICO 5 NIVELES ', '', 'NINGUNA'),
(26, 10025, 'ESTANTE DECORATIVO MADERA DE 4 NIVELES Y CAJÃN INFERIOR 2 PUERTAS ', '', 'NINGUNA'),
(27, 10026, 'FLORERO', '', 'NINGUNA'),
(28, 10027, 'GRECA', '', 'NINGUNA'),
(29, 10028, 'IMPRESORA', '', 'NINGUNA'),
(30, 10029, 'LOKERT ', '', 'NINGUNA'),
(31, 10030, 'MESA ', '', 'NINGUNA'),
(32, 10031, 'MESÃN EN MÃÂRMOL', '', 'NINGUNA'),
(33, 10032, 'MICROONDAS', '', 'NINGUNA'),
(34, 10033, 'MUEBLE REPISA HORIZONTAL FORMICA 9 COMPARTIMIENTOS Y PUERTA ', '', 'NINGUNA'),
(35, 10034, 'NEVERA  ', 0x4e45564552412050414e4f52414d494341206b414c4c4559202e6a706567, 'NINGUNA'),
(36, 10035, 'PERCHERO', '', 'NINGUNA'),
(37, 10036, 'PORTA EXTINTOR', '', 'NINGUNA'),
(38, 10037, 'RELOJ', '', 'NINGUNA'),
(39, 10038, 'REPISA', '', 'NINGUNA'),
(40, 10039, 'RETABLO', '', 'NINGUNA'),
(41, 10040, 'SILLA EN PAÃO', '', 'NINGUNA'),
(42, 10041, 'SILLA GIRATORIA', '', 'NINGUNA'),
(43, 10042, 'SILLA RUSTICA', '', 'NINGUNA'),
(44, 10043, 'SOFÃ', '', 'NINGUNA'),
(45, 14, 'TABLERO', 0x576861747341707020496d61676520323032352d30332d31322061742031302e34302e343420414d2e6a706567, '27 TABLEROS'),
(46, 10045, 'TAPETE ', '', 'NINGUNA'),
(51, 5, 'SILLA 9A', '', 'FDFD'),
(52, 240701, 'PROYECTOR EPSON LCD MODELO H553A', 0x2e2e2f666f746f735f70726f647563746f732f30303030312e6a706567, 'FUNCIONAL, MARCA DE QUEMADURA PARTE INFERIOR '),
(53, 240702, 'PROYECTOR VIEWSONIC PJD 5255 MODELO VS15875', 0x2e2e2f666f746f735f70726f647563746f732f3234303730322e6a706567, 'ESTADO BUENO'),
(54, 240703, 'PROYECTOR VIEWSONIC PA503S MODELO VS16905', 0x2e2e2f666f746f735f70726f647563746f732f3234303730332e6a706567, 'ESTADO BUENO'),
(55, 240704, 'PROYECTOR OPTOMA SERIAL NO. Q8TU319AAAAAC0559', 0x2e2e2f666f746f735f70726f647563746f732f3234303730342e6a706567, 'ESTADO REGULAR, FOCO DESGASTADO'),
(56, 240705, 'PROYECTOR VIEWSONIC PJD 5153 MODELO VS15872', 0x50524f594543544f522056494557534f4e494320504a442035313533204d4f44454c4f20565331353837322e6a706567, 'ESTADO DEFECTUOSO BOMBILLA DAÑADA'),
(57, 240706, 'BIBLIOTECA NEGRA FORMICA 10 DIVISIONES', 0x2e2e2f666f746f735f70726f647563746f732f3234303730362e6a706567, 'ESTADO BUENO'),
(58, 240707, 'BIBLIOTECA EN MADERA 8 DIVISIONES Y 2 CAJONES CON PUERTA DOBLE COLOR CAOBA', 0x2e2e2f666f746f735f70726f647563746f732f3234303730372e6a706567, 'ESTADO BUENO'),
(59, 240708, 'ARCHIVADOR GRANDE EN FORMICA NEGRA 3 CAJONES', 0x2e2e2f666f746f735f70726f647563746f732f3234303730382e6a706567, 'ESTADO BUENO'),
(60, 240709, 'ARCHIVADOR PEQUEÑO EN FORMICA NEGRA 3 CAJONES', 0x2e2e2f666f746f735f70726f647563746f732f3234303730392e6a706567, 'ESTADO BUENO'),
(61, 240710, 'ARCHIVADOR DE MADERA RUSTICA 2 CAJONES', 0x2e2e2f666f746f735f70726f647563746f732f3234303731302e6a706567, 'ESTADO BUENO, ALGUNOS RAYONES Y DETERIORO POR USO'),
(62, 240711, 'IMPRESORA MULTIFUNCION RICOH IM 430F', 0x2e2e2f666f746f735f70726f647563746f732f3234303731312e6a706567, 'ESTADO BUENO'),
(63, 240712, 'IMPRESORA EPSON ECOTANK L355', 0x2e2e2f666f746f735f70726f647563746f732f3234303731322e6a706567, 'ESTADO BUENO'),
(64, 240713, 'HP LASERJET PRO MFP M225DW', 0x2e2e2f666f746f735f70726f647563746f732f3234303731332e6a706567, 'ESTADO BUENO'),
(65, 240714, 'CAJA FUERTE DE SEGURIDAD LUJAVI', 0x2e2e2f666f746f735f70726f647563746f732f3234303731342e6a706567, 'ESTADO BUENO'),
(66, 240715, 'TELÉFONO CONMUTADOR PARA PLANTA PANASONIC KX-T7730 EJECUTIVO COLOR NEGRO', 0x2e2e2f666f746f735f70726f647563746f732f3234303731352e6a706567, 'ESTADO BUENO'),
(67, 240716, 'MESA EN FORMICA BLANCA ESTRUCTURA METALICA NEGRA', 0x2e2e2f666f746f735f70726f647563746f732f3234303731362e6a706567, 'ESTADO BUENO'),
(68, 240717, 'CAJA METALICA DE SERVIDOR Y CABLEADO CON RUEDAS', 0x2e2e2f666f746f735f70726f647563746f732f3234303731372e6a706567, 'ESTADO BUENO'),
(69, 240718, 'PERCHERO EN MADERA RUSTICA COLOR NARUTAL DE 4 PUESTOS ', 0x2e2e2f666f746f735f70726f647563746f732f3234303731382e6a706567, 'ESTADO BUENO'),
(70, 240719, 'SAMSUNG GALAXY TAB A7 LITE BLANCO', 0x2e2e2f666f746f735f70726f647563746f732f3234303731392e6a706567, 'ESTADO BUENO'),
(71, 240720, 'CAMARA WEB FULL HD 1080P', 0x2e2e2f666f746f735f70726f647563746f732f3234303732302e6a706567, 'ESTADO BUENO'),
(72, 240721, 'STEREN  WEBCAM USB 2K ELITELINE', 0x2e2e2f666f746f735f70726f647563746f732f3234303732312e6a706567, 'ESTADO BUENO'),
(73, 240722, 'STEREN MICRÓFONO USB DE CONDENSADOR PARA COMPUTADORA MIC-550', 0x2e2e2f666f746f735f70726f647563746f732f3234303732322e6a706567, 'ESTADO BUENO'),
(74, 240722, 'STEREN MICRÓFONO USB DE CONDENSADOR PARA COMPUTADORA MIC-550', 0x2e2e2f666f746f735f70726f647563746f732f3234303732322e6a706567, 'ESTADO BUENO'),
(75, 240723, 'TELEFONO PANASONIC FIJO DE MESA ALAMBRICO TS500', 0x2e2e2f666f746f735f70726f647563746f732f3234303732332e6a706567, 'ESTADO BUENO'),
(76, 240725, 'LEXMANA DETECTOR DE BILLETES FALSOS', 0x2e2e2f666f746f735f70726f647563746f732f3234303732352e6a706567, 'ESTADO BUENO'),
(77, 240726, 'CTEL PROGRAM CONTROL TELEPHONE EXCHANGER', 0x2e2e2f666f746f735f70726f647563746f732f3234303732362e6a706567, ''),
(78, 240727, 'LAMINADORA PAVO A4 PIXMASTER ANTI-JAM', 0x2e2e2f666f746f735f70726f647563746f732f3234303732372e6a706567, 'ESTADO BUENO'),
(79, 240724, 'CELULAR XIAOMI REDMI A2 MODELO 23026RN54G', 0x2e2e2f666f746f735f70726f647563746f732f3234303732342e6a706567, 'ESTADO BUENO'),
(80, 240728, 'HDTV SPLITTER 4KX2K HDTV 1X2 NICOLS', 0x484454562053504c495454455220344b58324b204844545620315832204e49434f4c532e6a706567, 'ESTADO BUENO'),
(81, 240729, 'PC-V REGULADOR AUTOMÁTICO DE VOLTAGE NEW LINE', 0x50432d5620524547554c41444f52204155544f4dc3815449434f20444520564f4c54414745204e4557204c494e452e6a706567, 'ESTADO BUENO'),
(82, 240730, 'REGULADOR UNITEC PS-1200', 0x2e2e2f666f746f735f70726f647563746f732f3234303733302e6a706567, 'ESTADO BUENO'),
(83, 240731, 'BALANZA DIGITAL FWE ', 0x2e2e2f666f746f735f70726f647563746f732f3234303733312e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(84, 240732, 'HORNO ROTATORIO GM ', 0x2e2e2f666f746f735f70726f647563746f732f3234303733322e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(85, 240733, 'HORNO INDUSTRIAL ELÉCTRICO GM', 0x2e2e2f666f746f735f70726f647563746f732f3234303733332e6a706567, 'ESTADO BUENO'),
(86, 240734, 'CUARTO DE CRECIMIENTO', 0x2e2e2f666f746f735f70726f647563746f732f3234303733342e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(87, 240735, 'FREIDORA INDUSTRIAL', 0x2e2e2f666f746f735f70726f647563746f732f3234303733352e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(88, 240736, 'ESTUFA INDUSTRIAL', 0x2e2e2f666f746f735f70726f647563746f732f3234303733362e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(89, 240737, 'MESA METALICA PANADERIA', 0x2e2e2f666f746f735f70726f647563746f732f3234303733372e6a706567, 'ESTADO BUENO'),
(90, 240738, 'MESA ARTESA METALICA PANADERIA', 0x2e2e2f666f746f735f70726f647563746f732f3234303733382e6a706567, 'ESTADO BUENO'),
(91, 240739, 'PORTA BANDEJAS METALICA 20 PUESTOS', 0x2e2e2f666f746f735f70726f647563746f732f3234303733392e6a706567, 'ESTADO BUENO'),
(92, 240740, 'PORTA BANDEJAS METALICA 10 PUESTOS', 0x2e2e2f666f746f735f70726f647563746f732f3234303734302e6a706567, 'ESTADO BUENO'),
(93, 240741, 'PORTA BANDEJAS METALICA 14 PUESTOS', 0x2e2e2f666f746f735f70726f647563746f732f3234303734312e6a706567, 'ESTADO BUENO'),
(94, 240742, 'BALANZA MECÁNICA', 0x2e2e2f666f746f735f70726f647563746f732f3234303734322e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(95, 240743, 'CILINDRADORA PARA PANADERIA', 0x2e2e2f666f746f735f70726f647563746f732f3234303734332e6a706567, 'ESTADO BUENO'),
(96, 240744, 'CORTADORA PARA PANADERIA', 0x2e2e2f666f746f735f70726f647563746f732f3234303734342e6a706567, 'ESTADO BUENO'),
(97, 240745, 'LOCKER 6 PUESTOS METALICO', 0x4c4f434b455220362050554553544f53204d4554414c49434f2e6a706567, 'ESTADO BUENO'),
(98, 240746, 'NEVERA LG BEST CHOICE 2 PUERTAS', 0x2e2e2f666f746f735f70726f647563746f732f3234303734362e6a706567, 'ESTADO BUENO'),
(99, 240747, 'VITRINA VERTICAL PANORAMICA PARA PANADERIA', 0x2e2e2f666f746f735f70726f647563746f732f3234303734372e6a706567, 'ESTADO BUENO'),
(100, 240748, 'ESCRITORIO DE RECECPCIÓN EN FORMICA BLANCA Y PAÑO AZUL', 0x2e2e2f666f746f735f70726f647563746f732f3234303734382e6a706567, 'ESTADO BUENO'),
(101, 240749, 'MUEBLE DE ARCHIVO EN FORMICA NEGRA 4 PUERTAS DESLIZANTES', 0x2e2e2f666f746f735f70726f647563746f732f3234303734392e6a706567, 'ESTADO BUENO'),
(102, 240750, 'PERCHERO EN MADERA RUSTICA COLOR NARUTAL DE 6 PUESTOS', 0x2e2e2f666f746f735f70726f647563746f732f3234303735302e6a706567, 'ESTADO BUENO'),
(103, 240751, 'SOFA EN CUERO COLOR AZUL 3 PUESTOS BASE MADERA FORRADA CON 2 CONJINES COLOR NARANJA', 0x534f464120454e20435545524f20434f4c4f5220415a554c20332050554553544f532042415345204d414445524120464f525241444120434f4e203220434f4e4a494e455320434f4c4f52204e4152414e4a412e6a706567, 'ESTADO BUENO'),
(104, 240752, 'SOFA EN CUERO COLOR AZUL 1 PUESTO BASE MADERA FORRADA CON COJIN COLOR NARANJA', 0x2e2e2f666f746f735f70726f647563746f732f3234303735322e6a706567, 'ESTADO BUENO'),
(105, 240753, 'MESA DE CENTRO MADERA RUSTICA', 0x4d4553412044452043454e54524f204d414445524120525553544943412e6a706567, 'ESTADO BUENO'),
(106, 240754, 'GUANTE ANTI-CORTE HILO ACERO INOXIDABLE', 0x2e2e2f666f746f735f70726f647563746f732f3234303735342e6a706567, 'ESTADO BUENO'),
(107, 240755, 'CORTADORA DE TEXTILES JONTEX RSD-100', 0x2e2e2f666f746f735f70726f647563746f732f3234303735352e6a706567, 'ESTADO BUENO'),
(108, 240756, 'CORTADORA CIRCULAR FHS MODEL RSD-70', 0x2e2e2f666f746f735f70726f647563746f732f3234303735362e6a706567, 'ESTADO BUENO'),
(109, 240757, 'CORTADOR RECTO DE TELA DE CUCHILLO YAMATA CLASS CZD-3', 0x2e2e2f666f746f735f70726f647563746f732f3234303735372e6a706567, 'ESTADO BUENO'),
(110, 240758, 'MAQUINA DE COSER ZIG ZAG JONTEX JT-20U53/0801033', 0x2e2e2f666f746f735f70726f647563746f732f3234303735382e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(111, 240759, 'MAQUINA PLANA SIRUBA L818F-M1/15348123 ', 0x2e2e2f666f746f735f70726f647563746f732f3234303735392e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(112, 240760, 'MAQUINA FILETEADORA SIRUBA 505F1-04/9322374', 0x2e2e2f666f746f735f70726f647563746f732f3234303736302e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(113, 240761, 'MAQUINA FILETEADORA PEGASUS M732-38/8106926', 0x2e2e2f666f746f735f70726f647563746f732f3234303736312e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(114, 240763, 'MAQUINA PLANA SIRUBA L818F-M1/1305393 ', 0x2e2e2f666f746f735f70726f647563746f732f3234303736332e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(115, 240762, 'MAQUINA PLANA SIRUBA L818F-M1/2371965', 0x2e2e2f666f746f735f70726f647563746f732f3234303736322e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(116, 240764, 'MAQUINA 3 PASOS BROTHER LZ2-B854-3/C1602116', 0x2e2e2f666f746f735f70726f647563746f732f3234303736342e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(117, 240765, 'MAQUINA PLANA SIRUBA L818F-M1/2371964', 0x2e2e2f666f746f735f70726f647563746f732f3234303736352e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(118, 240766, 'MAQUINA ZIG ZAG SINGER 20U83/UO43705179', 0x2e2e2f666f746f735f70726f647563746f732f3234303736362e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(119, 240767, 'MAQUINA PLANA SIRUBA L818F-M1/1305690', 0x2e2e2f666f746f735f70726f647563746f732f3234303736372e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(120, 240768, 'MAQUINA PLANA JAKI JR6-28/70328441', 0x2e2e2f666f746f735f70726f647563746f732f3234303736382e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(121, 240769, 'MAQUINA PLANA TYPICAL GC6-18H/371200782', 0x2e2e2f666f746f735f70726f647563746f732f3234303736392e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(122, 240770, 'MAQUINA COLLARIN SIRUBA W222-356/0169862', 0x2e2e2f666f746f735f70726f647563746f732f3234303737302e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(123, 240771, 'MAQUINA FILETEADORA KINGTER KT757F/1508040049', 0x2e2e2f666f746f735f70726f647563746f732f3234303737312e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(124, 240772, 'MAQUINA PLANA ELECTRÓNICA KINGTER KT-9800D-4/1405260281', 0x2e2e2f666f746f735f70726f647563746f732f3234303737322e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(125, 240773, 'MAQUINA PLANA ELECTRÓNICA KINGTER KT-9620D-4H/1601110400', 0x2e2e2f666f746f735f70726f647563746f732f3234303737332e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(126, 240774, 'MAQUINA PLANA SIRUBA L818F-M1/1305689', 0x2e2e2f666f746f735f70726f647563746f732f3234303737342e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(127, 240775, 'MAQUINA PLANA SIRUBA L818F-M1/2371928', 0x4d415155494e4120504c414e4120534952554241204c383138462d4d31323337313932382e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(128, 240776, 'MAQUINA DOS AGUJAS SIRUBA T828-42-064ML/4432203', 0x2e2e2f666f746f735f70726f647563746f732f3234303737362e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(129, 240777, 'MAQUINA DOS AGUJAS SIRUBA T828-42-064ML/4432199', 0x2e2e2f666f746f735f70726f647563746f732f3234303737372e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(130, 240778, 'MAQUINA PLANA SIRUBA L818F-M1/1305984', 0x2e2e2f666f746f735f70726f647563746f732f3234303737382e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(131, 240779, 'MAQUINA PLANA SIRUBA L818F-M1/1305346', 0x2e2e2f666f746f735f70726f647563746f732f3234303737392e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(132, 240780, 'MAQUINA PLANA SIRUBA L818F-M1/1305361', 0x2e2e2f666f746f735f70726f647563746f732f3234303738302e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(133, 240781, 'MAQUINA PLANA JAKI JR6-28/70328472', 0x2e2e2f666f746f735f70726f647563746f732f3234303738312e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(134, 240782, 'MAQUINA FILETEADORA KAIXUAN KX757516M2-35/0810121', 0x2e2e2f666f746f735f70726f647563746f732f3234303738322e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(135, 240783, 'MAQUINA ENCAUCHADORA SIRUBA VC008/04085P', 0x2e2e2f666f746f735f70726f647563746f732f3234303738332e6a706567, 'EQUIPO ESPECIALIZADO, ESTADO BUENO'),
(136, 240784, 'PLANCHA SILVER STAR ES-300 SER NO. 232928', 0x2e2e2f666f746f735f70726f647563746f732f3234303738342e6a706567, 'ESTADO BUENO'),
(137, 240785, 'LOCKER 12 PUESTOS METALICO', 0x2e2e2f666f746f735f70726f647563746f732f3234303738352e6a706567, 'ESTADO BUENO'),
(138, 240786, 'VITRINA 3 NIVELES Y 2 CAJONES MADERA COLOR CARAMELO', 0x56495452494e412033204e4956454c4553205920322043414a4f4e4553204d414445524120434f4c4f5220434152414d454c4f2e6a706567, 'ESTADO BUENO'),
(139, 240787, 'ESPEJO MARCO DE MADERA COLOR WENGUE', 0x2e2e2f666f746f735f70726f647563746f732f3234303738372e6a706567, 'ESTADO BUENO'),
(140, 240788, 'TELEVISOR CHALLENGER 43\" PULGADAS FHD LED', 0x2e2e2f666f746f735f70726f647563746f732f3234303738382e6a706567, 'ESTADO BUENO'),
(141, 240789, 'TELEVISOR SONY COLOR NEGRO MODELO 48W607B', 0x54454c455649534f5220534f4e5920434f4c4f52204e4547524f204d4f44454c4f20343857363037422e6a706567, 'ESTADO BUENO'),
(142, 240790, 'TELEVISOR SAMSUNG MODELO UN40EH5300M', 0x2e2e2f666f746f735f70726f647563746f732f3234303739302e6a706567, 'ESTADO BUENO'),
(143, 20001, 'ABANICO DE TECHO', 0x2e2e2f666f746f735f70726f647563746f732f32303030312e, ''),
(144, 20002, 'ABANICO DE PARED', 0x2e2e2f666f746f735f70726f647563746f732f32303030322e, ''),
(145, 20003, 'ABRELATAS', 0x2e2e2f666f746f735f70726f647563746f732f32303030332e, ''),
(146, 20004, 'ABRELATAS REFORZADO', 0x2e2e2f666f746f735f70726f647563746f732f32303030342e, ''),
(147, 20005, 'AIRE Minisplit', 0x2e2e2f666f746f735f70726f647563746f732f32303030352e, ''),
(148, 20006, 'AIRE ACONDICIONADO', 0x2e2e2f666f746f735f70726f647563746f732f32303030362e, ''),
(149, 20007, 'ARCHIVADOR FLOTANTE', 0x2e2e2f666f746f735f70726f647563746f732f32303030372e, ''),
(150, 20008, 'ARCHIVADOR MADERA 2 PUESTOS', 0x2e2e2f666f746f735f70726f647563746f732f32303030382e, ''),
(151, 20009, 'ARCHIVADOR 4 PUESTOS', 0x2e2e2f666f746f735f70726f647563746f732f32303030392e, ''),
(152, 20010, 'ARTESA', 0x2e2e2f666f746f735f70726f647563746f732f32303031302e, ''),
(153, 20011, 'BAILARINA BASE DE MADERA CUBIERTA DE METAL', 0x2e2e2f666f746f735f70726f647563746f732f32303031312e, ''),
(154, 20012, 'BALDE', 0x2e2e2f666f746f735f70726f647563746f732f32303031322e, ''),
(155, 20013, 'BANDEJA', 0x2e2e2f666f746f735f70726f647563746f732f32303031332e, ''),
(156, 20014, 'BANQUILLO DE MADERA ', 0x2e2e2f666f746f735f70726f647563746f732f32303031342e, ''),
(157, 20016, 'BASCULA', 0x2e2e2f666f746f735f70726f647563746f732f32303031352e, ''),
(158, 20015, 'BARRA DE BAR', 0x2e2e2f666f746f735f70726f647563746f732f32303031362e, ''),
(159, 20017, 'BATIDOR MANUAL', 0x2e2e2f666f746f735f70726f647563746f732f32303031372e, ''),
(160, 20018, 'BATIDOR INDUSTRIAL', 0x2e2e2f666f746f735f70726f647563746f732f32303031382e, ''),
(161, 20019, 'BOQUILLA', 0x2e2e2f666f746f735f70726f647563746f732f32303031392e, ''),
(162, 20020, 'BOTIQUIN', 0x2e2e2f666f746f735f70726f647563746f732f32303032302e, ''),
(163, 20021, 'BOWL', 0x2e2e2f666f746f735f70726f647563746f732f32303032312e, ''),
(164, 20022, 'BROCHA', 0x2e2e2f666f746f735f70726f647563746f732f32303032322e, ''),
(165, 20023, 'CAJAS DE BOBINAS ', 0x2e2e2f666f746f735f70726f647563746f732f32303032332e, ''),
(166, 20024, 'CAJILLA DE SEGURIDAD ', 0x2e2e2f666f746f735f70726f647563746f732f32303032342e, ''),
(167, 20025, 'CALDERO', 0x2e2e2f666f746f735f70726f647563746f732f32303032352e, ''),
(168, 20026, 'CAMA', 0x2e2e2f666f746f735f70726f647563746f732f32303032362e, ''),
(169, 20027, 'CAMPANA EXTRACTORA ', 0x2e2e2f666f746f735f70726f647563746f732f32303032372e, ''),
(170, 20028, 'CERNIDOR HARINA', 0x2e2e2f666f746f735f70726f647563746f732f32303032382e, ''),
(171, 20029, 'CHAROLA PARA PIZZA ', 0x2e2e2f666f746f735f70726f647563746f732f32303032392e, ''),
(172, 20030, 'CILINDRADORA ', 0x2e2e2f666f746f735f70726f647563746f732f32303033302e, ''),
(173, 20031, 'CINTA METRICA', 0x2e2e2f666f746f735f70726f647563746f732f32303033312e, ''),
(174, 20032, 'CLOSET EN MADERA', 0x2e2e2f666f746f735f70726f647563746f732f32303033322e, ''),
(175, 20033, 'COCTELERA', 0x2e2e2f666f746f735f70726f647563746f732f32303033332e, ''),
(176, 20034, 'COLADOR', 0x2e2e2f666f746f735f70726f647563746f732f32303033342e, ''),
(177, 20035, 'COLCHON', 0x2e2e2f666f746f735f70726f647563746f732f32303033352e, ''),
(178, 20036, 'COMPUTADOR DE MESA ', 0x2e2e2f666f746f735f70726f647563746f732f32303033362e, ''),
(179, 20037, 'CONGELADOR', 0x2e2e2f666f746f735f70726f647563746f732f32303033372e, ''),
(180, 20038, 'COPA', 0x2e2e2f666f746f735f70726f647563746f732f32303033382e, ''),
(181, 20039, 'CORTADOR', 0x2e2e2f666f746f735f70726f647563746f732f32303033392e, ''),
(182, 20040, 'CORTINA', 0x2e2e2f666f746f735f70726f647563746f732f32303034302e, ''),
(183, 20041, 'CUARTO DE CRECIMIENTO', 0x2e2e2f666f746f735f70726f647563746f732f32303034312e, ''),
(184, 20042, 'CUCHARA', 0x2e2e2f666f746f735f70726f647563746f732f32303034322e, ''),
(185, 20043, 'CUCHILLO', 0x2e2e2f666f746f735f70726f647563746f732f32303034332e, ''),
(186, 20044, 'DESCORCHADOR', 0x2e2e2f666f746f735f70726f647563746f732f32303034342e, ''),
(187, 20045, 'DESTAPADOR', 0x2e2e2f666f746f735f70726f647563746f732f32303034352e, ''),
(188, 20046, 'DESTORNILLADOR', 0x2e2e2f666f746f735f70726f647563746f732f32303034362e, ''),
(189, 20047, 'DUBLET', 0x2e2e2f666f746f735f70726f647563746f732f32303034372e, ''),
(190, 20048, 'EMBUDO', 0x2e2e2f666f746f735f70726f647563746f732f32303034382e, ''),
(191, 20049, 'ESCUADRA EN MADERA ', 0x2e2e2f666f746f735f70726f647563746f732f32303034392e, ''),
(192, 20050, 'ESCURRIDORA', 0x2e2e2f666f746f735f70726f647563746f732f32303035302e, ''),
(193, 20051, 'ESPATULA', 0x2e2e2f666f746f735f70726f647563746f732f32303035312e, ''),
(194, 20052, 'ESTANTERIA', 0x2e2e2f666f746f735f70726f647563746f732f32303035322e, ''),
(195, 20053, 'ESTUCHE', 0x2e2e2f666f746f735f70726f647563746f732f32303035332e, ''),
(196, 20054, 'EXPRIMIDOR', 0x2e2e2f666f746f735f70726f647563746f732f32303035342e, ''),
(197, 20055, 'EXTINTOR', 0x2e2e2f666f746f735f70726f647563746f732f32303035352e, ''),
(198, 20056, 'EXTRACTOR', 0x2e2e2f666f746f735f70726f647563746f732f32303035362e, ''),
(199, 20057, 'FILTRO', 0x2e2e2f666f746f735f70726f647563746f732f32303035372e, ''),
(200, 20058, 'FORRO', 0x2e2e2f666f746f735f70726f647563746f732f32303035382e, ''),
(201, 20059, 'GRAMERA', 0x2e2e2f666f746f735f70726f647563746f732f32303035392e, ''),
(202, 20060, 'HIELERA}', 0x2e2e2f666f746f735f70726f647563746f732f32303036302e, ''),
(203, 20061, 'BORDADORA', 0x2e2e2f666f746f735f70726f647563746f732f32303036312e, ''),
(204, 20062, 'JARRA', 0x2e2e2f666f746f735f70726f647563746f732f32303036322e, ''),
(205, 20063, 'JUEGO DE LLAVES', 0x2e2e2f666f746f735f70726f647563746f732f32303036332e, ''),
(206, 20064, 'LAMPARA LED', 0x2e2e2f666f746f735f70726f647563746f732f32303036342e, ''),
(207, 20065, 'LICUADORA', 0x2e2e2f666f746f735f70726f647563746f732f32303036352e, ''),
(208, 20066, 'MEDIDOR', 0x2e2e2f666f746f735f70726f647563746f732f32303036362e, ''),
(209, 20067, 'MESON', 0x2e2e2f666f746f735f70726f647563746f732f32303036372e, ''),
(210, 20068, 'MEZCLADORA', 0x2e2e2f666f746f735f70726f647563746f732f32303036382e, ''),
(211, 20069, 'MOLDE', 0x2e2e2f666f746f735f70726f647563746f732f32303036392e, ''),
(212, 20070, 'MOLINO', 0x2e2e2f666f746f735f70726f647563746f732f32303037302e, ''),
(213, 20071, 'MOUSE', 0x2e2e2f666f746f735f70726f647563746f732f32303037312e, ''),
(214, 20072, 'NOCHERO', 0x2e2e2f666f746f735f70726f647563746f732f32303037322e, ''),
(215, 20073, 'OLLA DE PRESION', 0x2e2e2f666f746f735f70726f647563746f732f32303037332e, ''),
(216, 20074, 'PAILA EN ALUMINIO', 0x2e2e2f666f746f735f70726f647563746f732f32303037342e, ''),
(217, 20075, 'PALAS MEDIDORAS', 0x2e2e2f666f746f735f70726f647563746f732f32303037352e, ''),
(218, 20076, 'HERRAMIENTAS MTTO ', 0x2e2e2f666f746f735f70726f647563746f732f32303037362e, ''),
(219, 20077, 'MOLDES EN MADERA PARA ZAPATOS', 0x2e2e2f666f746f735f70726f647563746f732f32303037372e, ''),
(220, 20078, 'PELA PAPAS', 0x2e2e2f666f746f735f70726f647563746f732f32303037382e, ''),
(221, 20079, 'PICADORA', 0x2e2e2f666f746f735f70726f647563746f732f32303037392e, ''),
(222, 20080, 'PINZA', 0x2e2e2f666f746f735f70726f647563746f732f32303038302e, ''),
(223, 20081, 'PIMENTERO EN MADERA', 0x2e2e2f666f746f735f70726f647563746f732f32303038312e, ''),
(224, 20082, 'PLATO', 0x2e2e2f666f746f735f70726f647563746f732f32303038322e, ''),
(225, 20083, 'PLUMON EXTRA', 0x2e2e2f666f746f735f70726f647563746f732f32303038332e, ''),
(226, 20084, 'POCILLOS', 0x2e2e2f666f746f735f70726f647563746f732f32303038342e, ''),
(227, 20085, 'PONCHERA', 0x2e2e2f666f746f735f70726f647563746f732f32303038352e, ''),
(228, 20086, 'PORTA ESCOBA', 0x2e2e2f666f746f735f70726f647563746f732f32303038362e, ''),
(229, 20087, 'PROTECTOR DE ALMOHADA', 0x2e2e2f666f746f735f70726f647563746f732f32303038372e, ''),
(230, 20088, 'RAYADOR', 0x2e2e2f666f746f735f70726f647563746f732f32303038382e, ''),
(231, 20089, 'RECEPCION', 0x2e2e2f666f746f735f70726f647563746f732f32303038392e, ''),
(232, 20090, 'Reglas de modisteria', 0x2e2e2f666f746f735f70726f647563746f732f32303039302e, ''),
(233, 20091, 'RODILLO', 0x2e2e2f666f746f735f70726f647563746f732f32303039312e, ''),
(234, 20092, 'SAMOVARES', 0x2e2e2f666f746f735f70726f647563746f732f32303039322e, ''),
(235, 20093, 'SARTEN', 0x2e2e2f666f746f735f70726f647563746f732f32303039332e, ''),
(236, 20094, 'SEW KING ', 0x2e2e2f666f746f735f70726f647563746f732f32303039342e, ''),
(237, 20095, 'SOPORTE PARA ELEMENTOS DE ASEO ', 0x2e2e2f666f746f735f70726f647563746f732f32303039352e, ''),
(238, 20096, 'TABLA PARA CORTAR', 0x2e2e2f666f746f735f70726f647563746f732f32303039362e, ''),
(239, 20097, 'TANQUE', 0x2e2e2f666f746f735f70726f647563746f732f32303039372e, ''),
(240, 20098, 'TAPA', 0x2e2e2f666f746f735f70726f647563746f732f32303039382e, ''),
(241, 20099, 'TAZA', 0x2e2e2f666f746f735f70726f647563746f732f32303039392e, ''),
(242, 20100, 'TECLADO', 0x2e2e2f666f746f735f70726f647563746f732f32303130302e, ''),
(243, 20101, 'TENEDOR', 0x2e2e2f666f746f735f70726f647563746f732f32303130312e, ''),
(244, 20102, 'TIJERA', 0x2e2e2f666f746f735f70726f647563746f732f32303130322e, ''),
(245, 20103, 'UPS', 0x2e2e2f666f746f735f70726f647563746f732f32303130332e, ''),
(246, 20104, 'VASO LICUADORA', 0x2e2e2f666f746f735f70726f647563746f732f32303130342e, ''),
(247, 20105, 'VASO', 0x2e2e2f666f746f735f70726f647563746f732f32303130352e, ''),
(248, 250701, 'PERCHERO 7 PUESTOS DE MADERA COLOR WENGUE ', 0x2e2e2f666f746f735f70726f647563746f732f433234303830312e6a706567, 'ESTADO BUENO'),
(249, 250702, 'PORTATIL HP PROBOOK 455G1', 0x504f52544154494c2048502050524f424f4f4b2034353547312e6a706567, 'ESTADO BUENO, STICKER A UN COSTADO'),
(250, 250703, 'PORTATIL TOSHIBA SATELLITE L745-SP4251LL', 0x2e2e2f666f746f735f70726f647563746f732f3235303730332e6a706567, 'ESTADO BUENO'),
(251, 250704, 'PROYECTOR EPSON POWERLITE S18+', 0x2e2e2f666f746f735f70726f647563746f732f3235303730342e6a706567, 'ESTADO BUENO'),
(252, 250705, 'HIKVISION FACE RECOGNITION TERMINAL', 0x2e2e2f666f746f735f70726f647563746f732f3235303730352e6a706567, 'ESTADO BUENO'),
(253, 250706, 'MONITOR LG 20M38H-B 801NTGYE8863', 0x2e2e2f666f746f735f70726f647563746f732f3235303730362e6a706567, 'ESTADO BUENO'),
(254, 250707, 'MONITOR SAMSUNG 932NW LS19PENSF/XBM', 0x2e2e2f666f746f735f70726f647563746f732f3235303730372e6a706567, 'ESTADO BUENO'),
(255, 250708, 'PARLANTE SONIVOX', 0x2e2e2f666f746f735f70726f647563746f732f3235303730382e6a706567, 'ESTADO BUENO'),
(256, 250709, 'PARLANTE MEETION', 0x2e2e2f666f746f735f70726f647563746f732f3235303730392e6a706567, 'ESTADO BUENO'),
(257, 250710, 'MONITOR SAMSUNG S24C200BL', 0x2e2e2f666f746f735f70726f647563746f732f3235303731302e6a706567, 'ESTADO BUENO'),
(258, 250711, 'MONITOR SAMSUNG S24C200BL RECEPCIÓN', 0x2e2e2f666f746f735f70726f647563746f732f3235303731312e6a706567, 'ESTADO BUENO'),
(259, 250712, 'IMPRESORA CANON PIXMA G3110', 0x2e2e2f666f746f735f70726f647563746f732f3235303731322e6a706567, 'ESTADO BUENO'),
(260, 250713, 'MUEBLE DE IMPRESORA CON RUEDAS ESTRUCTURA EN MADERA Y METAL', 0x2e2e2f666f746f735f70726f647563746f732f3235303731332e6a706567, 'ESTADO BUENO'),
(261, 250714, 'TAJALAPIZ ELÉCTRICO X-ACTO', 0x2e2e2f666f746f735f70726f647563746f732f3235303731342e6a706567, 'ESTADO BUENO'),
(262, 250715, 'TECLADO MEETION', 0x2e2e2f666f746f735f70726f647563746f732f3235303731352e6a706567, 'ESTADO BUENO'),
(263, 250716, 'TORRE DELL OPTIPLEX 9020 BNXMDZ1', 0x2e2e2f666f746f735f70726f647563746f732f3235303731362e6a706567, 'ESTADO BUENO'),
(264, 250717, 'TECLADO GENIUS ', 0x2e2e2f666f746f735f70726f647563746f732f3235303731372e6a706567, 'ESTADO BUENO'),
(265, 250718, 'GRECAS Y REPUESTOS 110 V 500 WATIOS', 0x2e2e2f666f746f735f70726f647563746f732f3235303731382e6a706567, 'ESTADO BUENO'),
(266, 250719, 'TELEVISOR SAMSUNG LE-26B450 CON SOPORTE A PARED', 0x2e2e2f666f746f735f70726f647563746f732f3235303731392e6a706567, 'ESTADO BUENO'),
(267, 250720, 'MESA DE JUNTAS EN FORMICA', 0x2e2e2f666f746f735f70726f647563746f732f3235303732302e6a706567, 'ESTADO BUENO'),
(268, 250721, 'SILLA EJECUTIVA NEGRA SIN BRAZOS', 0x2e2e2f666f746f735f70726f647563746f732f3235303732312e6a706567, 'ESTADO BUENO'),
(269, 250722, 'CUADRO GRANDE MAPA MUNDI MARCO NEGRO', 0x2e2e2f666f746f735f70726f647563746f732f3235303732322e6a706567, 'ESTADO BUENO'),
(270, 250723, 'TABLERO EN VIDRIO', 0x2e2e2f666f746f735f70726f647563746f732f3235303732332e6a706567, 'ESTADO BUENO'),
(271, 250724, 'CUADRO DECORATIVO MARCO EN MADERA', 0x2e2e2f666f746f735f70726f647563746f732f3235303732342e6a706567, 'ESTADO BUENO'),
(272, 250725, 'TECLADO LENOVO', 0x2e2e2f666f746f735f70726f647563746f732f3235303732352e6a706567, 'ESTADO BUENO'),
(273, 250726, 'MESA REDONDA DE MADERA CON VIDRIO', 0x2e2e2f666f746f735f70726f647563746f732f3235303732362e6a706567, 'ESTADO BUENO'),
(274, 250727, 'SILLA DE MADERA COJIN DE CUERO', 0x2e2e2f666f746f735f70726f647563746f732f3235303732372e6a706567, 'ESTADO BUENO'),
(275, 250728, 'PUPITRE EN PLASTICO ESTRUCTURA METALICA NEGRA ASIENTO Y ESPALDAR EN AZUL BRAZO FIJO EN GRIS', 0x2e2e2f666f746f735f70726f647563746f732f3235303732382e6a706567, 'ESTADO BUENO'),
(276, 250729, 'MESA OVALADA EN MADERA NEGRA', 0x2e2e2f666f746f735f70726f647563746f732f3235303732392e6a706567, 'ESTADO BUENO'),
(277, 250730, 'ESCRITORIO EN ESTRUCTURA METALICA NEGRA 3 CAJONES ', 0x2e2e2f666f746f735f70726f647563746f732f3235303733302e6a706567, 'ESTADO BUENO'),
(278, 250731, 'SILLA INTERLOCUTORA ESTRUCTURA METALICA ASIENTO Y ESPALDAR NEGRO', 0x2e2e2f666f746f735f70726f647563746f732f3235303733312e6a706567, 'ESTADO BUENO'),
(279, 250732, 'TELEVISOR CHALLENGER CON SOPORTE A LA PARED', 0x2e2e2f666f746f735f70726f647563746f732f3235303733322e6a706567, 'ESTADO BUENO'),
(280, 250733, 'ESPEJO MARCO DE MADERA', 0x2e2e2f666f746f735f70726f647563746f732f3235303733332e6a706567, 'ESTADO BUENO'),
(281, 250734, 'ESPEJO AUXILIAR MARCO DE MADERA', 0x2e2e2f666f746f735f70726f647563746f732f3235303733342e6a706567, 'ESTADO BUENO'),
(282, 250735, 'ARMARIO EN FORMICA NEGRO', 0x2e2e2f666f746f735f70726f647563746f732f3235303733352e6a706567, 'ESTADO BUENO'),
(283, 250736, 'SILLÓN TAPIZADO COLOR AZUL', 0x2e2e2f666f746f735f70726f647563746f732f3235303733362e6a706567, 'ESTADO BUENO '),
(284, 250737, 'SOFÁ TAPIZADO COLOR AZUL', 0x2e2e2f666f746f735f70726f647563746f732f3235303733372e6a706567, 'ESTADO BUENO'),
(285, 250738, 'IMPRESORA MULTIFUNCIÓN HP LASERJET PRO SERIE CM1415', 0x494d505245534f5241204d554c544946554e4349c3934e204850204c415345524a45542050524f20534552494520434d313431352e6a706567, 'ESTADO NO FUNCIONAL'),
(286, 250739, 'VITRINA EN VIDRIO VERTICAL ', 0x2e2e2f666f746f735f70726f647563746f732f3235303733392e6a706567, 'ESTADO BUENO'),
(287, 250740, 'TABLERO ACRÍLICO CON TRIPODE', 0x2e2e2f666f746f735f70726f647563746f732f3235303734302e6a706567, 'ESTADO BUENO'),
(288, 250741, 'MONITOR HP V190', 0x2e2e2f666f746f735f70726f647563746f732f3235303734312e6a706567, 'ESTADO BUENO'),
(289, 250742, 'MONITOR LG 22MK400H-B 101NTAB01896', 0x2e2e2f666f746f735f70726f647563746f732f3235303734322e6a706567, 'ESTADO BUENO'),
(290, 250743, 'TORRE HP COMPAQ DC5700 MICROTOWER MXJ73502GG', 0x2e2e2f666f746f735f70726f647563746f732f3235303734332e6a706567, 'ESTADO BUENO'),
(291, 250744, 'MUEBLE ARCHIVADOR EN FORMICA NEGRO', 0x2e2e2f666f746f735f70726f647563746f732f3235303734342e6a706567, 'ESTADO BUENO'),
(292, 250745, 'SILLA TANDEM 3 PUESTOS', 0x2e2e2f666f746f735f70726f647563746f732f3235303734352e6a706567, 'ESTADO BUENO'),
(293, 250746, 'SILLA DE OFICINA AZUL CON RUEDAS', 0x2e2e2f666f746f735f70726f647563746f732f3235303734362e6a706567, 'ESTADO BUENO'),
(294, 250747, 'JARDINERA ACANALADA GRIS', 0x2e2e2f666f746f735f70726f647563746f732f3235303734372e6a706567, 'ESTADO BUENO'),
(295, 250748, 'MESA DE CENTRO EN MADERA', 0x2e2e2f666f746f735f70726f647563746f732f3235303734382e6a706567, 'ESTADO BUENO'),
(296, 250749, 'CAMILLA E INMOVILIZADOR DE CABEZA', 0x2e2e2f666f746f735f70726f647563746f732f3235303734392e6a706567, 'ESTADO BUENO'),
(297, 250750, 'PORTATIL HP PAVILION RTL8723BE', 0x2e2e2f666f746f735f70726f647563746f732f3235303735302e6a706567, 'ESTADO BUENO'),
(298, 250751, 'MOUSE MEETION', 0x2e2e2f666f746f735f70726f647563746f732f3235303735312e6a706567, 'ESTADO BUENO'),
(299, 250752, 'IMPRESORA HP LASERJET P1006', 0x494d505245534f5241204850204c415345524a45542050313030362e6a706567, 'ESTADO BUENO'),
(300, 250753, 'MICROONDAS WHIRLPOOL ', 0x2e2e2f666f746f735f70726f647563746f732f3235303735332e6a706567, 'ESTADO BUENO'),
(301, 250754, 'BASE REFRIGERANTE CON VENTILADOR', 0x2e2e2f666f746f735f70726f647563746f732f3235303735342e6a706567, 'ESTADO BUENO'),
(302, 250755, 'SILLA EJECUTIVA NEGRA CON BRAZOS', 0x2e2e2f666f746f735f70726f647563746f732f3235303735352e6a706567, 'ESTADO BUENO'),
(303, 250756, 'ARCHIVADOR PEQUEÑO EN FORMICA NEGRA 2 CAJONES', 0x2e2e2f666f746f735f70726f647563746f732f3235303735362e6a706567, 'ESTADO BUENO'),
(304, 250757, 'GUILLOTINA METALICA PARA PAPEL B4 ', 0x2e2e2f666f746f735f70726f647563746f732f3235303735372e6a706567, 'ESTADO BUENO'),
(305, 250758, 'CAJA MENOR CON CLAVE', 0x2e2e2f666f746f735f70726f647563746f732f3235303735382e6a706567, 'ESTADO BUENO'),
(306, 250759, 'PUPITRE CON ASIENTO Y ESPALDAR COLOR NEGRO', 0x2e2e2f666f746f735f70726f647563746f732f3235303735392e6a706567, 'ESTADO BUENO'),
(307, 250760, 'MATERA NEGRA CON TRONCO DE LA FELICIDAD', 0x2e2e2f666f746f735f70726f647563746f732f3235303736302e6a706567, 'ESTADO BUENO'),
(308, 250761, 'MESA EN ESTRUCTURA METALICA NEGRA Y MADERA OSCURA ', 0x2e2e2f666f746f735f70726f647563746f732f3235303736312e6a706567, 'ESTADO BUENO'),
(309, 250762, 'CANECA REDONDA COLOR GRIS', 0x2e2e2f666f746f735f70726f647563746f732f3235303736322e6a706567, 'ESTADO BUENO'),
(310, 250763, 'CUADRO LOGO CONECTA', 0x2e2e2f666f746f735f70726f647563746f732f3235303736332e6a706567, 'ESTADO BUENO'),
(311, 250764, 'MATERA NEGRA CON BROMELIA', 0x2e2e2f666f746f735f70726f647563746f732f3235303736342e6a706567, 'ESTADO BUENO'),
(312, 250765, 'MATERA NEGRA SIN PLANTA', 0x2e2e2f666f746f735f70726f647563746f732f3235303736352e6a706567, 'ESTADO BUENO'),
(313, 250766, 'MATERA NEGRA CON PLANTA DEL DINERO', 0x2e2e2f666f746f735f70726f647563746f732f3235303736362e6a706567, 'ESTADO BUENO'),
(314, 250767, 'MATERA NEGRA CON NEPHROLEPIS ', 0x2e2e2f666f746f735f70726f647563746f732f3235303736372e6a706567, 'ESTADO BUENO'),
(315, 250768, 'MATERA NEGRA CON DIEFFENBACHIA', 0x2e2e2f666f746f735f70726f647563746f732f3235303736382e6a706567, 'ESTADO BUENO'),
(316, 250769, 'MATERA NEGRA CON PLANTA BILLETES', 0x2e2e2f666f746f735f70726f647563746f732f3235303736392e6a706567, 'ESTADO BUENO'),
(317, 250770, 'MATERA NEGRA CON PINO', 0x2e2e2f666f746f735f70726f647563746f732f3235303737302e6a706567, 'ESTADO BUENO'),
(318, 250771, 'MATERA NEGRA CON DRACAENA', 0x2e2e2f666f746f735f70726f647563746f732f3235303737312e6a706567, 'ESTADO BUENO'),
(319, 250772, 'MUEBLE RECEPCIÓN CON ARCHIVADOR Y DILATACIONES EN FORMICA ALUMINIZADA', 0x2e2e2f666f746f735f70726f647563746f732f3235303737322e6a706567, 'ESTADO BUENO'),
(320, 250773, 'AVISO EN ACRILICO PRINCIPAL CONECTA ', 0x2e2e2f666f746f735f70726f647563746f732f3235303737332e6a706567, 'ESTADO BUENO'),
(321, 250774, 'AVISO EN ACRILICO PRINCIAL CONVIVENTIA ', 0x2e2e2f666f746f735f70726f647563746f732f3235303737342e6a706567, 'ESTADO BUENO'),
(322, 250775, 'PORTATIL HP 15-DA2027LA RTL8821CE', 0x2e2e2f666f746f735f70726f647563746f732f3235303737352e6a706567, 'ESTADO BUENO'),
(323, 250776, 'ESCRITORIO EN MADERA RUSTICA CON 7 CAJONES COLOR NATURAL CON VIDRIO', 0x2e2e2f666f746f735f70726f647563746f732f3235303737362e6a706567, 'ESTADO BUENO'),
(324, 250777, 'MATERA NEGRA PEQUEÑA SANSEVIERIA ', 0x2e2e2f666f746f735f70726f647563746f732f3235303737372e6a706567, 'ESTADO BUENO'),
(325, 250778, 'CANECA VAIVEN NEGRA', 0x2e2e2f666f746f735f70726f647563746f732f3235303737382e6a706567, 'ESTADO BUENO'),
(326, 250779, 'TERMO BOMBA EN ACERO HOME ELEMENTS', 0x2e2e2f666f746f735f70726f647563746f732f3235303737392e6a706567, 'ESTADO BUENO'),
(327, 250780, 'SILLA RIMAX SIN BRAZOS BLANCA', 0x2e2e2f666f746f735f70726f647563746f732f3235303738302e6a706567, 'ESTADO BUENO'),
(328, 250781, 'AFICHE EN ACRILICO VERSICULO BIBLICO CONVIVENTIA', 0x2e2e2f666f746f735f70726f647563746f732f3235303738312e6a706567, 'ESTADO BUENO'),
(329, 250783, 'ESTUFA ELECTRICA 1 PUESTO HACEB', 0x2e2e2f666f746f735f70726f647563746f732f3235303738332e6a706567, 'ESTADO BUENO'),
(330, 250784, 'PARRILLA/BRASERO ASADOR A CARBÓN DESARMABLE', 0x2e2e2f666f746f735f70726f647563746f732f3235303738342e6a706567, 'ESTADO BUENO'),
(331, 250785, 'CELULAR MOTOROLA E13 BLANCO', 0x2e2e2f666f746f735f70726f647563746f732f3235303738352e6a706567, 'ESTADO BUENO'),
(332, 250786, 'LENOVO S400Z ALL IN ONE 1S10HB0054LSP901JHB2', 0x4c454e4f564f20533430305a20414c4c20494e204f4e4520315331304842303035344c53503930314a4842322e6a706567, 'ESTADO BUENO'),
(333, 250787, 'LENOVO S400Z ALL IN ONE 1S10HB0054LSP901JGPV', 0x2e2e2f666f746f735f70726f647563746f732f3235303738372e6a706567, 'ESTADO BUENO'),
(334, 250788, 'LENOVO S400Z ALL IN ONE 1S10HB0054LSP901JGHD', 0x2e2e2f666f746f735f70726f647563746f732f3235303738382e6a706567, 'ESTADO BUENO'),
(335, 250789, 'LENOVO S400Z ALL IN ONE 1S10HB0054LSP901JGSL', 0x2e2e2f666f746f735f70726f647563746f732f3235303738392e6a706567, 'ESTADO BUENO'),
(336, 250790, 'PORTATIL HP RTL8723BENF TX2-RTL8723BE', 0x2e2e2f666f746f735f70726f647563746f732f3235303739302e6a706567, 'ESTADO BUENO'),
(337, 250791, 'CELULAR SAMSUNG GALAXY A10S AZUL', 0x2e2e2f666f746f735f70726f647563746f732f3235303739312e6a706567, 'ESTADO BUENO'),
(338, 250792, 'ESCRITORIO EN VIDRIO CON ARCHIVADOR 3 CAJONES', 0x2e2e2f666f746f735f70726f647563746f732f3235303739322e6a706567, 'ESTADO BUENO'),
(339, 250794, 'MONITOR HP S1933 CNC044NXCW', 0x2e2e2f666f746f735f70726f647563746f732f3235303739342e6a706567, 'ESTADO BUENO'),
(340, 250793, 'ARCHIVADOR EN VIDRIO ESTRUCTURA METALICA NEGRA', 0x2e2e2f666f746f735f70726f647563746f732f3235303739332e6a706567, 'ESTADO BUENO'),
(341, 250795, 'PERCHERO EN METAL NEGRO 6 PUESTOS', 0x2e2e2f666f746f735f70726f647563746f732f3235303739352e6a706567, 'ESTADO BUENO'),
(342, 250796, 'SILLA DE OFICINA ROJA CON RUEDAS', 0x2e2e2f666f746f735f70726f647563746f732f3235303739362e6a706567, 'ESTADO BUENO'),
(343, 250797, 'TECLADO HP ', 0x2e2e2f666f746f735f70726f647563746f732f3235303739372e6a706567, 'ESTADO BUENO'),
(344, 250798, 'TORRE HP PRO HEWLETT PACKARD MXL05118NP', 0x2e2e2f666f746f735f70726f647563746f732f3235303739382e6a706567, 'ESTADO BUENO'),
(345, 250799, 'PORTATIL DELL VOSTRO 3405 DP/N PRNGC A02', 0x2e2e2f666f746f735f70726f647563746f732f3235303739392e6a706567, 'ESTADO BUENO'),
(346, 250800, 'CELULAR GALAXY S4 NEGRO', 0x2e2e2f666f746f735f70726f647563746f732f3235303830302e6a706567, 'ESTADO NO FUNCIONAL'),
(347, 250801, 'TORRE DELL OPTIPLEX 9020 BNHPDZ1', 0x2e2e2f666f746f735f70726f647563746f732f3235303830312e6a706567, 'ESTADO BUENO'),
(348, 250802, 'TECLADO GENIUS PRO', 0x2e2e2f666f746f735f70726f647563746f732f3235303830322e6a706567, 'ESTADO BUENO'),
(349, 240791, 'PORTATIL DELL VOSTRO 3405 MODEL: P132G MFGYR:2021 ST:3TGS3G3', 0x504f52544154494c2044454c4c20564f5354524f2033343035204d4f44454c205031333247204d4647595232303231205354335447533347332e6a706567, 'ESTADO BUENO'),
(350, 240792, 'PORTATIL DELL VOSTRO 3405 MODEL: P132G MFGYR:2021 ST:F0BSXF3', 0x2e2e2f666f746f735f70726f647563746f732f3234303739322e6a706567, 'ESTADO BUENO'),
(351, 240793, 'PORTATIL DELL VOSTRO 3405 MODEL: P132G MFGYR:2021 ST:G8LX3G3', 0x2e2e2f666f746f735f70726f647563746f732f3234303739332e6a706567, 'ESTADO BUENO'),
(352, 240794, 'PORTATIL DELL VOSTRO 3405 MODEL: P132G MFGYR:2023 ST:63T1BX3', 0x504f52544154494c2044454c4c20564f5354524f2033343035204d4f44454c205031333247204d4647595232303233205354363354314258332e6a706567, 'ESTADO BUENO'),
(353, 240795, 'PORTATIL HP PROBOOK SERIAL NUMBER 2CE34810JD', 0x2e2e2f666f746f735f70726f647563746f732f3234303739352e6a706567, 'ESTADO BUENO'),
(354, 240796, 'PORTATIL HP PROBOOK SERIAL NUMBER CND5042R9H', 0x2e2e2f666f746f735f70726f647563746f732f3234303739362e6a706567, 'ESTADO BUENO'),
(355, 240797, 'PORTATIL ASUS NOTEBOOK PC MODEL: P1412CE SERIAL NUMBER N7NXCV19D66730C', 0x2e2e2f666f746f735f70726f647563746f732f3234303739372e6a706567, 'ESTADO BUENO'),
(356, 240798, 'ESPEJO MARCO DE MADERA COLOR NATURAL', 0x2e2e2f666f746f735f70726f647563746f732f3234303739382e6a7067, 'ESTADO BUENO'),
(357, 240799, 'ESPEJO MARCO DE MADERA COLOR NATURAL 3 DIVISIONES', 0x2e2e2f666f746f735f70726f647563746f732f3234303739392e6a7067, 'ESTADO BUENO'),
(358, 240800, 'MESA EN MDF EMPOTRADA A LA PARED CON UN CAJON COLOR AZUL ', 0x2e2e2f666f746f735f70726f647563746f732f3234303830302e6a7067, 'ESTADO FUNCIONAL'),
(359, 2407801, 'MESA AUXILIAR METALICA 2 NIVELES', 0x2e2e2f666f746f735f70726f647563746f732f323430373830312e6a7067, 'ESTADO BUENO'),
(360, 240801, 'SILLA DE PELUQUERIA CON RUEDAS EN COJINERIA DE CUERO COLOR AZUL', 0x2e2e2f666f746f735f70726f647563746f732f3234303830312e6a7067, 'ESTADO BUENO'),
(361, 240802, 'MESA AUXILIAR EN MDF CON UN CAJON COLOR AZUL', 0x2e2e2f666f746f735f70726f647563746f732f3234303830322e6a7067, 'ESTADO BUENO'),
(362, 240803, 'SILLA AUXILIAR EN ESTRUCTURA METALICA NEGRA EN COJINERIA DE CUERO COLOR AZUL', 0x2e2e2f666f746f735f70726f647563746f732f3234303830332e6a7067, 'ESTADO BUENO'),
(363, 240804, 'SILLA PARA PEDICURE EN ESTRUCTURA METALICA NEGRA EN COJINERIA DE CUERO COLOR AZUL', 0x2e2e2f666f746f735f70726f647563746f732f3234303830342e6a7067, 'ESTADO BUENO'),
(364, 240805, 'ESTERILIZADOR U.V. FALCON 2004 BOX', 0x2e2e2f666f746f735f70726f647563746f732f3234303830352e6a7067, 'ESTADO BUENO'),
(365, 240806, 'CABEZA DE MANIQUI PARA PRACTICA', 0x2e2e2f666f746f735f70726f647563746f732f3234303830362e6a7067, 'ESTADO BUENO'),
(366, 240807, 'SILLA LAVA CABELLO EN PLASTICO NEGRA', 0x2e2e2f666f746f735f70726f647563746f732f3234303830372e6a7067, 'ESTADO BUENO'),
(367, 240808, 'VITRINA Y MUEBLE DE VENTA DE PRODUCTOS DE PELUQUERIA EN MDF', 0x2e2e2f666f746f735f70726f647563746f732f3234303830382e6a7067, 'ESTADO FUNCIONAL'),
(368, 240809, 'REVISTERO EN MDF', 0x2e2e2f666f746f735f70726f647563746f732f3234303830392e6a7067, 'ESTADO BUENO'),
(369, 240810, 'SILLA TANDEM 4 PUESTOS CUERO AZUL', 0x2e2e2f666f746f735f70726f647563746f732f3234303831302e6a7067, 'ESTADO BUENO'),
(370, 250803, 'MESA DE VIDRIO REDONDA CON ESTRUCTURA METALICA', 0x2e2e2f666f746f735f70726f647563746f732f3235303830332e6a7067, 'ESTADO BUENO'),
(371, 240811, 'MONITOR HP V193B L4S23A SERIAL NUMBER 3CQ5322P8H', 0x4d4f4e49544f52204850205631393342204c34533233412053455249414c204e554d42455220334351353332325038482e6a7067, 'ESTADO BUENO'),
(372, 240812, 'TORRE HP PRODESK 400 G2.5 SERIAL NUMBER MXL5410KN4', 0x2e2e2f666f746f735f70726f647563746f732f3234303831322e6a7067, 'ESTADO BUENO'),
(373, 115, 'SILLA', '', 'PRUEBA'),
(374, 10, 'CLOSET O ARMARIO ', 0x2e2e2f666f746f735f70726f647563746f732f303130202e6a7067, ''),
(375, 250782, 'TORRE LENOVO 1S7269D9SMJKAV51', 0x2e2e2f666f746f735f70726f647563746f732f3235303738322e6a706567, 'ESTADO BUENO'),
(376, 240813, 'CONSOLA DE SONIDO YAMAHA MAXING CONSOLE MG16/4', 0x2e2e2f666f746f735f70726f647563746f732f3234303831332e6a706567, 'ESTADO BUENO'),
(377, 240814, 'ULTRA DRIVE PRO -PROFESSIONAL LOUDSPEAKER MANAGEMENT SYSTEM MODEL DCX2496', 0x2e2e2f666f746f735f70726f647563746f732f3234303831342e6a706567, 'ESTADO BUENO'),
(378, 240815, 'DIVIDI FREE HDMI MARCA LG COLOR NEGRO REF HT805', 0x44495649444920465245452048444d49204d41524341204c4720434f4c4f52204e4547524f205245462048543830352e6a706567, 'ESTADO BUENO'),
(379, 240816, 'BAFLE DE SONIDO COLOR NEGRO', 0x2e2e2f666f746f735f70726f647563746f732f3234303831362e6a706567, 'ESTADO BUENO'),
(380, 240817, 'MINIBAFLES LG COLOR NEGRO', 0x2e2e2f666f746f735f70726f647563746f732f3234303831372e6a706567, 'ESTADO BUENO'),
(381, 240818, 'TELEVISOR SAMSUNG CRYSTAL 70\" AU7000', 0x2e2e2f666f746f735f70726f647563746f732f3234303831382e6a706567, 'ESTADO BUENO'),
(382, 240819, 'GRECA AGUILA 30 TINTOS CHUPA 3S', 0x2e2e2f666f746f735f70726f647563746f732f3234303831392e6a706567, 'ESTADO BUENO'),
(383, 240820, 'ESTUFA ELECTRICA HACEB 2 PUESTOS', 0x2e2e2f666f746f735f70726f647563746f732f3234303832302e6a706567, 'ESTADO BUENO'),
(384, 240821, 'SILLA INTERLOCUTORA ESTRUCTURA NEGRA METALICA CON COJIN DE CUERO AZUL', 0x2e2e2f666f746f735f70726f647563746f732f3234303832312e6a706567, 'ESTADO BUENO'),
(385, 240822, 'PUPITRE EN ESTRUCTURA METALICA NEGRA ASIENTO EN AZUL BRAZO FIJO EN BLANCO', 0x2e2e2f666f746f735f70726f647563746f732f3234303832322e6a706567, 'ESTADO BUENO'),
(386, 240823, 'PUPITRE EN ESTRUCTURA METALICA NEGRA ESPALDAR Y ASIENTO EN AZUL BRAZO FIJO EN GRIS', 0x2e2e2f666f746f735f70726f647563746f732f3234303832332e6a706567, 'ESTADO BUENO'),
(387, 240824, 'SILLA METALICA PARA EXTERIORES', 0x2e2e2f666f746f735f70726f647563746f732f3234303832342e6a706567, 'ESTADO BUENO'),
(388, 240825, 'SILLA RIMAX BLANCA', 0x2e2e2f666f746f735f70726f647563746f732f3234303832352e6a706567, 'ESTADO BUENO'),
(389, 240826, 'SILLA RIMAX VERDE', 0x2e2e2f666f746f735f70726f647563746f732f3234303832362e6a706567, 'ESTADO BUENO'),
(390, 240827, 'SILLA METALICA COJINERIA AZUL', 0x2e2e2f666f746f735f70726f647563746f732f3234303832372e6a706567, 'ESTADO BUENO'),
(391, 240828, 'SILLA METALICA CON TRAMADO', 0x2e2e2f666f746f735f70726f647563746f732f3234303832382e6a706567, 'ESTADO BUENO'),
(392, 240829, 'MESA METALICA CON TRAMADO', 0x2e2e2f666f746f735f70726f647563746f732f3234303832392e6a706567, 'ESTADO BUENO'),
(393, 240830, 'MICROONDAS HACEB BLANCO', 0x2e2e2f666f746f735f70726f647563746f732f3234303833302e6a706567, 'ESTADO BUENO'),
(394, 240831, 'MESA EN MDF FORMA DE TRAPEZOIDE', 0x2e2e2f666f746f735f70726f647563746f732f3234303833312e6a706567, 'ESTADO BUENO'),
(395, 240832, 'ESCRITORIO EN MDF ', 0x2e2e2f666f746f735f70726f647563746f732f3234303833322e6a706567, 'ESTADO BUENO'),
(396, 240833, 'SILLA INTERLOCUTORA ESPALDAR Y ASIENTO EN PLASTICO AZUL', 0x2e2e2f666f746f735f70726f647563746f732f3234303833332e6a706567, 'ESTADO BUENO'),
(397, 240834, 'SILLA INTERLOCUTORA ESPALDAR Y ASIENTO EN COJINERIA AZUL', 0x2e2e2f666f746f735f70726f647563746f732f3234303833342e6a706567, 'ESTADO BUENO'),
(398, 240835, 'SILLA INTERLOCUTORA COJINERIA AZUL SALA DE JUNTAS', 0x53494c4c4120494e5445524c4f4355544f524120434f4a494e4552494120415a554c2053414c41204445204a554e5441532e6a706567, 'ESTADO BUENO'),
(399, 0, 'OLLETA CHOCOLATERA EN ACERO INOXIDABLE EXTERIOR NARANJA ', 0x576861747341707020496d61676520323032352d30332d31322061742031312e32342e343720414d2e6a706567, ''),
(400, 0, 'CASEROLA PEQUEÑA CON TAPA', 0x576861747341707020496d61676520323032352d30332d31322061742031312e32352e323120414d2e6a706567, ''),
(401, 0, 'OLLA PEQUEÑA EN ACERO INOXIDABLE CON TAPA', 0x576861747341707020496d61676520323032352d30332d31322061742031312e32352e353220414d2e6a706567, ''),
(402, 0, 'RECIPIENTE PLASTICO PARA GUARDAR EL CAFÉ ', 0x576861747341707020496d61676520323032352d30332d31322061742031312e32362e333220414d2e6a706567, ''),
(403, 0, 'OLLA GRIS CON TAPA', 0x576861747341707020496d61676520323032352d30332d31322061742031312e33352e323320414d2e6a706567, ''),
(404, 0, 'CANECA REDONDA COLOR AZUL ', '', ''),
(405, 0, 'SILLA EJECUTIVA EN CUERO CON RUEDAS NEGRA CON POSA BRAZOS ', 0x53494c4c412e6a706567, ''),
(406, 0, 'ARCHIVADOR METALICO DOS PUERTAS- COLOR NEGRO ', 0x41524348495641444f522e6a706567, ''),
(407, 0, 'MOUSE INALAMBRICO GENIUS', 0x4d4f55534520494e414c414d425249434f2e6a706567, ''),
(408, 0, 'CÁMARA INSTANTÁNEA FUJIFILM', 0x2e2e2f666f746f735f70726f647563746f732f2e6a706567, ''),
(409, 88, 'SET DE MICRÓFONOS INALÁMBRICOS', 0x2e2e2f666f746f735f70726f647563746f732f38382e6a706567, '2 MICRÓFONOS'),
(410, 0, 'TABLERO DE CORCHO MARCO DE MADERA', 0x5441424c45524f4f2e6a706567, ''),
(411, 0, 'TECLADO GENIUS MODEL KB-06XE', 0x5445434c41444f2e6a706567, ''),
(412, 0, 'MESA EN FORMICA  MADERA ESTRUCTURA METALICA NEGRA', 0x2e2e2f666f746f735f70726f647563746f732f2e6a706567, ''),
(413, 2025, 'SILLA MODERNA', 0x2e2e2f666f746f735f70726f647563746f732f323032352e6a7067, 'POR REVISION '),
(414, 2026, 'MESA MODERNA', 0x2e2e2f666f746f735f70726f647563746f732f323032362e6a7067, 'EN REVISION');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados`
--

CREATE TABLE `empleados` (
  `id_empleado` int(11) NOT NULL,
  `cedula` int(12) NOT NULL,
  `nombres` text CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  `cargo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  `area` text CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  `estado` tinyint(4) NOT NULL,
  `id_sede` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `empleados`
--

INSERT INTO `empleados` (`id_empleado`, `cedula`, `nombres`, `cargo`, `area`, `estado`, `id_sede`) VALUES
(1, 51983375, 'AIDA RUTH RIVERA GARZON', 'GERENTE ADMINISTRATIVO Y FINANCIERO', 'ADMINISTRACION', 1, 1),
(2, 1023886670, 'ANDREA DEL PILAR PASTRAN MORENO', 'PSICOLOGO', 'FOCO FAMILIA Y LIDERAZGO', 1, 1),
(3, 1024523621, 'ANGELA YADIRA HUESO GONZALEZ', 'CONTADOR', 'GAF DIRECCIÓN CONTABLE', 1, 1),
(4, 52252911, 'ANGELICA MARIA CASTAÑEDA VALDERRAMA', 'GERENTE DE COOPERACION Y RELACIONAMIENTO', 'ADMINISTRACION', 1, 1),
(5, 1013623971, 'BRIYITH ZULAY PAEZ PARRA', 'COORDINADOR FINANCIERO', 'GAF DIRECCIÓN FINANCIERA', 1, 1),
(6, 79910072, 'CARLOS ANTONIO FIGUEROA CAICEDO', 'OFICIAL DE PROGRAMA- DESARROLLO INTEGRAL, FAMILIA Y LIDERAZGO', 'ADMINISTRACION', 1, 1),
(7, 79760733, 'CARLOS ANTONIO PINZON DAVILA', 'CONDUCTOR', 'ADMINISTRACION', 1, 1),
(8, 52457968, 'CARMEN YAMILE GONZALEZ', 'SERVICIOS GENERALES', 'ADMINISTRACION', 1, 1),
(9, 1126123647, 'DARWIN JOSE JIMENEZ CHAVEZ', 'COORDINADOR DE TECNOLOGIA DE LA INFORMACION', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 1),
(10, 52916199, 'DAYSI ANGELICA SARMIENTO LADINO', 'COORDINADOR DE SEGURIDAD Y SALUD EN EL TRABAJO', 'ADMINISTRACION', 0, 1),
(11, 52520518, 'DIANA ROCIO PI?EROS PARRA', 'OFICIAL ED PROGRAMA  - ATENCION HUMANITARIA', 'ADMINISTRACION', 1, 1),
(12, 1073688179, 'DIEGO ALEJANDRO VELANDIA LUGO', 'CONDUCTOR', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 1),
(13, 1121826013, 'EMILCE IBARRA UYABAN', 'TRABAJADOR SOCIAL', 'ADMINISTRACION', 1, 1),
(14, 52879027, 'FRANCY IVON ORTIZ LEGUIZAMON', 'GESTOR EN ATENCION HUMANITARIA', 'ADMINISTRACION', 1, 1),
(15, 79814054, 'FREDDY ROJAS BARBOSA', 'CAPELLAN', 'ADMINISTRACION', 1, 1),
(16, 219247, 'INEZ ROSE CHRISTIE DE ACOSTA', 'PRESIDENTE EJECUTIVO', 'ADMINISTRACION', 1, 1),
(17, 80724365, 'JEISSON DELGADO SARMIENTO', 'COORDINADOR DE VOLUNTARIADO Y PRACTICAS', 'ADMINISTRACION', 1, 1),
(18, 52235168, 'JEYMMI KATERINNE RUBIO LEAL', 'GERENTE DE MEJORA CONTINUA', 'ADMINISTRACION', 1, 1),
(19, 80111496, 'JHON ALEXANDER SEMANATE HERNANDEZ', 'CONDUCTOR', 'ADMINISTRACION', 1, 1),
(20, 1000221596, 'JHON EIDER ALVAREZ JIMENEZ', 'ASISTENTE CONTABLE', 'GAF DIRECCIÓN ADMINISTRATIVA', 0, 1),
(21, 1030618698, 'JOHAN ANDRES GONZALEZ HERNANDEZ', 'ASISTENTE FINANCIERO IP ', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 7),
(22, 1026306099, 'JUAN DAVID ANGEL PIÑEROS', 'AUXILIAR DE DISEÑO GRAFICO', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 1),
(23, 1000988363, 'LAURA YINETH BECERRA OBANDO', 'ASISTENTE DE SEGURIDAD Y SALUD EN EL TRABAJO', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 1),
(24, 52901024, 'LILIANA MARIA GIRALDO BAYONA', 'OFICIAL DE PROGRAMA - INFANCIA Y JUVENTUD', 'ADMINISTRACION', 1, 1),
(25, 52085402, 'LINA XIMENA RIVERA GARZON', 'DIRECTOR FINANCIERO Y CONTABLE', 'ADMINISTRACION', 1, 1),
(26, 17286859, 'LUIS ELIAS BUSTOS AGUILAR', 'SERVICIOS GENERALES - MANTENIMIENTO', 'ADMINISTRACION', 1, 1),
(27, 1136888465, 'LUISA FERNANDA ORTIZ RINCON', 'GESTOR NACIONAL DE PATROCINIO', 'ADMINISTRACION', 1, 1),
(28, 1019065861, 'OLGA LILIANA BARRERA AVELLANEDA', 'COORDINADOR DE PROYECTOS MISION FAMILIA Y LIDERAZGO', 'GAF TALENTO HUMANO', 1, 1),
(29, 52880662, 'OLGA LUCIA MARIN ROJAS', 'DIRECTOR ADMINISTRATIVO', 'ADMINISTRACION', 1, 1),
(30, 4219027, 'RAFAEL ANTONIO MONTES GROSSO', 'ASISTENTE CONTABLE', 'ADMINISTRACION', 1, 1),
(31, 52473672, 'SANDRA CONSTANZA ROMERO SANCHEZ', 'GESTOR DE MEJORA CONTINUA', 'ADMINISTRACION', 1, 1),
(32, 52884268, 'SANDRA ELIZABETH CA?ON OSORIO', 'DIRECTOR DE PATROCINIO INTERNACIONAL', 'ADMINISTRACION', 1, 1),
(33, 1010225028, 'SANDRA VIVIANA GONZALEZ LINARES', 'ASISTENTE ADMINISTRATIVA - RECURSOS FISICOS', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 1),
(34, 1014189421, 'SONIA ROCIO ROJAS SUAREZ', 'OFICIAL DE PROGRAMA - INCLUSION PRODUCTIVA', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 2),
(35, 1105780323, 'YESICA GUAYARA CUBILLOS', 'ASISTENTE ADMINISTRATIVO - NOMINA', 'ADMINISTRACION', 1, 1),
(36, 1019148498, 'YULIANA CARLIBETH GARNICA', 'AUXILIAR DE GESTION DOCUMENTAL', 'FOCO ATENCIÓN HUMANITARIA', 1, 1),
(37, 1063483127, 'YULIXA JIMENA ALVARADO CADENA', 'APRENDIZ SENA', 'ADMINISTRACION', 0, 1),
(39, 1337467, 'JUAN ', 'DOCENTE', 'CDA', 1, 3),
(40, 73186428, 'CARLOS POSADA', 'COORD. LOGISTICO', 'ADMINISTRATIVO', 1, 3),
(45, 45523968, 'GINA TORRES MARTINEZ', 'COORD. LOGISTICA', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 3),
(47, 41642699, 'AGUEDA PATIÑO GOMEZ ', 'INSTRUCTORA ', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 8),
(48, 1001175173, 'BRIGITH ZORANLLY TORRES GONZÁLEZ ', 'COORDINADORA DE DESARROLLO HUMANO ', 'GAF DIRECCIÓN ADMINISTRATIVA', 0, 8),
(49, 1031120748, 'CARLOS ANDRES ALVAREZ SANCHEZ ', 'COORDINADOR ACADÉMICO ', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 8),
(50, 39766584, 'EDIT BARRETO ARCINIEGAS ', 'SECRETARIA ADMINISTRATIVA ', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 8),
(51, 1109385875, 'LUIS ANGEL TICORA GONZÁLEZ ', 'DIRECTOR PTI BOGOTÁ ', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 8),
(52, 38203661, 'LUZ AMALFI GUTIÉRREZ FRANCO ', 'SERVICIOS GENERALES ', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 8),
(53, 1072189163, 'ELKIS XIOMARA FLORIAN', 'ORIENTADORA DE SERVICIOS ', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 7),
(54, 1018406739, 'JONATHAN FERNÁNDEZ MOZO', 'DIRECTOR CONECTA ', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 7),
(55, 52194317, 'NELLY ESPERANZA COGUA ESPITIA ', 'COORDIANDORA DE EMPLEABILIDAD ', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 7),
(56, 1022957918, 'YILBER ANDRES RIVERA SALAZAR', 'COORDINADOR DE EMPRENDIMIENTO', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 7),
(57, 51894179, 'YOLANDA BORJA BALLESTEROS ', 'SERVICIOS GENERALES ', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 7),
(58, 1010228564, 'BRYAN CAMILO CARDENAS GUEVARA', 'COORDINADOR LOGÍSTICO', 'GAF DIRECCIÓN ADMINISTRATIVA', 0, 7),
(59, 52383776, 'JENNY ACOSTA CELI', 'COORDINADORA DE HABILIDADES BLANDAS', 'GAF DIRECCIÓN ADMINISTRATIVA', 1, 8),
(67, 1010228564, 'BRYAN CAMILO CARDENAS GUEVARA', 'COORDINADOR LOGÍSTICO', 'GAF DIRECCIÓN ADMINISTRATIVA', 0, 8),
(70, 80281523, 'CARLOS ERNESTO LEON CIFUENTES', 'COORDINADOR DE GESTION LABORAL', 'GAF DIRECCIÓN ADMINISTRATIVA', 0, 8),
(75, 6154525, 'ZAVALA LIMACO ', 'ADMINISTRADOR', 'ADMINISTRATIVO ', 1, 3),
(76, 54545400, 'LOPEZ PEREZ', 'ADMINISTRADOR', 'ADMINISTRATIVA ', 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `movimiento_bienes`
--

CREATE TABLE `movimiento_bienes` (
  `id_inventario` int(10) UNSIGNED NOT NULL,
  `id_sede` int(11) NOT NULL,
  `id_caracteristicas` int(11) NOT NULL,
  `fecha_movimiento` datetime NOT NULL,
  `observaciones` text NOT NULL,
  `id_bien` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sede`
--

CREATE TABLE `sede` (
  `id_sede` int(11) NOT NULL,
  `nombre_sede` text NOT NULL,
  `abreviatura` text NOT NULL,
  `ciudad` text NOT NULL,
  `direccion` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `sede`
--

INSERT INTO `sede` (`id_sede`, `nombre_sede`, `abreviatura`, `ciudad`, `direccion`) VALUES
(1, 'ADMINISTRATIVO', 'ADMO', 'BOGOTA', 'CARRERA 9 # 1C-30 BARRIO LAS CRUCES'),
(2, 'PROYECTO TECNICO INTEGRAL-CTG', 'PTI-CTG', 'CARTAGENA', 'CARTAGENA'),
(3, 'CDA-CARTAGENA', 'CDA-CTG', 'CARTAGENA', 'CARTAGENA'),
(4, 'CDA-BARRANQUILLA', 'CDA-BQLLA', 'BARRANQUILLA', 'BARRANQUILLA'),
(5, 'LUCERO ', 'LUC', 'BOGOTA', 'KR 18 M # 67 A - 47 SUR,'),
(6, 'CAZUCA', 'CZCA', 'BOGOTA', 'Calle 53 # 26c 11 Este, Cl. 53, Soacha, Cundinamar'),
(7, 'CONECTA SOACHA', 'CONECTA', 'BOGOTA', 'Cra. 7A #16-16, Soacha, Cundinamarca'),
(8, 'PROYECTO TECNICO INTERGRAL -BGTA', 'PTI-BGTA', 'BOGOTA', 'BARRIO LAS CRUCES'),
(9, 'CENTRO CAMPESTRE TENJO', 'TENJO', 'BOGOTA', 'TENJO'),
(10, 'CDA CARTAGENA', 'CDA CTG', 'CARTAGENA', 'TRANSVERSAL 54 # 60-863 BARRIO VILLA ESTRELLA.'),
(11, 'BOGOTA ', 'BGTA.', 'BOGOTA', 'BOGOTA');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `transferencias`
--

CREATE TABLE `transferencias` (
  `id_transferencia` int(11) NOT NULL,
  `id_bien` int(11) NOT NULL,
  `fecha_transferencia` date NOT NULL,
  `sede_origen` int(11) NOT NULL,
  `sede_destino` int(11) NOT NULL,
  `area_origen` varchar(100) NOT NULL,
  `area_destino` varchar(100) NOT NULL,
  `responsable_origen` varchar(100) NOT NULL,
  `responsable_destino` varchar(100) NOT NULL,
  `motivo` text DEFAULT NULL,
  `usuario_registro` varchar(50) NOT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `transferencias`
--

INSERT INTO `transferencias` (`id_transferencia`, `id_bien`, `fecha_transferencia`, `sede_origen`, `sede_destino`, `area_origen`, `area_destino`, `responsable_origen`, `responsable_destino`, `motivo`, `usuario_registro`, `fecha_registro`) VALUES
(1, 64, '2025-10-29', 1, 3, 'CONTABILIDAD ', 'cartagena', 'LINA XIMENA RIVERA GARZON', 'AIDA RUTH RIVERA GARZON', '', 'DARWIN JOSE', '2025-10-29 17:14:20'),
(2, 532, '2025-10-29', 7, 10, 'GAF DIRECCIÓN ADMINISTRATIVA', 'BOGOTA', 'JONATHAN FERNÁNDEZ MOZO', 'AGUEDA PATIÑO GOMEZ ', '', 'DARWIN JOSE', '2025-10-29 19:40:43'),
(3, 692, '2025-10-29', 3, 5, 'SALON DE ALOJAMIENTO ', 'BOGOTA', 'LUIS ELIAS BUSTOS AGUILAR', 'AIDA RUTH RIVERA GARZON', '', 'DARWIN JOSE', '2025-10-29 19:48:58');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` int(11) UNSIGNED NOT NULL,
  `nombre` text NOT NULL,
  `apellido` text NOT NULL,
  `usuario` text NOT NULL,
  `cargo` text NOT NULL,
  `contraseña` text NOT NULL,
  `contrasena_original` varchar(255) NOT NULL,
  `rol` text NOT NULL,
  `area` text NOT NULL,
  `id_sede` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id_usuario`, `nombre`, `apellido`, `usuario`, `cargo`, `contraseña`, `contrasena_original`, `rol`, `area`, `id_sede`) VALUES
(1, 'DARWIN JOSE', 'JIMENEZ CHAVEZ', 'DARWIN', 'ASISTENTE DE TECNOLOGIA', '$2y$10$ouNZxZMHNTNmJzGOPBNW/OXIGLT5jPo7vdcFWHaSATTJuSVYq81E2', '1234', 'ADMINISTRADOR', 'GAF DIRECCIÓN ADMINISTRATIVA', 1),
(2, 'VIVIANA', 'GONZALEZ', 'VIVIANA', 'ASISTENTE ADMINISTRATIVO', '$2y$10$Ce2niX7UgP7gDp92JKoyTOkB0ROZ8bToQOZbxVqMA6e1.4v8kgxHm', '$2y$10$Ce2niX7UgP7gDp92JKoyTOkB0ROZ8bToQOZbxVqMA6e1.4v8kgxHm', 'ESTANDAR', 'ADMINISTRATIVO', 1),
(3, 'ADMINISTRADOR', 'SISTEMA', 'ADMIN', 'SUPERADMINISTRADOR', '$2y$10$GqZU9AkF7/S6GR9/nWUM0uRP4IyY/HYrC7VAsI.3kv5FFo5rJylEy', '$2y$10$tvwnAXnSlREORMRTSDFwT.deg0uioWnQvUwQcgXoKW3/YgysBCT6q', 'ADMINISTRADOR', 'GAF DIRECCIÓN ADMINISTRATIVA', 1),
(4, 'RICHARD', 'PAUTT', 'RICHARD', 'COORDINADOR', '$2y$10$K0cCa7NcTZ5N7gL.C94eBOApul1youu.Y1WhyLSw3foj.qyCvhidq', '73330c', 'ADMINISTRADOR', 'GAF DIRECCIÓN ADMINISTRATIVA', 10),
(5, 'DANIEL ', 'BARRIOS CASTILLO', 'DANIEL.BARRIOS', 'AUXILIAR TECNOLOGIA', '$2y$10$5nDe.2J/gcA43uMJ7isNyO6eRxKW6qbFwhqA4KslHLGpeiaByqGFW', 'C0NV1V3T1', 'ADMINISTRADOR', 'ADMINISTRATIVO', 3),
(6, 'WILFRIDO', 'NARVAEZ', 'TICBQA', 'ASISTENTE DE TI', '$2y$10$YlOWl58IVf5HYTBj1RmtpevWa.M5C9ZIUBaGG.pnMiNcFAD3bQpKW', '$2y$10$YlOWl58IVf5HYTBj1RmtpevWa.M5C9ZIUBaGG.pnMiNcFAD3bQpKW', 'ADMINISTRADOR', 'ADMINISTRATIVO', 1),
(7, 'IBETH DEL CARMEN ', 'VÉLEZ CARRILLO', 'IBETH', 'COORD LOGISTICA', '$2y$10$ZMhCQGM4iiOKw8aoo/.pTumB5tfw5GDQT90PKLTWS.wf8mqsmIyja', 'CONVI25*', 'ESTANDAR', 'GAF DIRECCIÓN ADMINISTRATIVA', 3),
(8, 'KARLEY ', 'RIOS', 'KARLEY.RIOS', 'AUXILIAR LOGÍSTICA ', '$2y$10$40xzRYRkb5Z9V2cPQpBAWusKf1pECEUftykf9Y.JEg5ROC89FHE2O', 'CONVIVENTIA24*', 'ESTANDAR', 'ADMINISTRATIVO', 3),
(9, 'CARLOS', 'N', 'CARLOS', 'GESTOR LOGISTICO', '$2y$10$GR5qOoTy7pudXDQh6AnTTOvSpwlupRON/fyUnfg9uq5LCtfcQNzOq', '55c739', 'ESTANDAR', 'ADMINISTRATIVO', 3),
(10, 'ESNEIDER', 'CANTILLO', 'ESNEIDER', 'GESTOR LOGISTICO', '$2y$10$bhoBV0MUx8vIkURrdc1u3eNPbyUar2cWvyyoHEQYFruaRVLchtnRm', 'CONVIVENTIA24*', 'ESTANDAR', 'ADMINISTRATIVO', 4),
(11, 'GLORIA ', 'LEZAMA', 'GLORIA', 'RECTOR GENERAL', '$2y$10$rkNKIrCsvs3vIE7/Mn3WOO1ZZZRPSq.Xa9wI.bWMQWfJP1EZfbbWa', 'CONVIVENTIA24*', 'CONSULTOR', 'BOGOTA ', 5),
(12, 'MARTHA', 'NOVOA HENAO', 'MARTHA', 'RECTOR GENERAL ', '$2y$10$D7Xr2fWU/8xzhonYOTta5.yQz1Y5CKNjO/dJatAw/A8sBUBDvbysS', 'CONVIVENTIA24*', 'CONSULTOR', 'SEDE CAZUCA ', 6),
(13, 'GUILLERMO ', 'RAMIREZ BP', 'GUILLERMO', 'RECTOR GENERAL', '$2y$10$wsNn1UO07LmaJIQQUbw9vOxoG/xQsH6apgqy1yD.7kmp8SVDinpc6', 'CONVIVENTIA24*', 'CONSULTOR', 'SEDE CARTAGENA', 3),
(14, 'DEISY DEL CARMEN ', 'CASTELLAR TARRIFA', 'DEISY', 'RECTOR GENERAL BARRANQUILLA', '$2y$10$wBJhlm2uBVQ9n6g4cf6RyuPvF7qC8A2YnUESziuPDpRjhJLZ2p27.', 'CONVIVENTIA24*', 'CONSULTOR', 'SEDE BARRANQUILLA', 4),
(15, 'KATHERINE ', 'MOULTHON', 'KATHERINE', 'DIRECTOR GENERAL PTI CARTAGENA', '$2y$10$nAxhxtrtJ4bUdtFuiRqtGenYvGAdsBAdQ8wTsIaqhqNGkP5536jcW', 'CONVIVENTIA24*', 'CONSULTOR', 'PTI SEDE CARTAGENA', 2),
(16, 'ANGIE CAROLINA ', 'MORENO MORENO', 'ANGIE', 'DIRECTOR COMERCIAL DE EVENTOS TENJO', '$2y$10$NzT/jgG/M9sqrOdNXZ/e2OL956yljsig50SMbfrsuK1CUCZMsqRtO', 'CONVIVENTIA24*', 'CONSULTOR', 'SEDE TENJO - CUNDINAMARCA', 9),
(17, 'DIEGO ERNESTO ', 'TALERO CALDERON ', 'DIEGO', 'COORDINADOR LOGISTICO CDC BOGOTA', '$2y$10$1Vn6Ka0FJI4xO7fWhGgLL.FhqWlZPKhbJdStfmHwqhQ3o2JoagiJO', 'CONVIVENTIA24*', 'CONSULTOR', 'SEDE CDC BOGOTA', 1),
(18, 'JONATHAN ', 'FERNANDEZ MAZO', 'JONATHAN', 'DIRECTOR CENTRO DE EMPRENDIMIENTO Y EMPLEABILIDAD ', '$2y$10$aYNpWNGKzhJfjnOG.mJY6Oi5H6IC8CXlpi/tuyDkuIL9Yew3U5aci', 'CONVIVENTIA24*', 'CONSULTOR', 'CONECTA SEDE SOACHA', 7),
(19, 'CLAUDIA JOHANA', 'PUERTO RODRIGUEZ', 'CLAUDIA', 'DIRECTORA CENTRO DE DESARROLLO COMUNITARIO', '$2y$10$FEeg5nQeh3dpj3llRedyY.MbvjfslSxHZRoN0ojEECMAgN0mMyjCW', 'CONVIVENTIA24*', 'CONSULTOR', 'CDC BOGOTA ', 1),
(20, 'LUIS ELIAS ', 'BUSTOS AGUILAR', 'LUIS.BUSTOS', 'COORDINADOR', '$2y$10$mDhNeJWaqwdpG7GMY5KdcuS/hfH22QFuDNdANRnVtUL/prj0GaaZK', 'CONVIVENTIA24*', 'CONSULTOR', 'BOGOTA', 1),
(23, 'BRANDON', 'MORA', 'BRANDON', 'DIRECTOR ADMINISRATIVO', '$2y$10$rx1Ap1lqHDlgF9ooEf5WpOfKU96HBHMzCcYI.K6/PlXhYAuXI.qje', '1a3c7d', 'ADMINISTRADOR', 'GAF DIRECCIÓN ADMINISTRATIVA', 1),
(25, 'SANTIAGO ALEXIS', 'ARIZA LEZAMA', 'SANTIAGO', 'GESTOR LOGISTICO', '$2y$10$BPiPTJlNXOHKUh2K3mahvu9y2cCjtwjbcq4FtCBxcadcS.DdUV5kK', 'LUCERO24*', 'ESTANDAR', 'ADMINISTRATIVO', 5),
(26, 'SILVIA', 'RIVERA DURAN', 'SILVIA RIVERA DURAN ', 'GESTORA LOGISTICA BQA', '$2y$10$9km4fMtC7iEbd9UZAbFzHeSKcc7u41XGW8bZ142krB3qb2v2/S.fW', 'Conviventia@2024', 'ESTANDAR', 'GESTORA LOGISTICA', 4),
(27, 'JULY ANDREA', 'NEGRO HERNANDEZ', 'JULYN', 'COORDINADORA LOGISTICA', '$2y$10$EdaAixRIdARISzgP1NrNUOndw9ZglucmM9mIcyZLMa48R8Ctu853m', 'CONVI25*', 'ESTANDAR', 'GAF DIRECCIÓN ADMINISTRATIVA', 8),
(28, 'JULY ANDREA', 'NEGRO HERNANDEZ', 'JULYC', 'COORDINADOR LOGISTICO IP', '$2y$10$fuYX0R4rDfaVaaJ/rbLKFOZE3VNAGW4to3Y59lnzBKCzMHOK.zPsS', 'CONVIVENTIA25*', 'ESTANDAR', 'LOGISTICA', 7),
(29, 'PETER', 'ZAVALA', 'PETER', 'ADMINISTRADOR', '$2y$10$Qk6k/4BbbYP9IcyCkZ1JNOSUNNDp2MDV0KlW8TTn9/txTvD9Mf7Di', '@P123456ET', 'ADMINISTRADOR', 'GAF', 1),
(30, 'LOPEZ ', 'PEREZ ', 'LOPEZ ', 'ADMINISTRADOR', '$2y$10$9Cyh/f411ZBnqSAjzuO0ce1W.sJyUZewh6Y6o/9QblWVfxujLeRSW', 'P@123456789', 'ADMINISTRADOR', 'GAF', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `areas`
--
ALTER TABLE `areas`
  ADD PRIMARY KEY (`id_area`),
  ADD UNIQUE KEY `nombre_area` (`nombre_area`);

--
-- Indices de la tabla `bajas`
--
ALTER TABLE `bajas`
  ADD PRIMARY KEY (`id_baja`),
  ADD KEY `idx_bien` (`id_bien`),
  ADD KEY `idx_fecha` (`fecha_baja`),
  ADD KEY `idx_motivo` (`motivo_baja`);

--
-- Indices de la tabla `bienes`
--
ALTER TABLE `bienes`
  ADD PRIMARY KEY (`id_bien`),
  ADD KEY `id_sede` (`id_sede`),
  ADD KEY `id_sede_2` (`id_sede`),
  ADD KEY `id_sede_3` (`id_sede`),
  ADD KEY `id_sede_4` (`id_sede`),
  ADD KEY `id_caracteristicas` (`id_caracteristicas`);

--
-- Indices de la tabla `caracteristicas_producto`
--
ALTER TABLE `caracteristicas_producto`
  ADD PRIMARY KEY (`id_caracteristicas`);

--
-- Indices de la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD PRIMARY KEY (`id_empleado`),
  ADD KEY `sede_id` (`id_sede`),
  ADD KEY `id_sede` (`id_sede`);

--
-- Indices de la tabla `movimiento_bienes`
--
ALTER TABLE `movimiento_bienes`
  ADD PRIMARY KEY (`id_inventario`),
  ADD UNIQUE KEY `id_caracteristicas` (`id_caracteristicas`),
  ADD UNIQUE KEY `id_bien_2` (`id_bien`),
  ADD UNIQUE KEY `id_sede_2` (`id_sede`),
  ADD KEY `id_sede` (`id_sede`),
  ADD KEY `id_bien` (`id_bien`),
  ADD KEY `id_bien_3` (`id_bien`),
  ADD KEY `id_caracteristicas_2` (`id_caracteristicas`);

--
-- Indices de la tabla `sede`
--
ALTER TABLE `sede`
  ADD PRIMARY KEY (`id_sede`),
  ADD UNIQUE KEY `nombre_sede` (`nombre_sede`) USING HASH;

--
-- Indices de la tabla `transferencias`
--
ALTER TABLE `transferencias`
  ADD PRIMARY KEY (`id_transferencia`),
  ADD KEY `idx_bien` (`id_bien`),
  ADD KEY `idx_fecha` (`fecha_transferencia`),
  ADD KEY `idx_sede_origen` (`sede_origen`),
  ADD KEY `idx_sede_destino` (`sede_destino`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD KEY `id_sede` (`id_sede`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `areas`
--
ALTER TABLE `areas`
  MODIFY `id_area` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT de la tabla `bajas`
--
ALTER TABLE `bajas`
  MODIFY `id_baja` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `bienes`
--
ALTER TABLE `bienes`
  MODIFY `id_bien` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=693;

--
-- AUTO_INCREMENT de la tabla `caracteristicas_producto`
--
ALTER TABLE `caracteristicas_producto`
  MODIFY `id_caracteristicas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=415;

--
-- AUTO_INCREMENT de la tabla `empleados`
--
ALTER TABLE `empleados`
  MODIFY `id_empleado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT de la tabla `movimiento_bienes`
--
ALTER TABLE `movimiento_bienes`
  MODIFY `id_inventario` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sede`
--
ALTER TABLE `sede`
  MODIFY `id_sede` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `transferencias`
--
ALTER TABLE `transferencias`
  MODIFY `id_transferencia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id_usuario` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `bienes`
--
ALTER TABLE `bienes`
  ADD CONSTRAINT `bienes_ibfk_1` FOREIGN KEY (`id_caracteristicas`) REFERENCES `caracteristicas_producto` (`id_caracteristicas`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `bienes_ibfk_2` FOREIGN KEY (`id_sede`) REFERENCES `sede` (`id_sede`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD CONSTRAINT `empleados_ibfk_1` FOREIGN KEY (`id_sede`) REFERENCES `sede` (`id_sede`) ON DELETE NO ACTION ON UPDATE CASCADE;

--
-- Filtros para la tabla `movimiento_bienes`
--
ALTER TABLE `movimiento_bienes`
  ADD CONSTRAINT `movimiento_bienes_ibfk_1` FOREIGN KEY (`id_bien`) REFERENCES `bienes` (`id_bien`);

--
-- Filtros para la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD CONSTRAINT `usuario_ibfk_1` FOREIGN KEY (`id_sede`) REFERENCES `sede` (`id_sede`) ON DELETE NO ACTION ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
