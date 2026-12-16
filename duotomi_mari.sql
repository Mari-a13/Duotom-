-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 09-11-2026 a las 20:01:02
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
-- Base de datos: `duotomi_mari`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `curso`
--

CREATE TABLE `curso` (
  `id_curso` int(5) NOT NULL,
  `titulo` varchar(25) NOT NULL,
  `descripción` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `curso`
--

INSERT INTO `curso` (`id_curso`, `titulo`, `descripción`) VALUES
(7, 'otomi', 'curso básico de otomí valle de');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ejercicios`
--

CREATE TABLE `ejercicios` (
  `id_ejercicio` int(5) NOT NULL,
  `tipo` varchar(25) NOT NULL,
  `pregunta` varchar(30) NOT NULL,
  `respuesta_correcta` varchar(25) NOT NULL,
  `id_unidad` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ejercicios`
--

INSERT INTO `ejercicios` (`id_ejercicio`, `tipo`, `pregunta`, `respuesta_correcta`, `id_unidad`) VALUES
(1, 'opcion multiple', '¿cuál de estos es el gato?', 'mixtu', 7),
(2, 'opción múltiple', '¿cuál de estos es el pato?', 'bad', 7),
(3, 'opcion multiple', '¿cuál de estos es el burro?', 'juiji', 7),
(4, 'completa la frace', '¿El___toma leche?', 'mixtu', 7),
(5, 'completa la frase', '¿El___pone huevos?', 'oni', 7),
(6, 'opción múltiple', 'Selecciona buenos dias en otom', 'daxia\'me', 7),
(7, 'completa la frase', '¿Cuál es mamá en otomi?', 'M\'e', 7),
(8, 'opción múltiple', 'Selecciona T\'a en español', 'papa', 7),
(9, 'completa la frase en otom', 'Completa la frase en otomi \"Bu', 'daxi\'a m\'e', 7),
(10, 'completa la frase en otom', 'Selecciona la frase en \"___ pa', 'jaxia t\'a', 7);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `progreso`
--

CREATE TABLE `progreso` (
  `id_progreso` int(5) NOT NULL,
  `porcentaje` decimal(2,0) NOT NULL,
  `experiencia` int(5) NOT NULL,
  `racha` int(2) NOT NULL,
  `id_usuario` int(5) NOT NULL,
  `id_curso` int(5) NOT NULL,
  `fecha_registro` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `progreso`
--

INSERT INTO `progreso` (`id_progreso`, `porcentaje`, `experiencia`, `racha`, `id_usuario`, `id_curso`, `fecha_registro`) VALUES
(0, 0, 0, 0, 0, 0, '0000-00-00'),
(7, 0, 100, 1, 7, 100, '0000-00-00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `respuesta_usuario`
--

CREATE TABLE `respuesta_usuario` (
  `id_respuesta` int(5) NOT NULL,
  `respuestaDelUsuario` varchar(25) NOT NULL,
  `respuesta_correcta` varchar(25) NOT NULL,
  `fecha_respuesta` date NOT NULL,
  `id_usuario` int(5) NOT NULL,
  `id_leccion` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `unidad`
--

CREATE TABLE `unidad` (
  `id_unidad` int(5) NOT NULL,
  `titulo` varchar(20) NOT NULL,
  `descripción` varchar(30) NOT NULL,
  `id_curso` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `unidad`
--

INSERT INTO `unidad` (`id_unidad`, `titulo`, `descripción`, `id_curso`) VALUES
(7, 'animales', 'conocer animales en otomi', 100);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` int(5) NOT NULL,
  `nombre` varchar(30) NOT NULL,
  `email` varchar(25) NOT NULL,
  `contraseña` varchar(8) NOT NULL,
  `Fecha_registro` date NOT NULL,
  `Fecha_nac` date NOT NULL,
  `pais` varchar(15) NOT NULL,
  `nivel` smallint(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id_usuario`, `nombre`, `email`, `contraseña`, `Fecha_registro`, `Fecha_nac`, `pais`, `nivel`) VALUES
(7, 'maria', 'estevenmconcepcion@gmail.', '123456', '2026-10-19', '2008-04-13', 'mexico', 1);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
