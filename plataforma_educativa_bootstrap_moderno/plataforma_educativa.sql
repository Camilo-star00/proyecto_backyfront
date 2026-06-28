-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 21-06-2026 a las 23:43:52
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `plataforma_educativa`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add curso', 7, 'add_curso'),
(26, 'Can change curso', 7, 'change_curso'),
(27, 'Can delete curso', 7, 'delete_curso'),
(28, 'Can view curso', 7, 'view_curso'),
(29, 'Can add leccion', 8, 'add_leccion'),
(30, 'Can change leccion', 8, 'change_leccion'),
(31, 'Can delete leccion', 8, 'delete_leccion'),
(32, 'Can view leccion', 8, 'view_leccion'),
(33, 'Can add inscripcion', 9, 'add_inscripcion'),
(34, 'Can change inscripcion', 9, 'change_inscripcion'),
(35, 'Can delete inscripcion', 9, 'delete_inscripcion'),
(36, 'Can view inscripcion', 9, 'view_inscripcion');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$600000$N3PTjCqi6OZL8H1HwkwleR$LpyoaLvuHdidXxEGaISqZFtoSqsqbMNBPF3OlSOi4Zo=', '2026-06-21 14:41:47.092904', 1, 'camilo', '', '', 'cg5598457@gmail.com', 1, 1, '2026-06-21 14:28:47.465713'),
(2, 'pbkdf2_sha256$600000$TQQZclbdRJmTckr3S9uVjN$zk8q9rRQAybyYFp5NKdqfHkQLQLpuagaYXf5qgT4ETc=', '2026-06-21 14:31:55.648274', 0, 'juan', '', '', 'cg5598457@gmail.com', 0, 1, '2026-06-21 14:31:45.305522');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cursos_curso`
--

CREATE TABLE `cursos_curso` (
  `id` bigint(20) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `descripcion` longtext NOT NULL,
  `categoria` varchar(100) NOT NULL,
  `nivel` varchar(50) NOT NULL,
  `duracion_horas` int(10) UNSIGNED NOT NULL CHECK (`duracion_horas` >= 0),
  `precio` decimal(10,2) NOT NULL,
  `fecha_creacion` date NOT NULL,
  `fecha_actualizacion` date NOT NULL,
  `publicado` tinyint(1) NOT NULL,
  `instructor_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cursos_curso`
--

INSERT INTO `cursos_curso` (`id`, `titulo`, `descripcion`, `categoria`, `nivel`, `duracion_horas`, `precio`, `fecha_creacion`, `fecha_actualizacion`, `publicado`, `instructor_id`) VALUES
(1, 'ingles', 'curso', 'profesional', '2', 6, 100000.00, '2026-06-21', '2026-06-21', 1, 1),
(2, 'curso mamadores de qk', 'sisisi', 'profesional', '2', 4, 100000.00, '2026-06-21', '2026-06-21', 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cursos_inscripcion`
--

CREATE TABLE `cursos_inscripcion` (
  `id` bigint(20) NOT NULL,
  `fecha_inscripcion` date NOT NULL,
  `progreso_porcentaje` int(10) UNSIGNED NOT NULL CHECK (`progreso_porcentaje` >= 0),
  `calificacion_dada` decimal(3,1) DEFAULT NULL,
  `comentario_resena` longtext DEFAULT NULL,
  `metodo_pago` varchar(50) NOT NULL,
  `monto_pagado` decimal(10,2) NOT NULL,
  `certificado_generado` tinyint(1) NOT NULL,
  `curso_id` bigint(20) NOT NULL,
  `estudiante_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cursos_leccion`
--

CREATE TABLE `cursos_leccion` (
  `id` bigint(20) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `contenido` longtext NOT NULL,
  `video_url` varchar(200) DEFAULT NULL,
  `orden` int(10) UNSIGNED NOT NULL CHECK (`orden` >= 0),
  `duracion_minutos` int(10) UNSIGNED NOT NULL CHECK (`duracion_minutos` >= 0),
  `recurso_pdf` varchar(100) DEFAULT NULL,
  `fecha_publicacion` date NOT NULL,
  `activa` tinyint(1) NOT NULL,
  `resumen` longtext DEFAULT NULL,
  `curso_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'cursos', 'curso'),
(9, 'cursos', 'inscripcion'),
(8, 'cursos', 'leccion'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-06-21 14:27:06.653883'),
(2, 'auth', '0001_initial', '2026-06-21 14:27:07.531866'),
(3, 'admin', '0001_initial', '2026-06-21 14:27:07.720368'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-06-21 14:27:07.738026'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-06-21 14:27:07.759847'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-06-21 14:27:07.878058'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-06-21 14:27:08.001813'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-06-21 14:27:08.040635'),
(9, 'auth', '0004_alter_user_username_opts', '2026-06-21 14:27:08.056315'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-06-21 14:27:08.144436'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-06-21 14:27:08.149915'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-06-21 14:27:08.175551'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-06-21 14:27:08.222086'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-06-21 14:27:08.251832'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-06-21 14:27:08.289032'),
(16, 'auth', '0011_update_proxy_permissions', '2026-06-21 14:27:08.308326'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-06-21 14:27:08.345095'),
(18, 'cursos', '0001_initial', '2026-06-21 14:27:08.734670'),
(19, 'sessions', '0001_initial', '2026-06-21 14:27:08.793613');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('ux5nmdrh6ufkrauudpn1bsgaiy5jtw3o', '.eJxVjDEOgzAMAP_iuYpMEggwdu8bIsd2Cm1FJAJT1b9XSAztene6N0TatynuVdc4C4zQwOWXJeKnLoeQBy33Yrgs2zoncyTmtNXciujrerZ_g4nqBCO0TVbxPaJV2w0aHLXWo7eojVjXE2Pm4IRzl1BE2WYOquhCokGC6-DzBd4HOFA:1wbJMp:MDtnpCVsv2mVqfLdbcrJlUgrXO9UQngt87V_N-KrcdY', '2026-07-05 14:41:47.102458');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indices de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indices de la tabla `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indices de la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indices de la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `cursos_curso`
--
ALTER TABLE `cursos_curso`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cursos_curso_instructor_id_a442815c_fk_auth_user_id` (`instructor_id`);

--
-- Indices de la tabla `cursos_inscripcion`
--
ALTER TABLE `cursos_inscripcion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cursos_inscripcion_curso_id_f32ce052_fk_cursos_curso_id` (`curso_id`),
  ADD KEY `cursos_inscripcion_estudiante_id_ad2988ed_fk_auth_user_id` (`estudiante_id`);

--
-- Indices de la tabla `cursos_leccion`
--
ALTER TABLE `cursos_leccion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cursos_leccion_curso_id_1152beb4_fk_cursos_curso_id` (`curso_id`);

--
-- Indices de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indices de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indices de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `cursos_curso`
--
ALTER TABLE `cursos_curso`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `cursos_inscripcion`
--
ALTER TABLE `cursos_inscripcion`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `cursos_leccion`
--
ALTER TABLE `cursos_leccion`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Filtros para la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Filtros para la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `cursos_curso`
--
ALTER TABLE `cursos_curso`
  ADD CONSTRAINT `cursos_curso_instructor_id_a442815c_fk_auth_user_id` FOREIGN KEY (`instructor_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `cursos_inscripcion`
--
ALTER TABLE `cursos_inscripcion`
  ADD CONSTRAINT `cursos_inscripcion_curso_id_f32ce052_fk_cursos_curso_id` FOREIGN KEY (`curso_id`) REFERENCES `cursos_curso` (`id`),
  ADD CONSTRAINT `cursos_inscripcion_estudiante_id_ad2988ed_fk_auth_user_id` FOREIGN KEY (`estudiante_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `cursos_leccion`
--
ALTER TABLE `cursos_leccion`
  ADD CONSTRAINT `cursos_leccion_curso_id_1152beb4_fk_cursos_curso_id` FOREIGN KEY (`curso_id`) REFERENCES `cursos_curso` (`id`);

--
-- Filtros para la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
