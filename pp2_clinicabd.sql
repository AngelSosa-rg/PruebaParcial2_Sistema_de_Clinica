-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 03-07-2026 a las 19:37:10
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
-- Base de datos: `pp2_clinicabd`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `consultas`
--

CREATE TABLE `consultas` (
  `consulta_id` int(11) NOT NULL,
  `paciente_id` int(11) NOT NULL,
  `medico_id` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `hora` time NOT NULL,
  `motivo` varchar(200) DEFAULT NULL,
  `diagnostico` text DEFAULT NULL,
  `tratamiento` text DEFAULT NULL,
  `estado` varchar(50) DEFAULT 'Pendiente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `consultas`
--

INSERT INTO `consultas` (`consulta_id`, `paciente_id`, `medico_id`, `fecha`, `hora`, `motivo`, `diagnostico`, `tratamiento`, `estado`) VALUES
(5, 5, 5, '2026-07-01', '10:00:00', 'Dolor de rodilla', 'Inflamación articular', 'Reposo, hielo y antiinflamatorio', 'Pendiente'),
(6, 6, 6, '2026-07-02', '08:00:00', 'Control ginecológico', 'Sin novedades clínicas', 'Control anual', 'Atendida'),
(7, 7, 7, '2026-07-02', '08:30:00', 'Mareos frecuentes', 'Vértigo en estudio', 'Evaluación neurológica y medicación', 'Pendiente'),
(8, 8, 8, '2026-07-02', '09:00:00', 'Dolor dental', 'Caries dental', 'Limpieza y restauración dental', 'Atendida'),
(9, 9, 9, '2026-07-02', '09:30:00', 'Visión borrosa', 'Miopía leve', 'Uso de lentes correctivos', 'Atendida'),
(10, 10, 10, '2026-07-02', '10:00:00', 'Ansiedad y estrés', 'Ansiedad moderada', 'Terapia psicológica semanal', 'Pendiente'),
(11, 11, 11, '2026-07-03', '08:00:00', 'Dolor abdominal', 'Gastritis leve', 'Dieta blanda y protector gástrico', 'Atendida'),
(12, 12, 12, '2026-07-03', '08:30:00', 'Cansancio frecuente', 'Sospecha de alteración hormonal', 'Exámenes de laboratorio', 'Pendiente'),
(13, 13, 13, '2026-07-03', '09:00:00', 'Dolor al orinar', 'Infección urinaria', 'Antibiótico y aumento de líquidos', 'Atendida'),
(14, 14, 14, '2026-07-03', '09:30:00', 'Control nutricional', 'Sobrepeso leve', 'Plan alimenticio personalizado', 'Pendiente'),
(15, 15, 15, '2026-07-03', '10:00:00', 'Dolor de garganta', 'Faringitis leve', 'Reposo, líquidos y medicación', 'Atendida'),
(16, 16, 16, '2026-07-04', '08:00:00', 'Dolor en articulaciones', 'Artralgia en estudio', 'Exámenes y control reumatológico', 'Pendiente'),
(17, 17, 17, '2026-07-04', '08:30:00', 'Insomnio', 'Trastorno del sueño', 'Higiene del sueño y seguimiento', 'Pendiente'),
(18, 18, 18, '2026-07-04', '09:00:00', 'Tos persistente', 'Bronquitis leve', 'Inhalador y control respiratorio', 'Atendida'),
(19, 19, 19, '2026-07-04', '09:30:00', 'Acidez estomacal', 'Reflujo gastroesofágico', 'Dieta y medicación antiácida', 'Atendida'),
(20, 20, 20, '2026-07-04', '10:00:00', 'Dolor lumbar', 'Evaluación renal pendiente', 'Ecografía y exámenes', 'Pendiente'),
(21, 21, 21, '2026-07-05', '08:00:00', 'Evaluación quirúrgica', 'Hernia en estudio', 'Valoración prequirúrgica', 'Pendiente'),
(22, 22, 22, '2026-07-05', '08:30:00', 'Dolor muscular', 'Contractura muscular', 'Fisioterapia y ejercicios suaves', 'Atendida'),
(23, 23, 23, '2026-07-05', '09:00:00', 'Control oncológico', 'Paciente en seguimiento', 'Control periódico', 'Pendiente'),
(24, 24, 24, '2026-07-05', '09:30:00', 'Alergia nasal', 'Rinitis alérgica', 'Antihistamínico y evitar polvo', 'Atendida'),
(25, 25, 25, '2026-07-05', '10:00:00', 'Moretones frecuentes', 'Alteración hematológica en estudio', 'Exámenes de sangre', 'Pendiente'),
(26, 26, 26, '2026-07-06', '08:00:00', 'Revisión de radiografía', 'Sin fractura visible', 'Reposo y control médico', 'Atendida'),
(27, 27, 27, '2026-07-06', '08:30:00', 'Evaluación preoperatoria', 'Paciente apto con observaciones', 'Control anestésico', 'Atendida'),
(28, 28, 28, '2026-07-06', '09:00:00', 'Fiebre persistente', 'Infección viral probable', 'Reposo, hidratación y control', 'Pendiente'),
(29, 29, 29, '2026-07-06', '09:30:00', 'Control familiar', 'Estado general estable', 'Recomendaciones preventivas', 'Atendida'),
(30, 30, 30, '2026-07-06', '10:00:00', 'Atención por emergencia', 'Crisis hipertensiva controlada', 'Observación y medicación', 'Cancelada');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `medicos`
--

CREATE TABLE `medicos` (
  `medico_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `especialidad` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `medicos`
--

INSERT INTO `medicos` (`medico_id`, `nombre`, `especialidad`, `telefono`, `email`) VALUES
(5, 'Roberto Molina', 'Traumatología', '0933334455', 'roberto.molina@clinica.com'),
(6, 'Gabriela Núñez', 'Ginecología', '0924445566', 'gabriela.nunez@clinica.com'),
(7, 'Esteban Flores', 'Neurología', '0915556677', 'esteban.flores@clinica.com'),
(8, 'Daniela Herrera', 'Odontología', '0995556677', 'daniela.herrera@clinica.com'),
(9, 'Hugo Salinas', 'Oftalmología', '0995556678', 'hugo.salinas@clinica.com'),
(10, 'Paola Andrade', 'Psicología Clínica', '0995556679', 'paola.andrade@clinica.com'),
(11, 'Mauricio Torres', 'Medicina Interna', '0995556680', 'mauricio.torres@clinica.com'),
(12, 'Silvia Castro', 'Endocrinología', '0995556681', 'silvia.castro@clinica.com'),
(13, 'Álvaro Cevallos', 'Urología', '0995556682', 'alvaro.cevallos@clinica.com'),
(14, 'Karla Zamora', 'Nutrición', '0995556683', 'karla.zamora@clinica.com'),
(15, 'Diego Carrillo', 'Otorrinolaringología', '0995556684', 'diego.carrillo@clinica.com'),
(16, 'Verónica Reyes', 'Reumatología', '0995556685', 'veronica.reyes@clinica.com'),
(17, 'Francisco León', 'Psiquiatría', '0995556686', 'francisco.leon@clinica.com'),
(18, 'Claudia Romero', 'Neumología', '0995556687', 'claudia.romero@clinica.com'),
(19, 'Rafael Ortega', 'Gastroenterología', '0995556688', 'rafael.ortega@clinica.com'),
(20, 'Patricia Vega', 'Nefrología', '0995556689', 'patricia.vega@clinica.com'),
(21, 'Iván Delgado', 'Cirugía General', '0995556690', 'ivan.delgado@clinica.com'),
(22, 'Lorena Paredes', 'Fisioterapia', '0995556691', 'lorena.paredes@clinica.com'),
(23, 'Manuel Ríos', 'Oncología', '0995556692', 'manuel.rios@clinica.com'),
(24, 'Adriana Suárez', 'Alergología', '0995556693', 'adriana.suarez@clinica.com'),
(25, 'Cristina Bravo', 'Hematología', '0995556694', 'cristina.bravo@clinica.com'),
(26, 'Gustavo Peña', 'Radiología', '0995556695', 'gustavo.pena@clinica.com'),
(27, 'Natalia Morán', 'Anestesiología', '0995556696', 'natalia.moran@clinica.com'),
(28, 'Eduardo Villacís', 'Infectología', '0995556697', 'eduardo.villacis@clinica.com'),
(29, 'Andrea Cordero', 'Medicina Familiar', '0995556698', 'andrea.cordero@clinica.com'),
(30, 'Javier Almeida', 'Emergenciología', '0995556699', 'javier.almeida@clinica.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pacientes`
--

CREATE TABLE `pacientes` (
  `paciente_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `direccion` varchar(150) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pacientes`
--

INSERT INTO `pacientes` (`paciente_id`, `nombre`, `apellido`, `direccion`, `telefono`) VALUES
(5, 'José', 'Vera', 'Babahoyo, Ecuador', '0953334455'),
(6, 'Daniela', 'Castro', 'Cuenca, Ecuador', '0944445566'),
(7, 'Miguel', 'Paredes', 'Machala, Ecuador', '0935556677'),
(8, 'Sofía', 'Reyes', 'Loja, Ecuador', '0926667788'),
(9, 'Andrés', 'Mendoza', 'Ambato, Ecuador', '0917778899'),
(10, 'Valeria', 'Torres', 'Riobamba, Ecuador', '0991234501'),
(11, 'Jorge', 'Cedeño', 'Manta, Ecuador', '0991234502'),
(12, 'Camila', 'López', 'Portoviejo, Ecuador', '0991234503'),
(13, 'Fernando', 'Rivas', 'Quevedo, Ecuador', '0991234504'),
(14, 'Paula', 'Navarrete', 'Latacunga, Ecuador', '0991234505'),
(15, 'Diego', 'Salazar', 'Esmeraldas, Ecuador', '0991234506'),
(16, 'Gabriela', 'Ortiz', 'Ibarra, Ecuador', '0991234507'),
(17, 'Mateo', 'Chávez', 'Tulcán, Ecuador', '0991234508'),
(18, 'Lucía', 'Alvarado', 'Santo Domingo, Ecuador', '0991234509'),
(19, 'Sebastián', 'Romero', 'Santa Elena, Ecuador', '0991234510'),
(20, 'Andrea', 'Delgado', 'Durán, Ecuador', '0991234511'),
(21, 'Ricardo', 'Ponce', 'Samborondón, Ecuador', '0991234512'),
(22, 'Elena', 'Bravo', 'Playas, Ecuador', '0991234513'),
(23, 'Kevin', 'Moreira', 'Naranjal, Ecuador', '0991234514'),
(24, 'Natalia', 'Espinoza', 'El Triunfo, Ecuador', '0991234515'),
(25, 'Bryan', 'Cárdenas', 'Salinas, Ecuador', '0991234516'),
(26, 'Mónica', 'Guerrero', 'Vinces, Ecuador', '0991234517'),
(27, 'Ángel', 'Sosa', 'Milagro, Ecuador', '0991234518'),
(28, 'Patricia', 'León', 'Guaranda, Ecuador', '0991234519'),
(29, 'Cristian', 'Acosta', 'Azogues, Ecuador', '0991234520'),
(30, 'Fernanda', 'Peñafiel', 'Otavalo, Ecuador', '0991234521');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `consultas`
--
ALTER TABLE `consultas`
  ADD PRIMARY KEY (`consulta_id`),
  ADD KEY `fk_consulta_paciente` (`paciente_id`),
  ADD KEY `fk_consulta_medico` (`medico_id`);

--
-- Indices de la tabla `medicos`
--
ALTER TABLE `medicos`
  ADD PRIMARY KEY (`medico_id`);

--
-- Indices de la tabla `pacientes`
--
ALTER TABLE `pacientes`
  ADD PRIMARY KEY (`paciente_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `consultas`
--
ALTER TABLE `consultas`
  MODIFY `consulta_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT de la tabla `medicos`
--
ALTER TABLE `medicos`
  MODIFY `medico_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT de la tabla `pacientes`
--
ALTER TABLE `pacientes`
  MODIFY `paciente_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `consultas`
--
ALTER TABLE `consultas`
  ADD CONSTRAINT `fk_consulta_medico` FOREIGN KEY (`medico_id`) REFERENCES `medicos` (`medico_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_consulta_paciente` FOREIGN KEY (`paciente_id`) REFERENCES `pacientes` (`paciente_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
